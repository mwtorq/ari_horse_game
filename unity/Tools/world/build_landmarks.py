"""City landmark buildings (user: "city needs substantially more landmarks", "it is a CITY").

Run from unity/ (Blender's bpy module, Python 3.11):
  python -I Tools/world/build_landmarks.py -- <polyhaven dir or /tmp/none> Assets/World/Data Assets/World/Art [names...]
Writes Assets/World/Art/Models/Town/LM_<Name>.fbx and Assets/World/Data/landmarks.json (footprint, height, door, title
for each model) for the world thread, which places them in make_world.py. Reuses the town and city materials and the
mesh tools of build_town_art.py (loaded without running its main), so no new textures or materials are needed.
Blender front = -y (the main door), which is Unity +Z, as for the shops.
"""
import json, math, os, sys
import bpy  # noqa: F401  (provides mathutils)
import bmesh
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "build_town_art.py")).read()
_src = _src[:_src.rindex("\nmain()")]
_ns = {"__file__": os.path.join(HERE, "build_town_art.py"), "__name__": "build_town_art"}
exec(compile(_src, "build_town_art.py", "exec"), _ns)
Mesh, export, clear, soften, DATA, MODELS = _ns["Mesh"], _ns["export"], _ns["clear"], _ns["soften"], _ns["DATA"], _ns["MODELS"]
seat_at, seats_along = _ns["seat_at"], _ns["seats_along"]        # sit points (B1444)
_ns["UVS"].update({"t_stone": 3.0, "t_carpet_cinema": 1.15, "t_weave_red": 0.6, "t_weave_blue": 0.6, "t_weave_green": 0.6, "t_ashlar": 2.4})     # B1398, B1462: 1.15 m a cinema carpet tile
WANT = [a for a in sys.argv[sys.argv.index("--") + 1:] if not a.startswith("--")][3:]

RX = lambda deg: Matrix.Rotation(math.radians(deg), 4, 'X')
RY = lambda deg: Matrix.Rotation(math.radians(deg), 4, 'Y')


def rod(m, mat, p0, p1, r0, r1=None, sides=10):
    """A round tapered rod from p0 to p1 (radius r0 at p0, r1 at p1): for carved and turned shapes."""
    p0, p1 = Vector(p0), Vector(p1)
    v = p1 - p0
    if v.length < 1e-6:
        return
    rot = v.normalized().to_track_quat('Z', 'Y').to_matrix().to_4x4()
    m.cyl(mat, tuple(p0), r0, v.length, sides=sides, r1=r0 if r1 is None else r1, rot=rot)
RZ = lambda deg: Matrix.Rotation(math.radians(deg), 4, 'Z')
CLOCKS = []          # (model, centre, normal axis, radius) for the dial UVs


# ------------------------------------------------------------------ parts
def windows(m, face, at, a0, a1, z0, z1, na, nz, ww, wh, frame="t_trim", pane="t_glass", sill=True, arch=False, out=0):
    """A grid of inset windows on a flat wall. face: 'x' or 'y' (wall normal axis), at: wall plane coordinate
    (its sign says which way it faces, unless out does)."""
    s = out or (1 if at > 0 else -1)
    for i in range(na):
        a = a0 + (a1 - a0) * (i + 0.5) / na
        for j in range(nz):
            z = z0 + (z1 - z0) * (j + 0.5) / nz
            def B(mat, da, dz, sa, sz, off, depth):
                c = (at + s * off, a + da, z + dz) if face == 'x' else (a + da, at + s * off, z + dz)
                size = (depth, sa, sz) if face == 'x' else (sa, depth, sz)
                m.box(mat, c, size)
            B(pane, 0, 0, ww, wh, -0.02, 0.06)                         # glass set back into the wall
            B(frame, 0, wh / 2 + 0.07, ww + 0.2, 0.14, 0.05, 0.12)       # lintel
            if sill:
                B(frame, 0, -wh / 2 - 0.06, ww + 0.26, 0.1, 0.08, 0.2)
            for sx in (-1, 1):
                B(frame, sx * (ww / 2 + 0.05), 0, 0.1, wh, 0.03, 0.1)
            B(frame, 0, 0, 0.06, wh, 0.0, 0.05)                         # mullion
            if arch:
                m_ = m
                c = (at + s * 0.03, a, z + wh / 2) if face == 'x' else (a, at + s * 0.03, z + wh / 2)
                rot = (RZ(90) if face == 'x' else Matrix()) @ RX(90)
                m_.cyl(pane, c, ww / 2, 0.06, sides=12, rot=rot @ Matrix.Translation((0, 0, -0.03)))


def column(m, x, y, z0, h, r, mat="t_plaster"):
    m.box(mat, (x, y, z0 + 0.15), (r * 2.6, r * 2.6, 0.3))           # plinth
    m.cyl(mat, (x, y, z0 + 0.3), r * 1.08, h - 0.75, sides=14, r1=r * 0.94)
    m.cyl(mat, (x, y, z0 + h - 0.45), r * 0.98, 0.2, sides=14, r1=r * 1.25)
    m.box(mat, (x, y, z0 + h - 0.12), (r * 2.8, r * 2.8, 0.25))       # capital abacus


def portico(m, w, y, z0, h, n, r=0.45, depth=4.0, mat="t_plaster", ped=True):
    """A row of n columns across w at y (front), a deep entablature and a triangular pediment."""
    for i in range(n):
        column(m, -w / 2 + r * 1.4 + (w - r * 2.8) * i / (n - 1), y, z0, h, r, mat)
    m.box(mat, (0, y + depth / 2 - r, z0 + h + 0.45), (w + 0.6, depth + 0.6, 0.9))    # entablature
    m.box("t_trim", (0, y - r - 0.3, z0 + h + 0.15), (w + 0.7, 0.12, 0.18))
    if ped:
        ph = w * 0.16
        zt = z0 + h + 0.9
        m.prism(mat, [(-w / 2 - 0.3, zt), (w / 2 + 0.3, zt), (0, zt + ph)], 'y', y - r - 0.3, y + depth - r)
        for sgn in (-1, 1):                                              # raking cornice
            a, b = Vector((sgn * (w / 2 + 0.45), y - r - 0.42, z0 + h + 0.9)), Vector((0, y - r - 0.42, z0 + h + 0.9 + ph + 0.12))
            m.beam("t_trim", a, b, 0.22, 0.3)
    return z0 + h + 0.9


def pediment_at(m, w, y0, y1, z, mat="t_plaster", ratio=0.16):
    ph = w * ratio
    m.prism(mat, [(-w / 2, z), (w / 2, z), (0, z + ph)], 'y', y0, y1)
    for sgn in (-1, 1):
        m.beam("t_trim", (sgn * (w / 2 + 0.15), y0 - 0.12, z), (0, y0 - 0.12, z + ph + 0.1), 0.22, 0.3)
    return z + ph


def steps(m, w, y_front, n, rise=0.18, run=0.38, mat="c_concrete"):
    for k in range(n):
        m.box(mat, (0, y_front + k * run + (n - k) * run / 2 - run * n / 2, rise * (k + 0.5)), (w - k * 0.2, (n - k) * run, rise))


def dome(m, c, r, h=None, mat="t_roof_green", sides=24, drum=0.0, lantern=True):
    cx, cy, cz = c
    if drum:
        m.cyl("t_stone", (cx, cy, cz), r * 1.02, drum, sides=sides)
        m.cyl("t_trim", (cx, cy, cz + drum - 0.2), r * 1.08, 0.35, sides=sides)
        for k in range(sides // 2):                                      # drum windows
            a = 2 * math.pi * (k + 0.5) / (sides // 2)
            m.box("t_glass", (cx + math.cos(a) * r * 1.03, cy + math.sin(a) * r * 1.03, cz + drum * 0.5), (0.9, 0.9, drum * 0.5), rot=(0, 0, a))
        cz += drum
    h = h or r
    rings = [(Vector((cx, cy, cz + h * math.sin(t))), r * math.cos(t)) for t in [math.pi / 2 * k / 7 for k in range(8)]]
    m.lathe(mat, rings, sides=sides, tip=True)
    for k in range(8):                                                   # ribs
        a = 2 * math.pi * k / 8
        pts = [Vector((cx + math.cos(a) * r * math.cos(t) * 1.01, cy + math.sin(a) * r * math.cos(t) * 1.01, cz + h * math.sin(t))) for t in [math.pi / 2 * q / 6 for q in range(6)]]
        for p, q in zip(pts, pts[1:]):
            m.beam("t_trim", p, q, 0.18)
    top = cz + h
    if lantern:
        m.cyl("t_stone", (cx, cy, top - 0.2), r * 0.16, r * 0.3, sides=10)
        m.cyl(mat, (cx, cy, top - 0.2 + r * 0.3), r * 0.19, r * 0.18, sides=10, r1=0.05)
        m.cyl("t_iron", (cx, cy, top + r * 0.28), 0.06, 1.4, sides=6)
    return top


def spire(m, c, w, h, mat="t_roof_slate", sides=8):
    m.cyl(mat, c, w / 2 / math.cos(math.pi / sides), h, sides=sides, r1=0.04, rot=RZ(180 / sides))
    m.cyl("t_iron", (c[0], c[1], c[2] + h - 0.1), 0.05, 1.8, sides=6)
    m.box("t_iron", (c[0], c[1], c[2] + h + 1.2), (0.7, 0.07, 0.07))


def clock(m, name, c, axis, r):
    """A round dial facing along axis ('-y', 'y', '-x', 'x')."""
    rot = {'-y': RX(90), 'y': RX(-90), '-x': RY(-90), 'x': RY(90)}[axis]
    m.cyl("t_trim", c, r * 1.12, 0.12, sides=32, rot=rot @ Matrix.Translation((0, 0, -0.06)))
    off = {'-y': (0, -0.09, 0), 'y': (0, 0.09, 0), '-x': (-0.09, 0, 0), 'x': (0.09, 0, 0)}[axis]
    cc = (c[0] + off[0], c[1] + off[1], c[2] + off[2])
    m.cyl("t_clock", cc, r, 0.04, sides=32, rot=rot @ Matrix.Translation((0, 0, -0.02)))
    CLOCKS.append((name, Vector(cc), axis, r))


def fix_clocks(ob):
    me = ob.data
    ids = [i for i, mm in enumerate(me.materials) if mm.name == "t_clock"]
    if not ids:
        return
    uvl = me.uv_layers.active.data
    mine = [c for c in CLOCKS if c[0] == ob.name]
    for p in me.polygons:
        if p.material_index != ids[0]:
            continue
        pc = p.center
        best = min(mine, key=lambda c: (c[1] - pc).length)
        _, c, axis, r = best
        n = p.normal
        flat = abs(n.y) > 0.9 if 'y' in axis else abs(n.x) > 0.9
        for li in p.loop_indices:
            co = me.vertices[me.loops[li].vertex_index].co
            if not flat:
                uvl[li].uv = (0.02, 0.02)
                continue
            d = co - c
            a = {'-y': d.x, 'y': -d.x, '-x': -d.y, 'x': d.y}[axis]
            uvl[li].uv = (0.5 + a / (2 * r) * 0.92, 0.5 + d.z / (2 * r) * 0.92)


def split_rooms(ob, lamps):
    """Cut a landmark into pieces of floor plan, so each piece is its own renderer in Unity. URP lights a renderer
    with only its nearest few lamps (two on a 3 GB iPad), so one big mesh shows only two of a hall's lamps; pieces
    about one lamp spacing wide each pick up the lamps over them. Faces are cut at the piece edges (bisect), so
    long floors and walls are split too. Pieces keep the model's name with a _R<i>_<j> suffix."""
    import bmesh
    me = ob.data
    if not lamps or len(lamps) < 3 or not me.vertices:
        return [ob]
    xs = [v.co.x for v in me.vertices]
    ys = [v.co.y for v in me.vertices]
    ax0, ax1, ay0, ay1 = min(xs), max(xs), min(ys), max(ys)
    lx = [l[0] for l in lamps]
    ly = [l[1] for l in lamps]
    spread = max(max(lx) - min(lx), max(ly) - min(ly), 1.0)
    cell = max(12.0, spread / 2.5, (ax1 - ax0) / 4.0, (ay1 - ay0) / 4.0)        # at most 4 x 4 pieces
    nx, ny = max(1, math.ceil((ax1 - ax0) / cell)), max(1, math.ceil((ay1 - ay0) / cell))
    if nx * ny == 1:
        return [ob]
    cx, cy = (ax1 - ax0) / nx, (ay1 - ay0) / ny
    pieces = []
    coll = ob.users_collection[0]
    for i in range(nx):
        for j in range(ny):
            bm = bmesh.new()
            bm.from_mesh(me)
            cuts = []
            if i > 0:
                cuts.append(((ax0 + i * cx, 0, 0), (1, 0, 0), True))          # drop x below the cell
            if i < nx - 1:
                cuts.append(((ax0 + (i + 1) * cx, 0, 0), (1, 0, 0), False))   # drop x above
            if j > 0:
                cuts.append(((0, ay0 + j * cy, 0), (0, 1, 0), True))
            if j < ny - 1:
                cuts.append(((0, ay0 + (j + 1) * cy, 0), (0, 1, 0), False))
            for co, no, inner in cuts:
                geom = bm.verts[:] + bm.edges[:] + bm.faces[:]
                bmesh.ops.bisect_plane(bm, geom=geom, plane_co=co, plane_no=no, clear_inner=inner, clear_outer=not inner)
            if not bm.faces:
                bm.free()
                continue
            nm = me.copy()
            nm.name = "%s_R%d_%d" % (ob.name, i, j)
            bm.to_mesh(nm)
            bm.free()
            o = bpy.data.objects.new(nm.name, nm)
            coll.objects.link(o)
            pieces.append(o)
    bpy.data.objects.remove(ob, do_unlink=True)
    return pieces


def shell(m, w, d, h, wall="t_plaster", base="t_stone", cornice=True, roof="c_roof"):
    m.box(base, (0, 0, 0.45), (w + 0.6, d + 0.6, 0.9))
    m.box(wall, (0, 0, h / 2 + 0.4), (w, d, h - 0.8))
    if cornice:
        m.box("t_trim", (0, 0, h - 0.25), (w + 0.7, d + 0.7, 0.5))
        m.box(wall, (0, 0, h + 0.35), (w + 0.2, d + 0.2, 0.7))          # parapet
    m.box(roof, (0, 0, h + 0.5), (w - 0.6, d - 0.6, 0.5))


def door(m, x, y, w=2.4, h=3.6, mat="t_wood", frame="t_trim"):
    m.box(mat, (x, y - 0.03, h / 2 + 0.9), (w, 0.08, h))
    m.box(frame, (x, y - 0.1, h + 1.05), (w + 0.6, 0.2, 0.35))
    for sx in (-1, 1):
        m.box(frame, (x + sx * (w / 2 + 0.15), y - 0.08, h / 2 + 0.9), (0.3, 0.16, h))


def sign(m, x, y, z, w, h, mat="t_sign"):
    m.box("t_trim", (x, y - 0.05, z), (w + 0.2, 0.1, h + 0.2))
    m.box(mat, (x, y - 0.12, z), (w, 0.04, h))


# ------------------------------------------------------------------ walk-in interiors
# Rooms you can walk into (MeshCollider in the world, so an open doorway and a hollow hall are all it takes). Each
# landmark with a room lists its lamps here; main() writes them into landmarks.json as "lamps" in Unity local
# coordinates (x, y, z, intensity, range) for the world builder to light the hall.
LAMPS = {}
# B1427 ("fish in aquarium don't move", user Dec 25): fish, sharks and rays are not baked into a landmark's mesh; each
# tank lists the water its swimmers may use (Blender model coords, min and max corners), how many swim there, what
# kind (SWIM_FISH, SWIM_SHARK, SWIM_RAY) and their size. main() writes them into landmarks.json as "swimFlat", and
# World.TankSwimmers moves Swimmers.fbx copies inside them while the player is near.
SWIM = {}
SWIM_FISH, SWIM_SHARK, SWIM_RAY = 0, 1, 2
# B1533: parked cars are not baked into a landmark either: park() lists where one stands and main() writes the list into
# landmarks.json as "carsFlat" for WorldTown.AddCars, which puts the game's own SUV or pickup there.
CARS = {}
CAR_MODELS = ("VehCar_silver", "VehCar_navy", "VehCar_white", "VehTruck_gray", "VehCar_black", "VehCar_maroon", "VehCar_tan",
              "VehTruck_white", "VehCar_sage", "VehTruck_red", "VehTruck_forest")     # same order as WorldTown.CarModels
CUR_LM = [""]


# B1545: animals and trees are not baked into a landmark either. animal() lists one (a kind from ANIMALS, where it
# stands and how far it may roam) for WorldTown.AddAnimals, which puts the game's grazing zebra or bison there or a bird
# from ZooBirds.fbx that World.ZooAnimals moves. shade_tree() lists a real terrain tree for WorldBuilder.
BEASTS = {}
ANIMALS = ("Zebra", "Bison", "PenguinWalk", "PenguinSwim", "Flamingo", "FlamingoFeed", "MacawRed", "MacawBlue", "MacawRedFly",
           "MacawBlueFly")                                     # same order as World.ZooAnimals.Kind
TREES = {}
TREE_KINDS = ("TreeA", "TreeB", "TreeC", "TreeFarA", "TreeFarB", "PineA", "PineB", "AutumnA")      # world.json protos


NIGHT = {}
CLEAR = {}                                                               # half width and depth a landmark keeps clear of the park's trees


def night_lamp(x, y, z, head, halo=True):
    """An outdoor lamp that lights the ground after dark, like a street lamp: standing on z with its light head metres
    up. halo=False is for light that comes from many small lanterns overhead: no soft halo round one lamp head."""
    NIGHT.setdefault(CUR_LM[0], []).append((x, y, z, head if halo else -head))


def animal(kind, x, y, z, yaw=0.0, roam=0.0):
    """An animal at (x, y) with its feet at z, facing -y turned by yaw degrees, that keeps within roam meters; swimmers
    and fliers circle (x, y) at height z, roam meters out."""
    BEASTS.setdefault(CUR_LM[0], []).append((x, y, z, yaw, ANIMALS.index(kind), roam))


def shade_tree(x, y, kind="TreeA", s=0.7, yaw=0.0):
    """A real tree growing out of the ground at (x, y), s times its full size."""
    TREES.setdefault(CUR_LM[0], []).append((x, y, TREE_KINDS.index(kind), s, yaw))


def swim(lo, hi, n, kind=SWIM_FISH, size=0.65):
    """Lists one tank's water (lo, hi corners in Blender model coords) for n swimmers of a kind and size (B1427)."""
    SWIM.setdefault(CUR_LM[0], []).append((tuple(lo), tuple(hi), int(n), kind, size))


def park(x, y, z, model, yaw=0):
    """Parks a car (an index into CAR_MODELS) at (x, y) with its wheels at z, nose along +y or, with yaw 180, -y (B1533)."""
    CARS.setdefault(CUR_LM[0], []).append((x, y, z, model, yaw))


def hollow(m, w, d, z0, z1, t=0.4, wall="t_plaster", gaps=()):
    """Four walls of a hall (thickness t) from z0 to z1 on a w x d plan; gaps: (x, width, height) openings in the
    front wall (at -y), each from the floor up."""
    for sx in (-1, 1):
        m.box(wall, (sx * (w / 2 - t / 2), 0, (z0 + z1) / 2), (t, d, z1 - z0))
    m.box(wall, (0, d / 2 - t / 2, (z0 + z1) / 2), (w - 2 * t, t, z1 - z0))
    front_band(m, wall, w - 2 * t, -d / 2 + t / 2, z0, z1, t, gaps)


def front_band(m, mat, w, y, z0, z1, t, gaps, x0=None):
    """A slab across the front (centred on x = 0, w wide, t deep at y) with doorway gaps cut out of it."""
    xs = sorted(gaps)
    left = -w / 2
    for gx, gw, gh in xs:
        if gx - gw / 2 > left:
            m.box(mat, ((left + gx - gw / 2) / 2, y, (z0 + z1) / 2), (gx - gw / 2 - left, t, z1 - z0))
        if z0 + gh < z1:
            m.box(mat, (gx, y, (z0 + gh + z1) / 2), (gw, t, z1 - z0 - gh))
        left = gx + gw / 2
    if left < w / 2:
        m.box(mat, ((left + w / 2) / 2, y, (z0 + z1) / 2), (w / 2 - left, t, z1 - z0))


def pendant(m, x, y, z_ceil, drop=2.2, shade="t_iron"):
    m.box("t_iron", (x, y, z_ceil - drop / 2), (0.03, 0.03, drop))
    m.cyl(shade, (x, y, z_ceil - drop - 0.25), 0.42, 0.28, sides=14, r1=0.1)
    m.cyl("lamp_glass", (x, y, z_ceil - drop - 0.33), 0.16, 0.12, sides=10)


# ------------------------------------------------------------------ interior kit (B760: every landmark can be entered)
# A landmark's ground floor becomes a hall you walk into: a floor slab, walls with open doorways, a ceiling, then
# partition walls that split it into a few rooms, and furniture by what the building is. Blender x, y, z; the front
# (street side, where the world's door marker is) is -y.

def wall_x(m, mat, y, xa, xb, z0, z1, t=0.25, gaps=()):
    """A wall running along x at y from xa to xb, with doorways gaps = (x centre, width, height above z0)."""
    for gx, gw, gh in gaps:
        DOORWAYS.add((CUR_LM[0], 'x', round(gx, 2), round(y, 2), round(gw, 2), round(gh, 2), round(z0, 2), round(t, 2)))
    left = xa
    for gx, gw, gh in sorted(gaps):
        if gx - gw / 2 > left + 0.01:
            m.box(mat, ((left + gx - gw / 2) / 2, y, (z0 + z1) / 2), (gx - gw / 2 - left, t, z1 - z0))
        if z0 + gh < z1:
            m.box(mat, (gx, y, (z0 + gh + z1) / 2), (gw, t, z1 - z0 - gh))
        left = gx + gw / 2
    if left < xb - 0.01:
        m.box(mat, ((left + xb) / 2, y, (z0 + z1) / 2), (xb - left, t, z1 - z0))


def wall_y(m, mat, x, ya, yb, z0, z1, t=0.25, gaps=()):
    """A wall running along y at x from ya to yb, with doorways gaps = (y centre, width, height above z0)."""
    for gy, gw, gh in gaps:
        DOORWAYS.add((CUR_LM[0], 'y', round(gy, 2), round(x, 2), round(gw, 2), round(gh, 2), round(z0, 2), round(t, 2)))
    low = ya
    for gy, gw, gh in sorted(gaps):
        if gy - gw / 2 > low + 0.01:
            m.box(mat, (x, (low + gy - gw / 2) / 2, (z0 + z1) / 2), (t, gy - gw / 2 - low, z1 - z0))
        if z0 + gh < z1:
            m.box(mat, (x, gy, (z0 + gh + z1) / 2), (t, gw, z1 - z0 - gh))
        low = gy + gw / 2
    if low < yb - 0.01:
        m.box(mat, (x, (low + yb) / 2, (z0 + z1) / 2), (t, yb - low, z1 - z0))


# B1452 (user, Dec 25: "Picture or something blocking doorway", City Museum): every doorway cut by wall_x / wall_y is
# kept clear. After a model is built, any face inside a doorway's walk-through box (the gap less 0.3 m each side,
# 0.36 m to 2.0 m above its floor, the wall's thickness plus a 0.35 m body depth each side) is a blocker: it goes
# into Data/doorway_report.json, which the build's doorway check (Tools/world/doorway_check.py) fails on.
DOORWAYS = set()
DOOR_REPORT = []
# doorways that are meant to be shut: the Grand Theater's doors "to the house" (a curtain; its portal takes you in)
DOOR_SHUT = {("LmTheater", 0.0, -2.9)}
# blocked doorways found in the models another thread builds (the mall's upper shops behind the glass balustrade,
# City Hall's potted palms and side doors, a department store fitting room): listed as "pending" for that thread,
# so the check warns about them without failing every build until they are fixed. Remove a name once it is clean.
DOOR_PENDING = set()                                        # B1452: the mall, City Hall, the department store and the station are clear


def check_doorways(ob, name):
    import numpy as np
    me = ob.data
    nv, npo = len(me.vertices), len(me.polygons)
    if not npo:
        return
    co = np.empty(nv * 3, np.float32)
    me.vertices.foreach_get("co", co)
    co = co.reshape(-1, 3)
    ls = np.empty(npo, np.int32)
    lt = np.empty(npo, np.int32)
    me.polygons.foreach_get("loop_start", ls)
    me.polygons.foreach_get("loop_total", lt)
    lv = np.empty(len(me.loops), np.int32)
    me.loops.foreach_get("vertex_index", lv)
    pc = co[lv]
    lo = np.minimum.reduceat(pc, ls)
    hi = np.maximum.reduceat(pc, ls)
    mi = np.empty(npo, np.int32)
    me.polygons.foreach_get("material_index", mi)
    names = [mm.name if mm else "?" for mm in me.materials]
    seen = set()
    for (mdl, ax, g, w, gw, gh, z0, t) in sorted(DOORWAYS):
        if mdl != name or gw < 0.9 or gh < 1.9 or (mdl, g, w) in DOOR_SHUT:
            continue
        b0, b1 = w - t / 2 - 0.35, w + t / 2 + 0.35
        i, j = (0, 1) if ax == 'x' else (1, 0)
        hit = np.zeros(npo, bool)
        # two clear boxes: where a body walks (a 0.3 m body can still pass a jamb; below 0.36 m is a step, the
        # CharacterController's 0.35), and the whole opening up to 0.1 m under its head, 0.3 m in from each
        # jamb, so nothing hangs into it either (B1452: a fossil slab hid the top of a museum arch above 2 m).
        # Above 2 m a face that spans the whole width (to 0.2 m of each jamb) is a lower head, such as a lintel or
        # transom, and a face under 0.15 m tall is a ceiling, its edge or a thin molding: none of them blocks. A slab or
        # frame partway across does.
        span = ((lo[:, i] <= g - gw / 2 + 0.2) & (hi[:, i] >= g + gw / 2 - 0.2)) | (hi[:, 2] - lo[:, 2] < 0.15)
        for inset, c0, c1, keep in ((0.3, z0 + 0.36, z0 + min(gh, 2.0) - 0.05, True), (0.3, z0 + 2.0, z0 + gh - 0.1, False)):
            a0, a1 = g - gw / 2 + inset, g + gw / 2 - inset
            if c1 <= c0:
                continue
            hit |= ((lo[:, i] < a1 - 0.005) & (hi[:, i] > a0 + 0.005) & (lo[:, j] < b1 - 0.005) & (hi[:, j] > b0 + 0.005)
                    & (lo[:, 2] < c1 - 0.005) & (hi[:, 2] > c0 + 0.005) & (keep | ~span))
        for k in np.nonzero(hit)[0][:4]:
            key = (mdl, ax, g, w, names[mi[k]])
            if key in seen:
                continue
            seen.add(key)
            c = (lo[k] + hi[k]) / 2
            DOOR_REPORT.append({"model": mdl, "door": [ax, g, w, z0], "width": gw, "blocker": names[mi[k]],
                                "at": [round(float(v), 2) for v in c]})
            print("DOORWAY BLOCKED", mdl, "door", ax, g, "at wall", w, "by", names[mi[k]], "at", [round(float(v), 2) for v in c],
                  "span", round(float(lo[k, i]), 2), round(float(hi[k, i]), 2), "z", round(float(lo[k, 2]), 2), round(float(hi[k, 2]), 2), "gap", gw, gh)


def write_door_report():
    path = os.path.join(DATA, "doorway_report.json")
    old = json.load(open(path)).get("blocked", []) if os.path.exists(path) else []
    built = set(BUILT)
    old += json.load(open(path)).get("pending", []) if os.path.exists(path) else []
    rows = [e for e in old if e["model"] not in built] + DOOR_REPORT
    rows.sort(key=lambda e: (e["model"], e["door"]))
    pend = [e for e in rows if e["model"] in DOOR_PENDING]
    rows = [e for e in rows if e["model"] not in DOOR_PENDING]
    json.dump({"note": "Doorways of landmark interiors with something standing in them (Tools/world/build_landmarks.py,"
                       " B1452); checked by Tools/world/doorway_check.py. Empty is good.",
               "checked": sorted(set(e for e in (json.load(open(path)).get("checked", []) if os.path.exists(path) else [])) | built),
               "blocked": rows, "pending": pend}, open(path, "w"), indent=1)


BUILT = []


SHADOW_HALLS = {"LM_Bank", "LM_DeptStore", "LmStation", "LmMall", "LM_CityHall"}   # one shadowed lamp each (B1038)


def lamp_power(lamps):
    """Intensity and range for a hall's lamps. Unity lights a landmark mesh with only its two strongest lamps, so the
    lamps of a big hall must reach across it: the range grows with the spread and height of the lamps."""
    spread = max([math.hypot(a[0] - b[0], a[1] - b[1]) for a in lamps for b in lamps] + [0.0])
    high = max(l[2] for l in lamps)
    reach = round(min(34.0, max(14.0, 9.0 + 0.8 * spread, 8.0 + 2.2 * high)), 1)
    return round(min(4.6, 2.8 * (reach / 14.0) ** 0.6), 2), reach


def coffers(m, x0, x1, y0, y1, z, step=3.0, depth=0.45, mat="t_trim", boss=None):
    """A coffered ceiling (B760 realism): deep beams both ways under a ceiling at z, a thin molding inside each
    coffer, and an optional gilt boss at each crossing, for tall halls whose ceilings were flat."""
    nx, ny = max(1, round((x1 - x0) / step)), max(1, round((y1 - y0) / step))
    for i in range(nx + 1):
        m.box(mat, (x0 + i * (x1 - x0) / nx, (y0 + y1) / 2, z - depth / 2), (0.3, y1 - y0, depth))
    for j in range(ny + 1):
        m.box(mat, ((x0 + x1) / 2, y0 + j * (y1 - y0) / ny, z - depth / 2), (x1 - x0, 0.3, depth))
    for i in range(nx):
        for j in range(ny):
            cx_, cy_ = x0 + (i + 0.5) * (x1 - x0) / nx, y0 + (j + 0.5) * (y1 - y0) / ny
            m.box(mat, (cx_, cy_, z - 0.06), ((x1 - x0) / nx - 0.7, (y1 - y0) / ny - 0.7, 0.08))
    if boss:
        for i in range(1, nx):
            for j in range(1, ny):
                m.cyl(boss, (x0 + i * (x1 - x0) / nx, y0 + j * (y1 - y0) / ny, z - depth - 0.08), 0.22, 0.1, sides=10)


def round_terrazzo(m, cx, cy, z, R, sides=24):
    """A round hall's floor (B760 realism): a pale terrazzo disc with two brass rings of short strips and brass rays,
    in place of a checkerboard. Rings are strips, not discs, so no big n-gon caps overlap."""
    m.cyl("t_plaster", (cx, cy, z), R, 0.02, sides=sides)
    for r_ in (R * 0.94, R * 0.65):
        for k in range(sides):
            a = 2 * math.pi * k / sides
            m.box("g_gold", (cx + math.cos(a) * r_, cy + math.sin(a) * r_, z + 0.025),
                  (0.06, 2 * r_ * math.sin(math.pi / sides) + 0.02, 0.006), rot=(0, 0, a))
    for k in range(sides):
        a = 2 * math.pi * (k + 0.5) / sides
        rm = R * 0.795
        m.box("g_gold", (cx + math.cos(a) * rm, cy + math.sin(a) * rm, z + 0.027), (R * 0.29, 0.05, 0.006), rot=(0, 0, a))


def ceiling_grid(m, x0, x1, y0, y1, z, step=1.2, lights=3, mat="t_trim"):
    """A suspended office ceiling (B760 realism): thin T-bar grid lines just under the ceiling at z, with a lit
    panel in every lights-th tile, so low halls don't read as a flat lid."""
    nx, ny = int((x1 - x0) / step), int((y1 - y0) / step)
    for i in range(1, nx):
        m.box(mat, (x0 + i * (x1 - x0) / nx, (y0 + y1) / 2, z - 0.015), (0.04, y1 - y0, 0.03))
    for j in range(1, ny):
        m.box(mat, ((x0 + x1) / 2, y0 + j * (y1 - y0) / ny, z - 0.015), (x1 - x0, 0.04, 0.03))
    for i in range(nx):
        for j in range(ny):
            if (i + 2 * j) % lights == 1:
                m.box("lamp_bulb", (x0 + (i + 0.5) * (x1 - x0) / nx, y0 + (j + 0.5) * (y1 - y0) / ny, z - 0.02),
                      ((x1 - x0) / nx - 0.12, (y1 - y0) / ny - 0.12, 0.02))


def tile_floor(m, x0, x1, y0, y1, z, step=1.6, mat="t_plaster", grout="t_trim", dots=None):
    """Big polished stone tiles over a floor: a thin slab with fine grout lines (so every hall isn't a checkerboard).
    dots: a material for small inset diamonds at every other tile corner (big plain floors read bare in Unity)."""
    m.box(mat, ((x0 + x1) / 2, (y0 + y1) / 2, z + 0.003), (x1 - x0, y1 - y0, 0.006))
    for k in range(1, int((x1 - x0) / step)):
        m.box(grout, (x0 + k * step, (y0 + y1) / 2, z + 0.007), (0.035, y1 - y0, 0.003))
    for k in range(1, int((y1 - y0) / step)):
        m.box(grout, ((x0 + x1) / 2, y0 + k * step, z + 0.007), (x1 - x0, 0.035, 0.003))
    if dots:
        for i in range(2, int((x1 - x0) / step), 2):
            for j in range(2, int((y1 - y0) / step), 2):
                m.box(dots, (x0 + i * step, y0 + j * step, z + 0.0115), (0.2 * step, 0.2 * step, 0.003),
                      rot=(0, 0, math.pi / 4))


def hall(m, name, w, d, z0, hh, doors, outer="t_plaster", inner="t_plaster", floor="t_floor_check",
         ceil="t_ceiling", T=0.4, cx=0.0, cy=0.0, lamps=(), base="c_concrete", top=0.5, door_frame="t_trim", back=()):
    """A walk-in hall w x d centred at (cx, cy): solid base up to the floor top z0, four outer walls (doors open in
    the front wall at -y: (x offset, width, height)), an inner wall finish, a floor finish and a ceiling slab of
    thickness top at z0 + hh. Registers the lamps (x, y, z above the floor). Returns the inner box (x0, x1, y0, y1)."""
    if z0 > 0.02:
        m.box(base, (cx, cy, z0 / 2), (w, d, z0))
    zt = z0 + hh
    for sx in (-1, 1):
        m.box(outer, (cx + sx * (w / 2 - T / 2), cy, (z0 + zt) / 2), (T, d, hh))
    wall_x(m, outer, cy + d / 2 - T / 2, cx - w / 2 + T, cx + w / 2 - T, z0, zt, T, [(cx + x, dw, dh) for x, dw, dh in back])
    wall_x(m, outer, cy - d / 2 + T / 2, cx - w / 2 + T, cx + w / 2 - T, z0, zt, T,
           [(cx + x, dw, dh) for x, dw, dh in doors])
    x0, x1, y0, y1 = cx - w / 2 + T, cx + w / 2 - T, cy - d / 2 + T, cy + d / 2 - T
    if inner != outer:                                                    # inside wall finish (a skin 3 cm proud)
        for sx, xx in ((-1, x0), (1, x1)):
            m.box(inner, (xx - sx * 0.02, cy, (z0 + zt) / 2), (0.04, y1 - y0, hh))
        wall_x(m, inner, y1 - 0.02, x0, x1, z0, zt, 0.04, [(cx + x, dw, dh) for x, dw, dh in back])
        wall_x(m, inner, y0 + 0.02, x0, x1, z0, zt, 0.04, [(cx + x, dw, dh) for x, dw, dh in doors])
    m.box(floor, (cx, cy, z0 + 0.01), (x1 - x0, y1 - y0, 0.02))
    if ceil:
        m.box(ceil, (cx, cy, zt + top / 2), (w, d, top))
    for x, dw, dh in doors:                                               # door frames, both faces
        for yy in (cy - d / 2 - 0.06, y0 + 0.06):
            m.box(door_frame, (cx + x, yy, z0 + dh + 0.1), (dw + 0.3, 0.14, 0.2))
            for sx in (-1, 1):
                m.box(door_frame, (cx + x + sx * (dw / 2 + 0.08), yy, z0 + dh / 2), (0.16, 0.12, dh))
        m.box("c_pave" if z0 < 0.3 else "t_stone", (cx + x, cy - d / 2 + T / 2, z0 + 0.01), (dw, T + 0.1, 0.02))
    LAMPS.setdefault(name, []).extend(lamps)
    LAMPS[name + ":floor"] = z0
    return x0, x1, y0, y1


# number words for signs: text() draws letters only (digits and punctuation come out as gaps)
BAY_WORDS = ("ONE", "TWO", "THREE", "FOUR", "FIVE", "SIX", "SEVEN", "EIGHT", "NINE", "TEN", "ELEVEN", "TWELVE")


def lobby_steps(m, x, y, w, z0, mat="c_concrete"):
    """Steps from the street (z = 0) up to a floor at z0, in front of y (going -y)."""
    n = max(1, int(round(z0 / 0.18)))
    for k in range(n):
        m.box(mat, (x, y - 0.38 * (n - k) + 0.19, (k + 1) * z0 / n / 2), (w, 0.38, (k + 1) * z0 / n))


def stair(m, x, y, z0, z1, w=2.0, axis='y', sgn=1, mat="t_wood", rail="t_iron"):
    """A straight stair from (x, y, z0) rising to z1 along +axis (sgn) with handrails; returns the top end."""
    n = max(2, int(round((z1 - z0) / 0.18)))
    rise, run = (z1 - z0) / n, 0.3
    for k in range(n):
        o = sgn * (k + 0.5) * run
        h = (k + 1) * rise
        c = (x + o, y, z0 + h / 2) if axis == 'x' else (x, y + o, z0 + h / 2)
        s = (run, w, h) if axis == 'x' else (w, run, h)
        m.box(mat, c, s)
    L = n * run
    for sd in (-1, 1):
        a = (x + sd * w / 2, y, z0 + 1.0) if axis == 'y' else (x, y + sd * w / 2, z0 + 1.0)
        b = (x + sd * w / 2, y + sgn * L, z1 + 1.0) if axis == 'y' else (x + sgn * L, y + sd * w / 2, z1 + 1.0)
        m.beam(rail, a, b, 0.06)
    return (x, y + sgn * L) if axis == 'y' else (x + sgn * L, y)


def plant(m, x, y, z, s=1.0):
    """A potted palm: a clay pot with a rim and soil, and three tiers of long tapering leaves arching outward."""
    m.cyl("g_clay", (x, y, z), 0.26 * s, 0.55 * s, sides=16, r1=0.34 * s)
    m.cyl("g_clay", (x, y, z + 0.5 * s), 0.37 * s, 0.07 * s, sides=16)
    m.cyl("g_soil", (x, y, z + 0.56 * s), 0.31 * s, 0.02 * s, sides=16)
    m.cyl("t_wood_old", (x, y, z + 0.55 * s), 0.05 * s, 0.5 * s, sides=8, r1=0.035 * s)
    k = 0
    for n, tilt, ln, z0 in ((9, 68, 0.85, 0.85), (8, 44, 1.0, 0.95), (6, 20, 1.05, 1.0)):
        for i in range(n):
            yaw = 360.0 * i / n + 23.0 * k
            rot = Matrix.Rotation(math.radians(yaw), 4, 'Z') @ Matrix.Rotation(math.radians(tilt), 4, 'Y')
            m.cyl(("g_leaf", "t_green")[(i + k) % 2], (x, y, z + z0 * s), 0.075 * s, ln * s, sides=5, r1=0.008 * s, rot=rot)
        k += 1


def fronds(m, x, y, z, s=1.0, tiers=((9, 68, 0.85), (8, 44, 1.0), (6, 20, 1.05)), mats=("g_leaf", "t_green"), turn=0.0):
    """A tuft of long tapering leaves arching out from one point: tiers of (count, tilt from upright, length)."""
    for k, (n, tilt, ln) in enumerate(tiers):
        for i in range(n):
            yaw = 360.0 * i / n + 23.0 * k + turn
            rot = Matrix.Rotation(math.radians(yaw), 4, 'Z') @ Matrix.Rotation(math.radians(tilt), 4, 'Y')
            m.cyl(mats[(i + k) % len(mats)], (x, y, z), 0.075 * s, ln * s, sides=5, r1=0.008 * s, rot=rot)


def sofa(m, x, y, z, rot=0.0, w=2.0, mat="g_leather"):
    """A sofa: a plinth on short legs, split seat and back cushions, and rolled arms."""
    c, s_ = math.cos(rot), math.sin(rot)
    def at(u, v):
        return (x + u * c - v * s_, y + u * s_ + v * c)
    RZ_ = Matrix.Rotation(rot, 4, 'Z')
    n = max(2, int(round((w - 0.4) / 0.75)))
    cw = (w - 0.44) / n
    m.box(mat, (*at(0, 0.02), z + 0.2), (w - 0.06, 0.8, 0.2), rot=(0, 0, rot))             # plinth
    m.box(mat, (*at(0, 0.38), z + 0.52), (w - 0.3, 0.14, 0.62), rot=(0, 0, rot))           # back board
    for i in range(n):
        u = -w / 2 + 0.22 + cw * (i + 0.5)
        m.box(mat, (*at(u, -0.05), z + 0.37), (cw - 0.03, 0.66, 0.14), rot=(0, 0, rot))      # seat cushion
        m.cyl(mat, (*at(u, -0.38), z + 0.37), 0.07, cw - 0.03, sides=10,
              rot=RZ_ @ RY(90) @ Matrix.Translation((0, 0, -(cw - 0.03) / 2)))             # its rolled front edge
        m.box(mat, (*at(u, 0.24), z + 0.66), (cw - 0.04, 0.16, 0.42), rot=(0, 0, rot))       # back cushion
        seat_at(*at(u, -0.12), z + 0.44, s_, -c, cw - 0.03, 0.5, 0.44)                       # a place on it (B1444)
    for su in (-1, 1):
        m.box(mat, (*at(su * (w / 2 - 0.11), 0), z + 0.36), (0.2, 0.84, 0.36), rot=(0, 0, rot))
        m.cyl(mat, (*at(su * (w / 2 - 0.11), 0), z + 0.54), 0.12, 0.84, sides=12,
              rot=RZ_ @ RXq(90) @ Matrix.Translation((0, 0, -0.42)))                        # rolled arm
        for sv in (-1, 1):
            m.cyl("t_wood_old", (*at(su * (w / 2 - 0.14), sv * 0.32), z), 0.035, 0.1, sides=8)


def table(m, x, y, z, w=1.2, d=0.8, h=0.75, top="t_wood", legs="t_iron"):
    m.box(top, (x, y, z + h - 0.03), (w, d, 0.06))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box(legs, (x + sx * (w / 2 - 0.06), y + sy * (d / 2 - 0.06), z + (h - 0.06) / 2), (0.05, 0.05, h - 0.06))


def chair(m, x, y, z, rot=0.0, mat="t_wood"):
    """A dining chair: four legs with a stretcher, a seat with a pad, and a slatted back on two posts."""
    c, s_ = math.cos(rot), math.sin(rot)
    def at(u, v):
        return (x + u * c - v * s_, y + u * s_ + v * c)
    leg = "t_wood_old" if mat != "t_wood_old" else "t_wood"
    m.box(leg, (*at(0, 0), z + 0.43), (0.44, 0.44, 0.04), rot=(0, 0, rot))                 # seat frame
    m.box(mat, (*at(0, -0.01), z + 0.465), (0.4, 0.4, 0.035), rot=(0, 0, rot))             # seat pad
    seat_at(*at(0, -0.05), z + 0.48, s_, -c, 0.4, 0.4, 0.48)                                # B1444
    for su in (-1, 1):
        for sv in (-1, 1):
            m.cyl(leg, (*at(su * 0.19, sv * 0.19), z), 0.016, 0.42, sides=8, r1=0.022)
        m.cyl(leg, (*at(su * 0.19, 0.2), z + 0.43), 0.02, 0.5, sides=8, r1=0.016)           # back posts
        m.box(leg, (*at(su * 0.19, 0), z + 0.16), (0.02, 0.36, 0.02), rot=(0, 0, rot))       # side stretchers
    for zz, hh in ((0.88, 0.09), (0.72, 0.05), (0.6, 0.05)):                             # back rail and slats
        m.box(mat if zz > 0.8 else leg, (*at(0, 0.2), z + zz), (0.4, 0.025, hh), rot=(0, 0, rot))


def slab_bench(m, x, y, z, w, d=0.42, axis='x', mat="t_wood", fx=0, fy=-1):
    """A plain bench you can sit on: a plank seat on steel legs with feet and a stretcher, facing (fx, fy) (B1491)."""
    def at(u, v):
        return (x + u, y + v) if axis == 'x' else (x + v, y + u)
    def sz(a, b, c):
        return (a, b, c) if axis == 'x' else (b, a, c)
    m.box(mat, (*at(0, 0), z + 0.45), sz(w, d, 0.06))
    n = max(2, int(round(w / 1.6)) + 1)
    for k in range(n):
        u = -w / 2 + 0.15 + (w - 0.3) * k / (n - 1)
        m.box("t_iron", (*at(u, 0), z + 0.225), sz(0.05, d - 0.12, 0.39))
        m.box("t_iron", (*at(u, 0), z + 0.015), sz(0.08, d, 0.03))
    m.box("t_iron", (*at(0, 0), z + 0.2), sz(w - 0.3, 0.04, 0.05))
    ax, ay = at(-w / 2, 0)
    bx, by = at(w / 2, 0)
    if axis == 'y':
        fy = 0 if fx else fy
    seats_along(ax, ay, bx, by, z + 0.48, fx, fy, d=d, h=0.48, back=False)


def cafe_set(m, x, y, z, mat="t_wood"):
    m.cyl("t_iron", (x, y, z), 0.05, 0.72, sides=8)
    m.cyl(mat, (x, y, z + 0.72), 0.45, 0.04, sides=16)
    for k in range(3):
        a = 2 * math.pi * k / 3 + 0.4
        chair(m, x + math.cos(a) * 0.8, y + math.sin(a) * 0.8, z, rot=a - math.pi / 2)   # B1489: facing the table


def desk(m, x, y, z, w=4.0, d=0.8, h=1.1, mat="t_wood", top="t_plaster", screens=1):
    """A reception or ticket desk facing -y (the visitor side), with a screen and a bell on it."""
    m.box(mat, (x, y, z + h / 2), (w, d, h))
    m.box(top, (x, y - 0.05, z + h + 0.03), (w + 0.1, d + 0.15, 0.06))
    for k in range(screens):
        sx = x - w / 2 + (k + 0.5) * w / screens
        m.box("g_black", (sx, y + 0.15, z + h + 0.25), (0.5, 0.04, 0.32))
        m.box("t_iron", (sx, y + 0.22, z + h + 0.1), (0.08, 0.08, 0.16))
    m.cyl("g_gold", (x - w / 2 + 0.4, y - 0.25, z + h + 0.06), 0.06, 0.06, sides=8)


def lifts(m, x, y, z, n=3, gap=3.0, face=-1, frame="g_gold", door="t_iron"):
    """A row of n elevator doors on a wall at y (face = which way they open: -1 toward -y)."""
    for k in range(n):
        lx = x + (k - (n - 1) / 2) * gap
        m.box(frame, (lx, y + face * 0.03, z + 1.35), (1.7, 0.06, 2.7))
        m.box(door, (lx - 0.38, y + face * 0.07, z + 1.2), (0.74, 0.04, 2.3))
        m.box(door, (lx + 0.38, y + face * 0.07, z + 1.2), (0.74, 0.04, 2.3))
        m.box("lamp_bulb", (lx, y + face * 0.07, z + 2.6), (0.5, 0.03, 0.1))
        m.box("g_black", (lx + 1.1, y + face * 0.05, z + 1.2), (0.12, 0.03, 0.3))


def rack(m, x, y, z, w=1.8, seed=0, axis='x'):
    """A clothes rail with hanging garments."""
    import random as _r
    rr = _r.Random(seed)
    cols = ("t_red", "t_blue", "t_green", "t_white", "g_tan", "g_black", "g_cream", "t_plaster_rose")
    if axis == 'x':
        m.box("t_iron", (x, y, z + 1.45), (w, 0.04, 0.04))
        for sx in (-1, 1):
            m.box("t_iron", (x + sx * w / 2, y, z + 0.72), (0.04, 0.04, 1.45))
            m.box("t_iron", (x + sx * w / 2, y, z + 0.02), (0.04, 0.6, 0.04))
        for k in range(int(w / 0.14)):
            m.box(rr.choice(cols), (x - w / 2 + 0.1 + k * 0.14, y, z + 1.05), (0.06, 0.5, rr.uniform(0.6, 0.85)))
    else:
        m.box("t_iron", (x, y, z + 1.45), (0.04, w, 0.04))
        for sy in (-1, 1):
            m.box("t_iron", (x, y + sy * w / 2, z + 0.72), (0.04, 0.04, 1.45))
            m.box("t_iron", (x, y + sy * w / 2, z + 0.02), (0.6, 0.04, 0.04))
        for k in range(int(w / 0.14)):
            m.box(rr.choice(cols), (x, y - w / 2 + 0.1 + k * 0.14, z + 1.05), (0.5, 0.06, rr.uniform(0.6, 0.85)))


def shelves(m, x, y, z, w=2.4, h=2.2, axis='x', seed=0, goods=True, mat="t_wood", n=4, plain=False):
    """A wall shelf unit 0.45 deep with boxed goods; axis = the wall's direction."""
    import random as _r
    rr = _r.Random(seed)
    cols = ("t_red", "t_blue", "t_green", "t_white", "g_tan", "g_cream", "g_orange", "t_canvas")
    dw, dd = (w, 0.45) if axis == 'x' else (0.45, w)
    for j in range(n + 1):
        m.box(mat, (x, y, z + 0.1 + j * (h - 0.1) / n), (dw, dd, 0.04))
    for sx in (-1, 1):
        if axis == 'x':
            m.box(mat, (x + sx * w / 2, y, z + h / 2), (0.04, dd, h))
        else:
            m.box(mat, (x, y + sx * w / 2, z + h / 2), (dw, 0.04, h))   # B1468: end panels 0.45 deep, not w wide
    if goods:
        for j in range(n):
            zz = z + 0.12 + j * (h - 0.1) / n
            u = -w / 2 + 0.08
            while u < w / 2 - 0.2:
                gw = rr.uniform(0.12, 0.32)
                gh = rr.uniform(0.15, (h - 0.1) / n - 0.08)
                kind = 1.0 if plain else rr.random()             # plain = boxes only (book stacks: many units)
                def pos(du, zc):
                    return (x + u + du, y, zc) if axis == 'x' else (x, y + u + du, zc)
                if kind < 0.3:                                           # a bottle or two: body, shoulder, neck
                    for q in range(2 if gw > 0.2 else 1):
                        r_ = min(0.055, gw / 4.4)
                        du = r_ + q * (2 * r_ + 0.02)
                        bm_ = rr.choice(("t_green", "g_tan", "t_blue", "t_white", "t_red"))
                        m.cyl(bm_, pos(du, zz), r_, gh * 0.68, sides=6)              # cheap: 2 x 6 sides
                        m.cyl(bm_, pos(du, zz + gh * 0.68), r_, gh * 0.3, sides=6, r1=r_ * 0.35)
                    gw = (2 if gw > 0.2 else 1) * (2 * min(0.055, gw / 4.4) + 0.02)
                elif kind < 0.45:                                        # a jar with a lid
                    r_ = min(0.09, gw / 2)
                    m.cyl(rr.choice(("g_cream", "g_orange", "t_canvas", "t_red")), pos(r_, zz), r_, min(gh, 0.22) * 0.85, sides=7)
                    m.cyl("t_iron", pos(r_, zz + min(gh, 0.22) * 0.85), r_ * 1.05, 0.02, sides=7)
                    gw = 2 * r_
                elif kind < 0.62:                                        # a short row of books or folders
                    du = 0.0
                    while du < gw - 0.03:
                        bw = rr.uniform(0.045, 0.09)
                        bh = gh * rr.uniform(0.8, 1.0)
                        c = pos(du + bw / 2, zz + bh / 2)
                        m.box(rr.choice(cols), c, (bw, 0.24, bh) if axis == 'x' else (0.24, bw, bh))
                        du += bw + 0.004
                else:                                                    # a boxed item with a label band
                    c = pos(gw / 2, zz + gh / 2)
                    m.box(rr.choice(cols), c, (gw, 0.32, gh) if axis == 'x' else (0.32, gw, gh))
                    if not plain:
                        m.box("t_white", pos(gw / 2, zz + gh * 0.55), (gw * 0.7, 0.325, gh * 0.25) if axis == 'x' else (0.325, gw * 0.7, gh * 0.25))
                u += gw + rr.uniform(0.02, 0.1)


def display(m, x, y, z, w=1.6, d=0.9, seed=0, mat="t_wood"):
    """A display table with folded goods on it."""
    import random as _r
    rr = _r.Random(seed)
    m.box(mat, (x, y, z + 0.4), (w, d, 0.8))
    cols = ("t_red", "t_blue", "t_green", "t_white", "g_tan", "g_cream", "t_plaster_rose")
    for i in range(int(w / 0.4)):
        for j in range(2):
            m.box(rr.choice(cols), (x - w / 2 + 0.22 + i * 0.4, y - d / 4 + j * d / 2, z + 0.8 + 0.06 * rr.randint(1, 4)),
                  (0.32, 0.3, 0.12 * rr.randint(1, 3)))


def rows_of_seats(m, x0, x1, y0, n, z, mat="t_red", step=0.95, rise=0.0, face=-1):
    """Rows of theatre seats from y0 going +y, n rows, each row rising by rise."""
    for r in range(n):
        y = y0 + r * step
        zz = z + r * rise
        if rise:
            m.box("c_concrete", ((x0 + x1) / 2, y, zz / 2 + z / 2), (x1 - x0 + 1.0, step, max(0.02, zz - z)))
        k = 0
        xx = x0
        while xx < x1:
            m.box(mat, (xx + 0.25, y, zz + 0.25), (0.5, 0.5, 0.5))
            m.box(mat, (xx + 0.25, y - face * 0.27, zz + 0.65), (0.5, 0.08, 0.6))
            seat_at(xx + 0.25, y + face * 0.05, zz + 0.5, 0.0, face, 0.5, 0.45, 0.5)            # B1444
            xx += 0.56
            k += 1


def fish(m, x, y, z, s=1.0, mat="m_fish", axis='y', sgn=1):
    """A fish swimming along an axis: a rounded body that swells and tapers, a forked tail, a back fin and an eye."""
    rot = (RXq(-90 * sgn) if axis == 'y' else RY(90 * sgn))
    def at(o, up=0.0):
        return (x, y + sgn * o * s, z + up * s) if axis == 'y' else (x + sgn * o * s, y, z + up * s)
    prof = ((-0.3, 0.02, 0.1), (-0.18, 0.1, 0.13), (-0.02, 0.13, 0.1), (0.12, 0.1, 0.035), (0.28, 0.035, 0.02))
    for (o, r0, r1), nxt in zip(prof, (-0.18, -0.02, 0.12, 0.28, 0.34)):
        m.cyl(mat, at(o), r0 * s, (nxt - o) * s, sides=8, r1=r1 * s, rot=rot)
    for up in (0.1, -0.1):                                                # the forked tail
        m.beam(mat, at(0.32), at(0.47, up), 0.05 * s, 0.012 * s)
    m.beam(mat, at(-0.1, 0.1), at(0.06, 0.2), 0.04 * s, 0.01 * s)           # back fin
    m.cyl("g_black", at(-0.24, 0.045), 0.02 * s, 0.01 * s, sides=6)


def lizard(m, x, y, z, s=1.0, mat="t_green", axis='y', sgn=1):
    """A lizard basking: a long body, a head, a tapering tail and four splayed legs."""
    def at(o, side=0.0, up=0.0):
        return (x + side * s, y + sgn * o * s, z + up * s) if axis == 'y' else (x + sgn * o * s, y + side * s, z + up * s)
    m.beam(mat, at(-0.18, 0, 0.05), at(0.14, 0, 0.05), 0.05 * s, 0.045 * s)
    m.beam(mat, at(-0.3, 0, 0.07), at(-0.18, 0, 0.05), 0.03 * s, 0.045 * s)        # head
    m.beam(mat, at(0.14, 0, 0.05), at(0.5, 0.05, 0.02), 0.04 * s, 0.008 * s)        # tail
    for o in (-0.12, 0.1):
        for sd in (-1, 1):
            m.beam(mat, at(o, 0, 0.04), at(o - 0.03, sd * 0.11, 0.0), 0.018 * s, 0.012 * s)


def boulder(m, x, y, z, r, mat="t_beachrock", h=None):
    """A rounded rock: three stacked tapering rings (B1280), so tank floors don't read as cubes."""
    h = h or r * 1.1
    m.cyl(mat, (x, y, z), r * 0.78, h * 0.25, sides=9, r1=r)
    m.cyl(mat, (x, y, z + h * 0.25), r, h * 0.35, sides=9, r1=r * 0.82)
    m.cyl(mat, (x, y, z + h * 0.6), r * 0.82, h * 0.4, sides=9, r1=r * 0.3)


def coral(m, x, y, z, s=1.0, mat="m_coral", seed=0):
    """A branching coral: a short trunk with forked arms that thin toward the tips (B1280)."""
    import random as _r
    rr = _r.Random(seed)
    m.cyl(mat, (x, y, z), 0.07 * s, 0.25 * s, sides=8, r1=0.05 * s)
    for k in range(5):
        a = k * 1.26 + rr.uniform(-0.3, 0.3)
        mx, my, mz = x + math.cos(a) * 0.16 * s, y + math.sin(a) * 0.16 * s, z + rr.uniform(0.35, 0.5) * s
        m.beam(mat, (x, y, z + 0.22 * s), (mx, my, mz), 0.045 * s, 0.045 * s)
        for q in (-1, 1):
            m.beam(mat, (mx, my, mz), (mx + math.cos(a + q * 0.6) * 0.14 * s, my + math.sin(a + q * 0.6) * 0.14 * s,
                                       mz + rr.uniform(0.15, 0.3) * s), 0.03 * s, 0.03 * s)


def shark(m, x, y, z, L=3.0, mat="t_steel", sgn=1):
    """A shark swimming along y (B1280): a long smooth body, a tall back fin, side fins, a tall tail and a pale belly."""
    rot = RXq(-90 * sgn)
    def at(o, up=0.0, side=0.0):
        return (x + side * L, y + sgn * o * L, z + up * L)
    prof = ((-0.5, 0.02, 0.07), (-0.42, 0.07, 0.1), (-0.25, 0.1, 0.095), (-0.05, 0.095, 0.07), (0.15, 0.07, 0.035),
            (0.33, 0.035, 0.015))
    for (o, r0, r1), nxt in zip(prof, (-0.42, -0.25, -0.05, 0.15, 0.33, 0.42)):
        m.cyl(mat, at(o), r0 * L, (nxt - o) * L, sides=14, r1=r1 * L, rot=rot)
    m.cyl("t_white", at(-0.28, -0.035), 0.075 * L, 0.3 * L, sides=12, r1=0.05 * L, rot=rot)     # pale belly
    m.beam(mat, at(-0.2, 0.08), at(-0.08, 0.2), 0.012 * L, 0.06 * L)                             # back fin
    for sd in (-1, 1):
        m.beam(mat, at(-0.28, -0.04, sd * 0.06), at(-0.18, -0.1, sd * 0.2), 0.008 * L, 0.06 * L)     # side fins
    m.beam(mat, at(0.4), at(0.5, 0.16), 0.01 * L, 0.04 * L)                                       # tall upper tail
    m.beam(mat, at(0.4), at(0.47, -0.09), 0.01 * L, 0.03 * L)                                     # short lower tail
    for sd in (-1, 1):
        m.cyl("g_black", at(-0.44, 0.02, sd * 0.045), 0.009 * L, 0.006 * L, sides=6)


def kelp(m, a, b, r0=0.1, r1=0.03, seed=0, mat="g_leaf"):
    """B1391: a kelp strand from a to b that sways in a gentle S in four tapering pieces, with a leaf blade at each
    joint (it was one straight green stick)."""
    import random as _rk
    rk = _rk.Random(seed)
    ax_, ay_, az_ = a
    bx_, by_, bz_ = b
    pts = []
    for q in range(5):
        t = q / 4
        sway = 0.18 * math.sin(t * math.pi * 1.6 + rk.uniform(0, 1)) * (0.3 + t)
        pts.append((ax_ + (bx_ - ax_) * t + sway, ay_ + (by_ - ay_) * t + sway * 0.6, az_ + (bz_ - az_) * t))
    for q in range(4):
        m.beam(mat, pts[q], pts[q + 1], r0 * (1.0 - 0.15 * q), r1)                 # a flat ribbon, narrowing up
        if q:
            px, py, pz = pts[q]
            e = 1 if q % 2 else -1
            m.box(mat, (px + e * 0.12, py, pz + 0.05), (0.24, 0.015, 0.09), rot=(0, e * 0.6, rk.uniform(-0.5, 0.5)))


def tank(m, x, y, z, w=4.0, d=1.2, h=2.4, axis='x', seed=0, water="t_water", creature="fish"):
    """A lit aquarium tank set into a wall: glass front, water, rocks, weed and fish."""
    import random as _r
    rr = _r.Random(seed)
    if axis == 'x':
        m.box("c_concrete", (x, y, z + 0.35), (w + 0.4, d + 0.2, 0.7))
        m.box(water, (x, y, z + 0.7 + h / 2), (w, d, h))
        m.box("c_concrete", (x, y, z + 0.9 + h), (w + 0.4, d + 0.2, 0.4))
        for k in range(int(w)):
            boulder(m, x - w / 2 + 0.5 + k, y + rr.uniform(-0.2, 0.3), z + 0.7, rr.uniform(0.22, 0.32))
            m.box("m_kelp", (x - w / 2 + 0.7 + k, y + 0.3, z + 0.7 + h * 0.35), (0.08, 0.08, h * 0.6))
        # B1427: the fish swim in a thin layer in front of the water (they are World.TankSwimmers objects)
        swim((x - w / 2 + 0.45, y - d / 2 - 0.12, z + 1.1), (x + w / 2 - 0.45, y - d / 2 - 0.06, z + 0.5 + h), int(w * 2))
    else:
        m.box("c_concrete", (x, y, z + 0.35), (d + 0.2, w + 0.4, 0.7))
        m.box(water, (x, y, z + 0.7 + h / 2), (d, w, h))
        m.box("c_concrete", (x, y, z + 0.9 + h), (d + 0.2, w + 0.4, 0.4))
        for k in range(int(w)):
            boulder(m, x + rr.uniform(-0.2, 0.3), y - w / 2 + 0.5 + k, z + 0.7, rr.uniform(0.22, 0.32))
            m.box("m_kelp", (x, y - w / 2 + 0.7 + k, z + 0.7 + h * 0.35), (0.08, 0.08, h * 0.6))
        if creature != "lizard":                                         # B1427: swimmers in front of the water
            fx_ = x + (1 if x < 0 else -1) * (d / 2 + 0.09)
            swim((fx_ - 0.03, y - w / 2 + 0.45, z + 1.1), (fx_ + 0.03, y + w / 2 - 0.45, z + 0.5 + h), int(w * 2))
        for k in range(int(w * 2)):
            sgn = 1 if x < 0 else -1
            if creature == "lizard":
                if k < int(w):                                           # one lizard basking on each rock
                    m.box("t_beachrock", (x + sgn * (d / 2 + 0.12), y - w / 2 + 0.5 + k, z + 0.78), (0.3, 0.6, 0.16))
                    lizard(m, x + sgn * (d / 2 + 0.12), y - w / 2 + 0.5 + k, z + 0.86, rr.uniform(0.8, 1.2),
                           rr.choice(("t_green", "g_leaf", "g_orange", "g_tan")), 'y', rr.choice((-1, 1)))
                continue


def rug(m, x, y, z, w, d, mat="t_red", edge="g_gold"):
    m.box(edge, (x, y, z + 0.025), (w, d, 0.01))
    m.box(mat, (x, y, z + 0.03), (w - 0.3, d - 0.3, 0.01))


def picture(m, x, y, z, w=1.2, h=0.9, axis='x', mat="t_canvas", frame="g_gold", sgn=1):
    """A framed picture on a wall (axis = wall direction; sgn = side of the wall it hangs on, +1 = toward +y/+x)."""
    if axis == 'x':
        m.box(frame, (x, y + sgn * 0.03, z), (w + 0.12, 0.04, h + 0.12))
        m.box(mat, (x, y + sgn * 0.055, z), (w, 0.01, h))
    else:
        m.box(frame, (x + sgn * 0.03, y, z), (0.04, w + 0.12, h + 0.12))
        m.box(mat, (x + sgn * 0.055, y, z), (0.01, w, h))


# B1452 (user's device photo, Dec 25: the museum's paintings were flat color blocks and its globe a ball of green
# boxes): paintings and globes take their pictures from Textures/Town/town_art_diff.png (Tools/world/make_art_atlas.py):
# twelve oil paintings (tiles 0-4 landscapes, 5-7 portraits, 8-9 seascapes, 10-11 still lifes) and a globe map.
ART = []          # (model, canvas centre, axis, sgn, w, h, tile)
GLOBES = []       # (model, centre, radius)
ART_LAND, ART_PORT, ART_OTHER = (0, 1, 2, 3, 4), (5, 6, 7), (8, 9, 10, 11)


def painting(m, x, y, z, w, h, axis='x', sgn=1, seed=0, frame="g_gold"):
    """A framed oil painting (B1452): a landscape, a portrait, or a seascape or still life, chosen by seed, from the
    art atlas, on a canvas in a frame (axis = wall direction; sgn = side of the wall it hangs on)."""
    kind = seed % 3
    pool = (ART_LAND, ART_OTHER, ART_PORT)[kind]
    tile = pool[(seed // 3) % len(pool)]
    picture(m, x, y, z, w, h, axis=axis, mat="t_canvas", frame=frame, sgn=sgn)
    o = 0.064
    if axis == 'x':
        m.box("t_art", (x, y + sgn * o, z), (w, 0.006, h))
        c = (x, y + sgn * (o + 0.003), z)
    else:
        m.box("t_art", (x + sgn * o, y, z), (0.006, w, h))
        c = (x + sgn * (o + 0.003), y, z)
    ART.append((CUR_LM[0], Vector(c), axis, sgn, w, h, tile))


def art_globe(m, c, r, segs=32, rings=16):
    """A globe (B1452): a smooth sphere wearing the atlas's antique globe map."""
    ret = bmesh.ops.create_uvsphere(m.bm, u_segments=segs, v_segments=rings, radius=r)
    bmesh.ops.translate(m.bm, vec=Vector(c), verts=ret["verts"])
    faces = {f for v in ret["verts"] for f in v.link_faces}
    for f in faces:
        f.smooth = True
    m._tag(faces, "t_art")
    GLOBES.append((CUR_LM[0], Vector(c), r))


def fix_glass(ob):
    """Dark window glass (t_glass) becomes t_winglass (B1599): every pane shows the sky and a soft skyline, laid once from
    sill to head and starting at its own place along the picture, instead of the flat near-black it was in the game."""
    me = ob.data
    ids = {i for i, mm in enumerate(me.materials) if mm and mm.name.split(".")[0] == "t_glass"}
    if not ids:
        return
    new = bpy.data.materials.get("t_winglass") or bpy.data.materials.new("t_winglass")
    for i in ids:
        me.materials[i] = new
    uvl = me.uv_layers.active.data
    for p in me.polygons:
        if p.material_index not in ids:
            continue
        n = p.normal
        co = [me.vertices[me.loops[li].vertex_index].co for li in p.loop_indices]
        if abs(n.z) > 0.7:                                                 # seen from above: only sky
            for li in p.loop_indices:
                uvl[li].uv = (0.5, 0.93)
            continue
        side = Vector((-n.y, n.x, 0.0)).normalized()
        us, zs = [c.dot(side) for c in co], [c.z for c in co]
        lo, span = min(zs), max(max(zs) - min(zs), 0.01)
        tall = max(span, 1.2)                                              # a small pane shows part of the picture
        at = (p.center.x * 0.137 + p.center.y * 0.211) % 1.0
        for li, u, z in zip(p.loop_indices, us, zs):
            uvl[li].uv = (at + (u - us[0]) / (tall * 1.6), 0.04 + 0.92 * ((z - lo) + (tall - span) * 0.6) / tall)


def fix_art(ob):
    """UVs for the t_art faces: each canvas front shows its tile (cropped to the canvas shape), each globe the map;
    canvas edges take the plain dark corner of the atlas."""
    me = ob.data
    ids = [i for i, mm in enumerate(me.materials) if mm and mm.name == "t_art"]
    if not ids:
        return
    uvl = me.uv_layers.active.data
    arts = [a for a in ART if a[0] == ob.name]
    globes = [g for g in GLOBES if g[0] == ob.name]
    for p in me.polygons:
        if p.material_index != ids[0]:
            continue
        pc = p.center
        g = min(globes, key=lambda q: (q[1] - pc).length) if globes else None
        if g is not None and abs((pc - g[1]).length - g[2]) < 0.05 * g[2] + 0.01:
            us = []
            for li in p.loop_indices:
                d = (me.vertices[me.loops[li].vertex_index].co - g[1]) / g[2]
                lat = math.asin(max(-1.0, min(1.0, d.z)))
                lon = math.atan2(d.y, d.x) % (2 * math.pi)
                us.append([li, lon / (2 * math.pi), 0.5 + lat / math.pi])
            if max(u[1] for u in us) - min(u[1] for u in us) > 0.5:
                for u in us:
                    if u[1] < 0.5:
                        u[1] += 1.0
            for li, u, v in us:
                uvl[li].uv = (u * 0.5, 0.002 + v * 0.246)
            continue
        a = min(arts, key=lambda q: (q[1] - pc).length) if arts else None
        n = p.normal
        front = a is not None and ((a[2] == 'x' and n.y * a[3] > 0.9) or (a[2] == 'y' and n.x * a[3] > 0.9)) \
            and (pc - a[1]).length < max(a[4], a[5])
        for li in p.loop_indices:
            if not front:
                uvl[li].uv = (0.9, 0.1)
                continue
            _, c, axis, sgn, w, h, tile = a
            d = me.vertices[me.loops[li].vertex_index].co - c
            uu = 0.5 + (-sgn * d.x if axis == 'x' else sgn * d.y) / w
            vv = 0.5 + d.z / h
            asp = w / h
            if asp >= 1:
                vv = 0.5 + (vv - 0.5) / asp
            else:
                uu = 0.5 + (uu - 0.5) * asp
            uu, vv = min(max(uu, 0.0), 1.0), min(max(vv, 0.0), 1.0)
            row, col = divmod(tile, 4)
            uvl[li].uv = ((col + 0.004 + uu * 0.992) / 4, (3 - row + 0.004 + vv * 0.992) / 4)


def tower_lobby(m, name, W, D, H, doors, outer="c_concrete", inner="t_wall_gray", floor="t_floor_check", seed=0,
                left="mail", right="cafe", lift_n=4, frame="g_gold", cy=0.0):
    """The ground floor of an office or hotel tower as a lobby you walk into (B760): a lift core with brass doors,
    a reception desk, sofas, plants, and a room down each side (cafe, mail room and security, restaurant or bar)."""
    HH = H - 0.5
    x0, x1, y0, y1 = hall(m, name, W, D, 0.0, HH, doors, outer=outer, inner=inner, floor=floor, ceil="t_ceiling",
                          T=0.5, top=0.5, cy=cy, door_frame=frame,
                          lamps=[(0, cy - D * 0.2, HH - 1.4), (-(W / 2 - 4.5), cy, HH - 1.6), (W / 2 - 4.5, cy, HH - 1.6)])
    RX = W / 2 - 8.0                                                      # the side rooms' walls
    tile_floor(m, -RX, RX, y0, y1, 0.02, step=(1.2, 1.6, 2.0)[seed % 3],     # polished stone in the main hall,
               grout="t_wood_old", dots="g_black")                             # dark grout and slate diamonds
    for sx in (-1, 1):
        wall_y(m, inner, sx * RX, y0, y1, 0.0, HH, 0.25, [(cy - D * 0.25, 2.4, 2.8), (cy + D * 0.15, 2.4, 2.8)])
    cw, cd = min(11.0, 2 * RX - 6.0), min(7.0, D * 0.25)                 # the lift core near the back
    ccy = y1 - cd / 2 - 3.0
    m.box("t_plaster", (0, ccy, HH / 2), (cw, cd, HH))
    lifts(m, 0, ccy - cd / 2, 0.0, n=lift_n, gap=cw / lift_n, face=-1, frame=frame, door="t_steel")   # B1297: steel, not black
    m.box("g_black", (0, ccy - cd / 2 - 0.04, 3.4), (2.6, 0.04, 0.5))         # floor directory
    for q in range(5):
        m.box("t_white", (0, ccy - cd / 2 - 0.07, 3.25 + q * 0.07), (2.2, 0.01, 0.025))
    narrow = RX < 9.8                                                     # a slim tower: the lounge goes beside a narrower runner
    # B1274 (Unity stills: a flat red or blue sheet): a patterned runner with a dark border, a gilt line and lozenges
    runner(m, 0, (y0 + ccy - cd / 2) / 2, 0.0, 2.4 if narrow else 4.0, (ccy - cd / 2 - y0) - 3.0,
           field="t_red" if seed % 2 else "t_blue", border="t_wood_old", line=frame, axis='y', motif_mat="t_wood_old",
           inner_line=True)                                     # B1297: black lozenges read as holes in Unity
    desk(m, -RX + 3.2, ccy - cd / 2 - 3.0, 0.0, w=3.8, d=0.9, h=1.1, mat="t_wood", top="t_plaster", screens=2)
    chair(m, -RX + 3.2, ccy - cd / 2 - 2.2, 0.0, rot=0.0, mat="g_leather")
    lx = RX - 2.0 if narrow else RX - 5.2
    seats = ((lx, y0 + 2.2, 0.0), (lx, y0 + 5.8, math.pi)) if narrow else \
        ((RX - 2.6, y0 + 4.0, -math.pi / 2), (lx, y0 + 2.2, 0.0), (lx, y0 + 5.8, math.pi))
    for k, (sx, sy, r) in enumerate(seats):
        sofa(m, sx, sy, 0.0, rot=r, w=2.0 if narrow else 2.2, mat="g_leather")
    # seating group: a bordered rug, an oak coffee table with a glass top, books and a bowl, side lamps
    rug(m, lx - (0.0 if narrow else 0.4), y0 + 4.0, 0.036, 3.0 if narrow else 4.0, 4.6,
        mat="t_wall_butter" if seed % 2 else "t_wall_gray", edge="t_wood_old")
    # B1299: the rug's plain field gets an inner walnut line, corner lozenges and a coloured medallion under the
    # table, and each sofa a pair of contrasting cushions (Unity still: a plain beige sheet and one-colour sofas)
    rx_, rw_, rd_ = lx - (0.0 if narrow else 0.4), (3.0 if narrow else 4.0) - 0.8, 4.6 - 0.8
    for e in (-1, 1):
        m.box("t_wood_old", (rx_, y0 + 4.0 + e * rd_ / 2, 0.073), (rw_, 0.06, 0.004))
        m.box("t_wood_old", (rx_ + e * rw_ / 2, y0 + 4.0, 0.073), (0.06, rd_, 0.004))
        for f_ in (-1, 1):
            m.box("t_red" if seed % 2 else "t_blue", (rx_ + e * (rw_ / 2 - 0.3), y0 + 4.0 + f_ * (rd_ / 2 - 0.3), 0.073),
                  (0.22, 0.22, 0.004), rot=(0, 0, math.pi / 4))
    m.box("t_wood_old", (rx_, y0 + 4.0, 0.073), (1.5, 1.5, 0.004), rot=(0, 0, math.pi / 4))
    m.box("t_red" if seed % 2 else "t_blue", (rx_, y0 + 4.0, 0.0755), (1.3, 1.3, 0.004), rot=(0, 0, math.pi / 4))
    for k, (sx, sy, r) in enumerate(seats):
        c_, s_ = math.cos(r), math.sin(r)
        hw = (2.0 if narrow else 2.2) / 2 - 0.42
        for su in (-1, 1):
            u, v = su * hw, 0.12
            m.box(("t_wall_butter", "t_red", "g_cream")[(k + seed) % 3], (sx + u * c_ - v * s_, sy + u * s_ + v * c_, 0.66),
                  (0.38, 0.12, 0.34), rot=(-0.25, 0, r + su * 0.12))
    table(m, lx, y0 + 4.0, 0.0, w=1.3, d=0.8, h=0.42, top="t_wood_old", legs="t_wood_old")
    m.box("t_wood_old", (lx, y0 + 4.0, 0.12), (1.18, 0.68, 0.03))                      # lower shelf
    m.box("t_pane", (lx, y0 + 4.0, 0.43), (1.22, 0.72, 0.012))                         # glass top
    for k, (bm, bh) in enumerate((("t_red", 0.035), ("t_blue", 0.03), ("t_trim", 0.04))):
        m.box(bm, (lx - 0.32, y0 + 3.92, 0.45 + 0.04 * k), (0.3 - 0.03 * k, 0.22, bh), rot=(0, 0, 0.1 * k))
    m.cyl("g_gold", (lx + 0.3, y0 + 4.05, 0.44), 0.13, 0.07, sides=16)                 # brass bowl
    for sv in (-1, 1):
        sy_ = y0 + 4.0 + sv * 1.8
        sxx = lx + (1.2 if narrow else 1.5)                                            # B1452: clear of the side door
        m.box("t_wood_old", (sxx, sy_, 0.28), (0.45, 0.45, 0.56))                      # side table
        m.cyl("g_gold", (sxx, sy_, 0.56), 0.05, 0.38, sides=10)                        # lamp stem
        m.cyl("lamp_bulb", (sxx, sy_, 0.94), 0.17, 0.26, sides=16)                     # lit shade
    for sx in (-1, 1):
        plant(m, sx * (RX - 1.0), y0 + 1.2, 0.0, 1.3)
        plant(m, sx * (cw / 2 + 1.0), ccy - cd / 2 + 0.6, 0.0, 1.1)
    for k in range(3):
        painting(m, -cw / 2 + 1.8 + k * (cw - 3.6) / 2, ccy - cd / 2, 4.6 if HH > 6 else 3.3, 1.6, 1.0, axis='x', sgn=-1,
                 seed=seed * 7 + k * 4, frame=frame)
    # realism pass: the tower's name in brass letters on a stone band over the lifts, plaster pilasters on the core,
    # security gate posts and a mat at each door
    title = LANDMARKS.get(name, (name, None))[0].upper()
    m.box("t_plaster", (0, ccy - cd / 2 - 0.05, HH - 0.9), (cw, 0.1, 1.0))
    th = 0.38 if HH > 6 else 0.3                                  # B1297: the whole name, sized to fit the band
    th = max(0.2, min(th, 0.9 * (cw - 1.3) / (0.914 * len(title) - 0.2)))   # clear of the core pilasters
    text(m, title, 0, ccy - cd / 2 - 0.11, HH - 0.9, th, "g_gold", depth=0.02)
    for sx in (-1, 1):
        m.box("t_plaster", (sx * (cw / 2 - 0.3), ccy - cd / 2 - 0.05, HH / 2), (0.6, 0.1, HH))
    for k in range(4):                                                    # security gate posts in front of the lifts
        tx = -1.8 + k * 1.2
        m.box("t_steel", (tx, ccy - cd / 2 - 2.0, 0.5), (0.2, 1.0, 1.0))   # B1297: brushed steel gate posts
        m.box("g_black", (tx, ccy - cd / 2 - 2.45, 1.0), (0.16, 0.1, 0.02))  # the card reader on top
        m.box("lamp_bulb", (tx, ccy - cd / 2 - 2.45, 1.012), (0.06, 0.04, 0.005))
        if k < 3:
            for e in (-1, 1):                                      # glass flaps across each lane
                m.box("t_pane", (tx + 0.6 + e * 0.28, ccy - cd / 2 - 2.0, 0.75), (0.36, 0.02, 0.5))
    for x, dw, dh in doors:
        m.box("g_black", (x, y0 + 0.9, 0.02), (dw + 0.4, 1.4, 0.02))
    # warm the gray lobbies (Unity stills, run 51504107870): wood panelling to door height round the main hall,
    # a brass rail on it, and a grid of lit ceiling panels
    side_doors = [(cy - D * 0.25, 2.4 + 0.1), (cy + D * 0.15, 2.4 + 0.1)]     # B1452: break at the side-room doors
    for sx in (-1, 1):
        for ua, ub in spans(y0 + 0.2, y1 - 0.2, side_doors):
            m.box("t_wood", (sx * (RX - 0.14), (ua + ub) / 2, 1.3), (0.04, ub - ua, 2.6))
            m.box("g_gold", (sx * (RX - 0.17), (ua + ub) / 2, 2.62), (0.03, ub - ua, 0.05))
    if HH > 5.0:                                                          # art and brass sconces above the panelling
        for sx in (-1, 1):
            for q, py in enumerate((cy - D * 0.05, cy + D * 0.32)):
                if y0 + 2.0 < py < y1 - 2.0:
                    painting(m, sx * (RX - 0.13), py, 4.0, 2.2, 1.4, axis='y', sgn=-sx, seed=seed * 5 + q + (sx > 0) * 2, frame=frame)
                    for dq in (-1.7, 1.7):
                        m.box("g_gold", (sx * (RX - 0.18), py + dq, 3.7), (0.1, 0.1, 0.34))
                        m.cyl("lamp_bulb", (sx * (RX - 0.3), py + dq, 3.82), 0.08, 0.2, sides=10)
    for k in range(int((2 * RX - 1.0) / 3.0)):
        px_ = -RX + 2.0 + k * 3.0
        if all(abs(px_ - x) > dw / 2 + 1.35 for x, dw, dh in doors):          # B1452: the whole panel clear of doors
            m.box("t_wood", (px_, y0 + 0.07, 1.3), (2.6, 0.04, 2.6))
    for i in range(int((2 * RX - 2.0) / 4.0)):
        for j in range(int((ccy - cd / 2 - y0 - 1.0) / 4.0)):
            m.box("lamp_bulb", (-RX + 3.0 + i * 4.0, y0 + 2.5 + j * 4.0, HH - 0.02), (1.2, 1.2, 0.02))
    for sx, kind in ((-1, left), (1, right)):
        xa, xb = (x0, -RX) if sx < 0 else (RX, x1)
        xm = (xa + xb) / 2
        if kind == "cafe":
            m.box("t_wood", (xm, y1 - 1.6, 0.55), (xb - xa - 1.5, 0.8, 1.1))
            shop_point("Lobby Cafe", xm, y1 - 3.4, 0.0, (xb - xa) / 2 - 0.6, 1.4)      # B1597
            m.box("t_plaster", (xm, y1 - 1.65, 1.13), (xb - xa - 1.4, 0.95, 0.06))
            shelves(m, xm, y1 - 0.3, 1.2, w=xb - xa - 2.0, h=1.4, axis='x', seed=seed + 3, n=3)
            m.box("t_iron", (xm - 1.0, y1 - 1.5, 1.4), (0.6, 0.45, 0.5))      # coffee machine
            n = int((y1 - 2.8 - y0) / 3.0)
            for k in range(n):
                cafe_set(m, xm + (1.4 if k % 2 else -1.4), y0 + 2.0 + k * 3.0, 0.0)
        elif kind == "mail":
            for i in range(int((y1 - y0 - 4) / 0.42)):                  # brass mail boxes on the outer wall
                for j in range(6):
                    m.box("g_gold", ((xa + 0.03) if sx < 0 else (xb - 0.03), y0 + 2.0 + i * 0.42, 0.7 + j * 0.34),
                          (0.03, 0.36, 0.28))                            # B1452: the outer wall, not the door wall
            desk(m, xm + 0.6, y1 - 3.0, 0.0, w=3.0, d=0.8, h=1.0, mat="t_wood", top="t_wood", screens=3)
            for k in range(4):                                            # security screens on the wall
                m.box("g_black", (xb - 0.15, y1 - 4.5 + k * 1.1, 2.0), (0.04, 0.9, 0.6))
            for k in range(4):
                m.box("g_tan", (xm + (k % 2) * 0.9, y1 - 1.0, 0.25 + (k // 2) * 0.45), (0.7, 0.5, 0.42))
        elif kind == "restaurant":
            n = int((y1 - y0 - 3) / 3.0)
            for k in range(n):
                table(m, xm, y0 + 2.2 + k * 3.0, 0.0, w=1.6, d=0.9, top="t_wood", legs="t_wood")
                m.box("t_white", (xm, y0 + 2.2 + k * 3.0, 0.76), (1.65, 0.95, 0.01))
                for sxx in (-1, 1):
                    chair(m, xm + sxx * 1.1, y0 + 2.2 + k * 3.0, 0.0, rot=-sxx * math.pi / 2)
            m.box("t_wood", (xm, y1 - 0.6, 1.1), (xb - xa - 1.0, 0.6, 2.2))
        elif kind == "bar":
            m.box("t_wood", (xb - 1.6, (y0 + y1) / 2, 0.55), (0.8, (y1 - y0) * 0.5, 1.1))
            shop_point("Lobby Bar", xb - 3.4, (y0 + y1) / 2, 0.0, 1.4, (y1 - y0) * 0.25)
            m.box("t_stone", (xb - 1.65, (y0 + y1) / 2, 1.13), (0.95, (y1 - y0) * 0.5 + 0.1, 0.06))
            shelves(m, xb - 0.3, (y0 + y1) / 2, 1.2, w=(y1 - y0) * 0.45, h=1.8, axis='y', seed=seed + 7, n=3)
            for k in range(int((y1 - y0) * 0.5 / 1.2)):
                m.cyl("t_iron", (xb - 2.4, y0 + (y1 - y0) * 0.25 + 0.6 + k * 1.2, 0.0), 0.04, 0.75, sides=6)
                m.cyl("g_leather", (xb - 2.4, y0 + (y1 - y0) * 0.25 + 0.6 + k * 1.2, 0.75), 0.2, 0.06, sides=10)
            for k in range(3):
                sofa(m, xa + 1.0, y0 + 3.0 + k * 4.0, 0.0, rot=math.pi / 2, w=2.0, mat="t_red")
                table(m, xa + 2.2, y0 + 3.0 + k * 4.0, 0.0, w=0.8, d=0.8, h=0.5)
    # second pass: a plaster cornice and a dark baseboard round the main hall, and deep ceiling beams that frame the
    # lit panels, so the lobby reads as a finished room rather than a gray box
    for sx in (-1, 1):
        m.box("t_plaster", (sx * (RX - 0.2), (y0 + y1) / 2, HH - 0.18), (0.16, y1 - y0 - 0.3, 0.3))
        m.box("g_black", (sx * (RX - 0.16), (y0 + y1) / 2, 0.08), (0.03, y1 - y0 - 0.4, 0.16))
    m.box("t_plaster", (0, y0 + 0.2, HH - 0.18), (2 * RX - 0.3, 0.16, 0.3))
    for i in range(int((2 * RX - 2.0) / 4.0) + 1):
        m.box("t_plaster", (-RX + 1.0 + i * 4.0, (y0 + ccy - cd / 2) / 2, HH - 0.2),
              (0.25, ccy - cd / 2 - y0 - 0.2, 0.36))
    for j in range(int((ccy - cd / 2 - y0 - 1.0) / 4.0) + 1):
        m.box("t_plaster", (0, y0 + 0.5 + j * 4.0, HH - 0.2), (2 * RX - 0.3, 0.25, 0.36))
    pendant(m, 0, cy - D * 0.2, HH, drop=1.0, shade=frame)
    return x0, x1, y0, y1


# B1191 (user, Dec 24: "Vary font and design of all shop and business signs", "Outside and inside signs"): the
# landmarks' lettering is real type, cut from free sign fonts (Tools/world/art/fonts, SIL OFL / Apache 2.0), in a
# face that suits each sign, instead of one blocky 5 x 7 letter for every building.
SIGN_FONT_DIR = os.path.join(HERE, "art", "fonts")
sys.path.insert(0, HERE)
import sign_styles                                      # the sign fonts (B1190), shared with the shop boards
SIGN_FONTS = sign_styles.FONTS
TEXT_FONT = {   # the big name signs, each in a distinctive face that suits the building (no plain faces, user Dec 24);
                # the faces with many curves (Rye, Berkshire Swash, Sancreek, inline and shaded faces) stay on the flat boards
    "POST OFFICE": "marcellus", "CITY BANK": "cinzel", "HARTWELL": "limelight", "AQUARIUM": "chango",
    "CONCERT HALL": "yeseva", "THE NIGHT SKY": "limelight", "PARKING": "ranchers", "P": "ranchers", "SPORTS CENTER": "chango",
    "CITY ZOO": "ranchers", "CROWN HOTEL": "limelight", "MAJESTIC": "limelight", "NOW SHOWING": "limelight", "ICE RINK": "emblema", "BUS TERMINAL": "ranchers", "SKATE HIRE": "ranchers",
    "LIBERTY TOWER": "limelight", "HARBOR POINT": "ranchers", "ONE DOWNTOWN": "limelight", "FIRE STATION": "germania", "SCIENCE CENTER": "fontdiner", "CITY HOSPITAL": "yeseva", "ART GALLERY": "abril",
    "CITY POOL": "fontdiner", "CAROUSEL": "peralta", "FOR EVERY HORSE": "abril", "AND RIDER": "abril",
    "COURTHOUSE": "cinzel", "WESTGATE MALL": "fontdiner", "CONVENTION CENTER": "ranchers", "CITY MUSEUM": "cinzel",
    "UNION STATION": "cinzel", "PUBLIC LIBRARY": "yeseva", "POLICE": "ranchers", "HALL OF JUSTICE": "cinzel",
    "WELCOME": "yeseva", "HORSE EXPO": "peralta", "HOW THINGS WORK": "fontdiner", "GIFT SHOP": "lobster",
    "REFRESHMENTS": "limelight", "SNACKS": "lobster", "SKATE HIRE": "emblema", "BOX OFFICE": "limelight",
    "TICKETS": "limelight", "MOUNTED PATROL": "yeseva", "MOUNTED UNIT": "yeseva", "STAMPS  PARCELS": "yeseva",
    "TELLERS": "yeseva", "REPTILES": "peralta", "TO THE TOP": "germania", "GATE A": "ranchers", "TO THE PITCH": "ranchers",
}
# B1420: the big name letters glow after dark (WorldLamps.SetSigns); small notices inside keep the plain paint
GLOW_MAT = {"t_white": "sl_white", "g_gold": "sl_gold", "t_red": "sl_red", "g_orange": "sl_orange"}
GLOW_HGT = 0.4
_FONTS, _CAP, _GLYPHS = {}, {}, {}


def _sign_font(string, mat, hgt):
    if string in TEXT_FONT:
        return TEXT_FONT[string]
    if mat == "g_gold":                       # gilt lettering: a serif
        return "yeseva" if hgt < 0.5 else "cinzel"
    return "ranchers"                                 # wayfinding and small notices: a bold poster face (inline faces cost too many triangles)


def _glyphs(string, key, solid):
    """Triangles of `string` set in font `key` at size 1 (x along the line, y up; z -0.5..0.5 when solid, else a
    single face at z 0 facing +z), cached; plus the box (x0, x1)."""
    ck = (string, key, solid)
    if ck in _GLYPHS:
        return _GLYPHS[ck]
    if key not in _FONTS:
        _FONTS[key] = bpy.data.fonts.load(os.path.join(SIGN_FONT_DIR, SIGN_FONTS[key]), check_existing=True)
    cu = bpy.data.curves.new("sign_text", "FONT")
    cu.body, cu.font, cu.size, cu.resolution_u = string, _FONTS[key], 1.0, 2
    cu.extrude = 0.5 if solid else 0.0
    ob = bpy.data.objects.new("sign_text", cu)
    bpy.context.scene.collection.objects.link(ob)
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
    # B1425: Blender's text mesh leaves the caps and the sides as separate pieces, so the letters were not closed and
    # the later normal recalculation turned many front faces inward (letters read as thin outlines, as the user saw at
    # Union Station). Welding makes every letter a closed solid with its faces turned outward.
    gb = bmesh.new()
    gb.from_mesh(me)
    bmesh.ops.remove_doubles(gb, verts=gb.verts, dist=1e-5)
    bmesh.ops.recalc_face_normals(gb, faces=gb.faces)
    gb.verts.index_update()
    verts = [tuple(v.co) for v in gb.verts]
    faces = [tuple(v.index for v in f.verts) for f in gb.faces]
    gb.free()
    bpy.data.objects.remove(ob)
    bpy.data.curves.remove(cu)
    bpy.data.meshes.remove(me)
    xs = [v[0] for v in verts] or [0.0]
    _GLYPHS[ck] = (verts, faces, min(xs), max(xs))
    return _GLYPHS[ck]


def _cap(key):
    """Capital height of a font at size 1 (from its H), so a sign of height hgt has capitals hgt tall."""
    if key not in _CAP:
        v = _glyphs("H", key, False)[0]
        _CAP[key] = max(p[1] for p in v) - min(p[1] for p in v) if v else 0.7
    return _CAP[key]


# B1425 (user, Dec 24: "make sure all fonts/signs are actually legible with their colors/font"): each line of letters
# finds the board it is mounted on, faces away from it (letters that faced into their board were seen from behind,
# mirrored, as the hospital's RECEPTION was) and sits just in front of it; the board's material goes into
# Data/sign_report.json, which Tools/world/sign_check.py checks for contrast in CI.
SIGN_REPORT = []


def _ray(tree, o, dirv, reach):
    hit = tree.ray_cast(o, dirv, reach)
    return (None, None, None) if hit[0] is None else (hit[3], hit[1], hit[2])   # distance, normal, face index


def _face_board(m, x, y, z, yaw, hgt, string):
    from mathutils.bvhtree import BVHTree
    m.bm.faces.ensure_lookup_table()
    tree = BVHTree.FromBMesh(m.bm)
    f = Vector((math.sin(yaw), -math.cos(yaw), 0.0))          # the way the letters face
    o = Vector((x, y, z))
    reach = max(0.12, hgt * 0.5)
    db, nb, ib = _ray(tree, o, -f, reach)                      # board behind, where it should be
    df, nf, i_f = _ray(tree, o, f, reach)                      # board in front: the letters were built backwards
    behind_ok = db is not None and nb.dot(f) > 0.0             # hit a face turned toward the letters
    front_ok = df is not None and nf.dot(-f) > 0.0
    flipped = False
    if not behind_ok and front_ok:
        yaw += math.pi
        flipped = True
        f, db, ib = -f, df, i_f
        behind_ok = True
    elif not behind_ok and df is not None and nf.dot(f) > 0.0:
        o = o + f * df                                         # the line started inside its board: step out of it
        db, ib, behind_ok = 0.0, i_f, True
    back = None
    if behind_ok:
        o = o - f * (db - 0.003)                               # 3 mm proud of the board
        back = m.mats[m.bm.faces[ib].material_index]
    return yaw, o.y, o.x, (back, flipped, ib if behind_ok else None)


MIN_HGT = 0.2           # B1425 (user: the small window plates were hard to read): no lettering smaller than this
MARGIN = 0.06


def _grow_plate(m, face, yaw, w, h):
    """Widen and heighten the small board a line of letters sits on so the larger letters fit: the board is the
    piece of mesh joined to the face behind the letters, if it is a plate (a box or so) and not a whole wall."""
    f0 = m.bm.faces[face]
    seen, todo = set(), [f0]
    while todo:
        f = todo.pop()
        if f in seen:
            continue
        seen.add(f)
        if len(seen) > 30:
            return                                    # part of a wall or a bigger piece: leave it
        for v in f.verts:
            todo.extend(lf for lf in v.link_faces if lf not in seen)
    vs = {v for f in seen for v in f.verts}
    r = Vector((math.cos(yaw), math.sin(yaw), 0.0))
    up = Vector((0.0, 0.0, 1.0))
    c = sum((v.co for v in vs), Vector()) / len(vs)
    du = max(abs((v.co - c).dot(r)) for v in vs)
    dz = max(abs((v.co - c).dot(up)) for v in vs)
    su = max(1.0, (w / 2) / du) if du > 1e-4 else 1.0
    sz = max(1.0, (h / 2) / dz) if dz > 1e-4 else 1.0
    for v in vs:
        d = v.co - c
        a, b = d.dot(r), d.dot(up)
        v.co = c + d + r * (a * (su - 1)) + up * (b * (sz - 1))


_INK_COLS = {}
INKS = ("t_white", "g_black", "g_gold", "t_red", "t_blue")


def _legible_ink(mat, back):
    """The letters' paint, or, when it would barely show on its board (contrast under 3, as gold on cream plaster
    does), the paint of INKS that stands out most."""
    import sign_check
    if not _INK_COLS:
        _INK_COLS.update(sign_check.material_colors(os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))))
    bc = _INK_COLS.get(back) if back else sign_check.SKY
    ic = _INK_COLS.get("sl_gold" if mat == "g_gold" else mat)
    if bc is None or ic is None or sign_check.contrast(ic, bc) >= sign_check.MIN_LANDMARK:
        return mat
    return max(INKS, key=lambda k: sign_check.contrast(_INK_COLS.get("sl_gold" if k == "g_gold" else k, (0.5, 0.5, 0.5)), bc))


GOLD_PANEL = 4.5        # gold letters on a board under this contrast get a black panel behind them


def _dim_on(ink, back):
    import sign_check
    bc, ic = _INK_COLS.get(back), _INK_COLS.get("sl_gold" if ink == "g_gold" else ink)
    return bc is not None and ic is not None and sign_check.contrast(ic, bc) < GOLD_PANEL


def _letters_blocked(m, x, y, z, yaw, hgt, width, depth):
    """True when other geometry crosses the space the letters take (the user's bunkhouse sign ran up into its porch
    roof, so half of each letter was hidden): rays run up through the line at five places and along it at three
    heights, inside the letters' depth, before the letters themselves are added."""
    from mathutils.bvhtree import BVHTree
    tree = BVHTree.FromBMesh(m.bm)
    r = Vector((math.cos(yaw), math.sin(yaw), 0.0))
    f = Vector((math.sin(yaw), -math.cos(yaw), 0.0))
    o = Vector((x, y, z)) + f * max(depth, 0.006)
    for u in (-0.42, -0.21, 0.0, 0.21, 0.42):
        a = o + r * (u * width) - Vector((0, 0, hgt * 0.45))
        if tree.ray_cast(a, Vector((0, 0, 1)), hgt * 0.9)[0] is not None:
            return True
    for v in (-0.3, 0.0, 0.3):
        a = o - r * (width * 0.45) + Vector((0, 0, v * hgt))
        if tree.ray_cast(a, r, width * 0.9)[0] is not None:
            return True
    return False


def _report(m, string, ink, back, hgt):
    back, flipped = back[:2]
    SIGN_REPORT.append({"model": m.name, "text": string.strip(), "ink": ink, "back": back, "hgt": round(hgt, 2),
                        "turned": flipped})


def text(m, string, x, y, z, hgt, mat="t_white", vertical=False, depth=0.08, font=None, yaw=0.0):
    """Sign lettering on a wall facing -y, capitals hgt tall, centred at (x, z) (B1191: real type, see TEXT_FONT).
    The line is never wider than the old block letters were (wide faces are narrowed to fit), so every sign still
    fits its building. Letters are always closed solids (cut-out letters, however thin), so their faces turn the
    right way when the mesh's normals are recalculated. vertical=True stacks the letters downward (a blade sign). yaw turns the whole sign
    about z round (x, y)."""
    key = font or _sign_font(string, mat, hgt)
    n = len(string)
    gap = hgt / 7.0 * 1.4
    old_w = n * hgt / 7.0 * 5 + (n - 1) * gap           # width of the old 5 x 7 block line
    solid = True
    sc = hgt / _cap(key)
    yaw, y, x, back = _face_board(m, x, y, z, yaw, hgt, string)
    if hgt < MIN_HGT and not vertical:                # B1425: small plates read from across the hall
        hgt = MIN_HGT
        sc = hgt / _cap(key)
        gap = hgt / 7.0 * 1.4
        old_w = n * hgt / 7.0 * 5 + (n - 1) * gap
        if back[2] is not None:
            _, _, gx0, gx1 = _glyphs(string, key, solid)
            _grow_plate(m, back[2], yaw, min((gx1 - gx0) * sc, old_w * 1.1) + 2 * MARGIN, hgt * 1.5)
    if back[0] == "g_gold" and back[2] is not None:  # B1425: polished brass plates read dark in a dim hall, so the
        m.bm.faces[back[2]].material_index = m.slot("t_goldleaf")  # face behind the letters is matte gold leaf
        back = ("t_goldleaf",) + tuple(back[1:])
    mat = _legible_ink(mat, back[0])
    ink = mat
    if mat == "g_gold" and back[0] and not vertical and _dim_on(mat, back[0]):
        # B1425: gold leaf on mid wood or red only just shows (contrast about 3.5), so it gets a black panel
        _, _, gx0, gx1 = _glyphs(string, key, solid)
        pw = min((gx1 - gx0) * sc, old_w * 1.1) + 2 * MARGIN
        ca, sa = math.cos(yaw), math.sin(yaw)
        m.box("g_black", (x - sa * 0.0015, y + ca * 0.0015, z), (pw, 0.002, hgt * 1.5), rot=(0, 0, yaw))
        back = ("g_black",) + tuple(back[1:])
    if hgt >= GLOW_HGT and mat in GLOW_MAT:           # name signs light up at night (B1420): same paint, own material
        mat = GLOW_MAT[mat]
    elif mat == "g_gold":
        mat = "t_goldleaf"                         # B1425: matte gold leaf (metal gold reads black indoors)
    slot = m.slot(mat)
    c_, s_ = math.cos(yaw), math.sin(yaw)
    _report(m, string, ink, back, hgt)
    if not vertical:                                  # B1425: does a roof, beam or post cut through the letters?
        _, _, gx0, gx1 = _glyphs(string, key, solid)
        SIGN_REPORT[-1]["blocked"] = _letters_blocked(m, x, y, z, yaw, hgt, min((gx1 - gx0) * sc, old_w * 1.1), depth)
    lines = [(ch, i) for i, ch in enumerate(string) if not ch.isspace()] if vertical else [(string, 0)]
    for part, i in lines:
        verts, faces, x0, x1 = _glyphs(part, key, solid)
        if not verts:
            continue
        sx = sc
        if not vertical and (x1 - x0) * sc > old_w * 1.1:
            sx = old_w * 1.1 / (x1 - x0)
        if vertical:
            tot = n * hgt + (n - 1) * gap
            zb = z + tot / 2 - i * (hgt + gap) - hgt
        else:
            zb = z - hgt / 2
        xm = (x0 + x1) / 2
        bv = []
        for vx, vy, vz in verts:
            px = (vx - xm) * sx
            py = -depth / 2 - vz * depth
            bv.append(m.bm.verts.new((x + px * c_ - py * s_, y + px * s_ + py * c_, zb + vy * sc)))
        for f in faces:
            try:
                face = m.bm.faces.new([bv[k] for k in f])
                face.material_index = slot
            except ValueError:
                pass


def bush(m, x, y, z, r, mat="t_lawn"):
    """A rounded shrub: a leafy middle with smaller mounds round it (B1557: it was one faceted lump)."""
    ball(m, mat, x, y, z + r * 0.55, r * 0.8, sides=16)
    for k in range(5):
        a = 1.2566 * k + r
        ball(m, mat, x + math.cos(a) * r * 0.42, y + math.sin(a) * r * 0.42, z + r * (0.38 + 0.1 * (k % 2)), r * 0.56, sides=12)


def rooftop(m, w, d, z, seed=0, cx=0.0):
    """Plant on a flat roof centered on x = cx: a stair house, air handlers with fan grilles, vent stacks and a low railing."""
    import random
    r = random.Random(seed)
    m.box("c_concrete", (cx + w * 0.28, d * 0.22, z + 1.4), (min(5.0, w * 0.2), min(4.0, d * 0.2), 2.8))
    for k in range(3 + (w > 30)):
        x, y = cx - w * 0.32 + k * min(4.5, w * 0.16), -d * 0.2 + r.uniform(-1, 1)
        m.box("t_corr", (x, y, z + 0.75), (2.2, 1.4, 1.2))
        m.cyl("g_black", (x, y, z + 1.36), 0.5, 0.04, sides=14)
    for k in range(4):
        m.cyl("t_iron", (cx + r.uniform(-w * 0.4, w * 0.4), r.uniform(-d * 0.4, d * 0.4), z), 0.18, 1.6, sides=8)
    for s_ in (-1, 1):
        m.box("t_iron", (cx, s_ * (d / 2 - 0.4), z + 1.0), (w - 1.0, 0.05, 0.05))
        m.box("t_iron", (cx + s_ * (w / 2 - 0.4), 0, z + 1.0), (0.05, d - 1.0, 0.05))


def forecourt(m, w, y, lamps=True, benches=2, planters=4, mat="c_pave"):
    """Street life in front of a public building: paving, lamp standards, planters with shrubs and benches."""
    m.box(mat, (0, y - 4.0, 0.04), (w, 8.0, 0.08))
    for k in range(planters):
        x = -w / 2 + 2 + k * (w - 4) / max(1, planters - 1)
        if abs(x) < 4.0:
            continue
        m.box("t_ashlar", (x, y - 6.5, 0.36), (1.5, 1.5, 0.72))               # B1609: cut stone with a rim (it was rubble)
        m.box("t_trim", (x, y - 6.5, 0.07), (1.66, 1.66, 0.14))
        for e in (-1, 1):
            m.box("t_trim", (x + e * 0.7, y - 6.5, 0.77), (0.24, 1.64, 0.14))
            m.box("t_trim", (x, y - 6.5 + e * 0.7, 0.765), (1.16, 0.24, 0.13))
        bush(m, x, y - 6.5, 0.75, 0.85)
    if lamps:
        for x in (-w / 2 + 1.0, w / 2 - 1.0):
            m.cyl("t_iron", (x, y - 7.6, 0), 0.1, 4.2, sides=8)
            m.box("t_iron", (x, y - 7.6, 4.2), (0.3, 0.3, 0.15))
            m.cyl("lamp_glass", (x, y - 7.6, 4.35), 0.22, 0.55, sides=8, r1=0.28)
            m.cyl("t_iron", (x, y - 7.6, 4.9), 0.3, 0.2, sides=8, r1=0.05)
    for k in range(benches):
        x = (-1 if k % 2 else 1) * (w / 4)
        m.box("t_wood", (x, y - 7.0, 0.45), (1.8, 0.45, 0.06))
        m.box("t_wood", (x, y - 7.2, 0.75), (1.8, 0.05, 0.4))
        seats_along(x - 0.6, y - 6.98, x + 0.6, y - 6.98, 0.48, 0.0, 1.0, 0.45, 0.48)               # B1444
        for sx in (-0.8, 0.8):
            m.box("t_iron", (x + sx, y - 7.05, 0.22), (0.06, 0.45, 0.44))


def tower_base(m, W, D, H, doors, stone="t_ashlar", metal="t_steel", sign="", board="t_blue", ink="t_white", depth=3.0, grounds=0.0):
    """The street floors of a tower with a lobby (B1559: they were blank dark walls round a flat blue sheet): stone
    corner piers and pilasters, framed glazing over the glass wall, tall side windows, a cornice, a metal canopy with
    the tower's name on it and lights under it, and, with grounds metres of room in front, a planted forecourt."""
    yf = -D / 2
    m.box(stone, (0, 0, H - 0.3), (W + 0.7, D + 0.7, 0.75))                 # cornice, over the edge of the floor above
    m.box(stone, (0, 0, H - 0.82), (W + 0.3, D + 0.3, 0.18))
    top = H - 0.92
    dr = sorted(doors)
    # front piers: the corners, and the middle of each stretch between doors
    px = [-W / 2 + 0.55] + [(a[0] + a[1] / 2 + b[0] - b[1] / 2) / 2 for a, b in zip(dr, dr[1:])] + [W / 2 - 0.55]
    for k, x in enumerate(px):
        w_ = 1.3 if k in (0, len(px) - 1) else 0.8
        m.box(stone, (x, yf - 0.2, top / 2), (w_, 0.5, top))
        m.box(stone, (x, yf - 0.26, 0.4), (w_ + 0.16, 0.6, 0.8))
    for a, b in zip(px, px[1:]):                                          # each bay's glazing bars, clear of its door
        a, b = a + 0.5, b - 0.5
        dd = [d for d in dr if a < d[0] < b]
        n, zt = max(2, int(round((b - a) / 1.7))), max(d[2] for d in dr) + 0.9
        for k in range(n + 1):
            x = a + (b - a) * k / n
            hit = [d for d in dd if abs(x - d[0]) < d[1] / 2 + 0.35]
            z0 = zt if hit else 0.1
            m.box(metal, (x, yf - 0.14, (z0 + top) / 2), (0.09, 0.16, top - z0))
        for z in (0.5, zt, top - 0.06):
            for u0, u1 in spans(a, b, [(d[0], d[1] + 0.5) for d in dd] if z < 1.0 else []):
                m.box(metal, ((u0 + u1) / 2, yf - 0.14, z), (u1 - u0, 0.14, 0.1))
    # the sides and back: pilasters with a tall window in every bay, on a stone foot
    for face, at, L in (('x', -W / 2, D), ('x', W / 2, D), ('y', D / 2, W)):
        sg = 1 if at > 0 else -1
        n = int(L // 4.4)
        windows(m, face, at, -L / 2 + 0.6, L / 2 - 0.6, 1.0, top - 0.3, n, 1, 2.5, top - 2.3, frame=metal)
        for k in range(n + 1):
            u = -L / 2 + 0.6 + (L - 1.2) * k / n
            c, sz = ((at + sg * 0.12, u, top / 2), (0.34, 0.8, top)) if face == 'x' else ((u, at + sg * 0.12, top / 2), (0.8, 0.34, top))
            m.box(stone, c, sz)
        c, sz = ((at + sg * 0.1, 0, 0.35), (0.36, L, 0.7)) if face == 'x' else ((0, at + sg * 0.1, 0.35), (L, 0.36, 0.7))
        m.box(stone, c, sz)
    # the canopy over the middle door, hung on rods, with the name along its edge
    if sign:
        x, dw, dh = min(doors, key=lambda d: abs(d[0]))
        cw, zc = max(dw + 3.6, 0.62 * len(sign) + 1.2), dh + 0.75
        m.box(metal, (x, yf - depth / 2, zc), (cw, depth, 0.24))
        m.box(board, (x, yf - depth - 0.06, zc + 0.36), (cw + 0.1, 0.16, 1.0))
        m.box(metal, (x, yf - depth - 0.06, zc + 0.9), (cw + 0.3, 0.26, 0.09))
        text(m, sign, x, yf - depth - 0.17, zc + 0.36, 0.62, ink, depth=0.04)
        for e in (-1, 1):
            m.beam(metal, (x + e * (cw / 2 - 0.3), yf - depth + 0.2, zc + 0.8), (x + e * (cw / 2 - 0.3), yf - 0.05, min(top - 0.3, zc + 2.2)), 0.06)
            m.cyl("lamp_bulb", (x + e * dw / 2, yf - depth / 2, zc - 0.17), 0.15, 0.06, sides=14)
            night_lamp(x + e * dw / 2, yf - depth / 2, 0.05, zc - 0.2, halo=False)
    if grounds:
        fw = 54.0
        m.box("c_pave", (0, yf - grounds / 2, 0.04), (fw, grounds, 0.08))
        yk = yf - grounds + 2.4
        for e in (-1, 1):                                                 # a tree in a stone curb, a long bed, a bench, a lamp
            for x_, sz_ in ((e * 23.0, 0.62), (e * 11.5, 0.5)):
                m.box(stone, (x_, yk, 0.2), (2.6, 2.6, 0.36))
                m.box("t_lawn", (x_, yk, 0.23), (2.2, 2.2, 0.36))
                shade_tree(x_, yk, "TreeA", sz_, yaw=x_ * 31.0)
            m.box(stone, (e * 17.2, yk, 0.3), (6.0, 1.5, 0.52))
            m.box("g_soil", (e * 17.2, yk, 0.34), (5.6, 1.1, 0.5))
            for k in range(5):
                bush(m, e * 17.2 - 2.2 + k * 1.1, yk, 0.5, 0.5)
            benches(m, e * 6.8, yk + 0.4, 0.08, 1)
            college_lamp(m, e * 9.0, yk + 0.2, 0.08)
            college_lamp(m, e * 20.6, yk + 0.6, 0.08)


LANDMARKS = {}


def landmark(name, title):
    def deco(f):
        LANDMARKS[name] = (title, f)
        return f
    return deco


# ------------------------------------------------------------------ the landmarks (each within 56 x 56 m, or 126 x 126 m)
@landmark("LM_PostOffice", "Post Office")
def post_office(m):
    w, d, h = 34.0, 22.0, 13.0
    F, HALL, T = 0.9, 7.0, 0.4                     # hall floor top, hall height, wall thickness
    doors = [(-1.4, 2.2, 3.8), (1.4, 2.2, 3.8)]
    # the building: a stone podium that is also the hall floor, brick walls with the two front doors open, a ceiling
    # over the hall and the roof above
    m.box("t_ashlar", (0, 0, F / 2), (w + 0.6, d + 0.6, F))
    hollow(m, w, d, F, h, T, wall="t_brick", gaps=doors)
    m.box("t_trim", (0, 0, h - 0.25), (w + 0.7, d + 0.7, 0.5))
    m.box("t_brick", (0, 0, h + 0.35), (w + 0.2, d + 0.2, 0.7))          # parapet
    m.box("c_roof", (0, 0, h + 0.5), (w - 0.6, d - 0.6, 0.5))
    for sx in (-1, 1):                                                    # stone ground course, outside
        m.box("t_ashlar", (sx * (w / 2 + 0.03), 0, 1.6), (0.1, d + 0.1, 1.4))
    m.box("t_ashlar", (0, d / 2 + 0.03, 1.6), (w + 0.1, 0.1, 1.4))
    front_band(m, "t_ashlar", w + 0.1, -d / 2 - 0.03, F, 2.3, 0.1, [(x, dw + 0.6, 2.0) for x, dw, _ in doors])
    for sgn in (-1, 1):                                                   # corner stones, and a cornice on brackets (B1609)
        for sy in (-1, 1):
            for k in range(16):
                a, b = (1.15, 0.75) if k % 2 else (0.75, 1.15)
                m.box("t_ashlar", (sgn * (w / 2 + 0.06 - a / 2), sy * d / 2, 2.65 + k * 0.62), (a, 0.2, 0.57))
                m.box("t_ashlar", (sgn * w / 2, sy * (d / 2 + 0.06 - b / 2), 2.65 + k * 0.62), (0.2, b, 0.57))
        for k in range(20):
            m.box("t_trim", (sgn * (w / 2 + 0.36), -10.4 + 20.8 * k / 19, h - 0.62), (0.5, 0.24, 0.34))
        m.box("t_trim", (sgn * (w / 2 + 0.05), 0, 2.36), (0.3, d + 0.3, 0.14))
    for k in range(32):
        x = -16.4 + 32.8 * k / 31
        m.box("t_trim", (x, d / 2 + 0.36, h - 0.62), (0.24, 0.5, 0.34))
        if abs(x) > 4.6:
            m.box("t_trim", (x, -d / 2 - 0.36, h - 0.62), (0.24, 0.5, 0.34))
    m.box("t_trim", (0, 0, h + 0.05), (w + 1.5, d + 1.5, 0.2))
    m.box("t_trim", (0, d / 2 + 0.05, 2.36), (w + 0.34, 0.3, 0.13))
    for x in (6.0, 9.6, 13.2):
        for s_ in (-1, 1):
            m.box("t_trim", (s_ * 10.6, -d / 2 - 0.05, 2.36), (12.9, 0.3, 0.13)) if x == 6.0 else None
            tall_window(m, 'x', -d / 2, -1, s_ * x, 2.95, 1.9, 2.5, hood="arch", bars=(4, 4))
            tall_window(m, 'x', -d / 2, -1, s_ * x, 8.0, 1.9, 2.9, hood="gable", bars=(4, 5))
    for y in (-8.0, -4.0, 0.0, 4.0, 8.0):
        for s_ in (-1, 1):
            tall_window(m, 'y', s_ * w / 2, s_, y, 2.95, 1.8, 2.5, hood="arch", bars=(3, 4))
            tall_window(m, 'y', s_ * w / 2, s_, y, 8.0, 1.8, 2.9, hood="flat", bars=(3, 5))
    for x in (-13.5, -9.0, -4.5, 0.0, 4.5, 9.0, 13.5):
        tall_window(m, 'x', d / 2, 1, x, 2.95, 1.8, 2.5, hood="arch", bars=(3, 4))
        tall_window(m, 'x', d / 2, 1, x, 8.0, 1.8, 2.9, hood="flat", bars=(3, 5))
    # the central bay (plaster, with a pediment and the clock) stands proud of the wall around the doors
    front_band(m, "t_ashlar", 8.6, -d / 2 - 0.3, 0.0, 13.0, 0.8, [(x, dw, dh + F) for x, dw, dh in doors])
    pediment_at(m, 9.2, -d / 2 - 0.75, -d / 2 + 0.3, h + 0.7, mat="t_ashlar", ratio=0.22)
    clock(m, "LM_PostOffice", (0, -d / 2 - 0.78, 10.6), '-y', 1.3)
    for x, dw, dh in doors:                                               # door frames, and the doors standing open inward
        m.box("t_trim", (x, -d / 2 - 0.72, F + dh + 0.15), (dw + 0.6, 0.2, 0.35))
        for sx in (-1, 1):
            m.box("t_trim", (x + sx * (dw / 2 + 0.15), -d / 2 - 0.72, F + dh / 2), (0.3, 0.16, dh))
            lx, ly = x + sx * (dw / 2 - 0.04), -d / 2 + T + 0.55                 # a leaf: wood below, glass above
            m.box("t_wood", (lx, ly, F + 0.75), (0.06, 1.05, 1.5))
            m.box("t_pane", (lx, ly, F + 2.45), (0.03, 0.8, 1.7))
            for dz in (1.55, dh - 0.05):
                m.box("t_wood", (lx, ly, F + dz), (0.07, 1.05, 0.12))
            for dy in (-0.47, 0.47):
                m.box("t_wood", (lx, ly + dy, F + 2.45), (0.07, 0.12, 1.8))
    steps(m, 10.0, -d / 2 - 1.25, 5, mat="t_ashlar")                                      # up to the plinth's edge (was a 1.4 m gap)
    m.box("t_blue", (0, -d / 2 - 0.82, 7.0), (7.6, 0.06, 1.0))           # blue fascia band with the name
    text(m, "POST OFFICE", 0, -d / 2 - 0.85, 7.0, 0.56, "t_white")
    for x in (-8, 8):                                                     # flagpoles and mailboxes out front
        m.cyl("t_iron", (x, -d / 2 - 4.5, 0), 0.08, 11.0, sides=8)
        m.box("t_red", (x + 0.12, -d / 2 - 4.5, 9.6), (0.04, 2.2, 1.3))
        m.box("t_blue", (x * 0.55, -d / 2 - 4.2, 0.6), (0.6, 0.55, 1.2))
        m.cyl("t_blue", (x * 0.55, -d / 2 - 4.2, 1.2), 0.3, 0.55, sides=12, rot=RY(90) @ Matrix.Translation((0, 0, -0.275)))
    # ---- the public hall inside (B674 landmark interiors)
    iw, id_ = w - 2 * T, d - 2 * T
    top = F + HALL
    m.box("t_plaster", (0, 0, F + 0.01), (iw, id_, 0.02))                 # pale stone slabs in a dark wood border
    tile_floor(m, -iw / 2 + 0.6, iw / 2 - 0.6, -id_ / 2 + 0.6, id_ / 2 - 0.6, F + 0.02, step=1.0, grout="t_wood_old")
    # small dark slate diamonds at every other tile corner (the old post office floor; the plain pale slabs read as a
    # bare white floor in the Unity stills), kept off the door runner
    gx0, gy0 = -iw / 2 + 0.6, -id_ / 2 + 0.6
    for i in range(2, int(iw - 1.2), 2):
        for j in range(2, int(id_ - 1.2), 2):
            x_, y_ = gx0 + i, gy0 + j
            if abs(x_) < 1.2 and -6.2 < y_ < -0.8:
                continue
            m.box("g_black", (x_, y_, F + 0.0315), (0.2, 0.2, 0.003), rot=(0, 0, math.pi / 4))
    for sx in (-1, 1):
        m.box("t_wood_old", (sx * (iw / 2 - 0.3), 0, F + 0.024), (0.6, id_, 0.008))
        m.box("t_wood_old", (0, sx * (id_ / 2 - 0.3), F + 0.024), (iw, 0.6, 0.008))
    m.box("t_ceiling", (0, 0, top + 0.1), (iw, id_, 0.2))
    for sx in (-1, 1):                                                    # plastered hall over a wood wainscot
        m.box("t_wall_butter", (sx * (iw / 2 - 0.02), 0, F + HALL / 2), (0.03, id_, HALL))
        m.box("t_wood", (sx * (iw / 2 - 0.05), 0, F + 0.6), (0.06, id_, 1.2))
        m.box("t_trim", (sx * (iw / 2 - 0.08), 0, F + 1.22), (0.08, id_, 0.08))
    for sy in (-1, 1):
        front_band(m, "t_wall_butter", iw, sy * (id_ / 2 - 0.02), F, top, 0.03, [(x, dw, dh) for x, dw, dh in doors] if sy < 0 else [])
        front_band(m, "t_wood", iw, sy * (id_ / 2 - 0.05), F, F + 1.2, 0.06, [(x, dw, dh) for x, dw, dh in doors] if sy < 0 else [])
    # window glass seen from inside: the lower row of every window (the upper row is above the hall ceiling)
    def inner_panes(face, at, a0, a1, na, ww, wh, zc):
        for i in range(na):
            a = a0 + (a1 - a0) * (i + 0.5) / na
            if face == 'y':
                m.box("t_pane", (a, at, zc), (ww, 0.06, wh))
                for q in (-1, 1):                                                  # B1393: glazing bars
                    m.box("t_trim", (a, at - math.copysign(0.04, at), zc + q * wh / 6), (ww, 0.03, 0.05))
                m.box("t_trim", (a, at - math.copysign(0.04, at), zc), (0.05, 0.03, wh))
                m.box("t_trim", (a, at, zc - wh / 2 - 0.08), (ww + 0.3, 0.24, 0.08))
                for sx in (-1, 1):
                    m.box("t_trim", (a + sx * (ww / 2 + 0.06), at, zc), (0.12, 0.1, wh))
            else:
                m.box("t_pane", (at, a, zc), (0.06, ww, wh))
                m.box("t_trim", (at, a, zc - wh / 2 - 0.08), (0.24, ww + 0.3, 0.08))
                for sx in (-1, 1):
                    m.box("t_trim", (at, a + sx * (ww / 2 + 0.06), zc), (0.1, 0.12, wh))
    zc = 2.5 + (11.5 - 2.5) * 0.25
    inner_panes('y', -id_ / 2 - 0.02, -w / 2 + 2, -4.5, 3, 2.0, 3.0, zc)
    inner_panes('y', -id_ / 2 - 0.02, 4.5, w / 2 - 2, 3, 2.0, 3.0, zc)
    inner_panes('y', id_ / 2 - 0.02, -w / 2 + 2, w / 2 - 2, 7, 1.8, 3.0, zc)
    inner_panes('x', iw / 2 - 0.02, -d / 2 + 2, d / 2 - 2, 4, 1.8, 3.0, zc)
    # the counter across the back with five clerk windows behind glass and brass grilles
    cy = id_ / 2 - 4.0
    m.box("t_wood", (0, cy, F + 0.55), (22.0, 0.8, 1.1))
    m.box("t_wood_old", (0, cy, F + 1.13), (22.4, 0.95, 0.06))
    for k in range(6):
        x = -11.0 + k * 4.4
        m.box("t_wood", (x, cy, F + 2.0), (0.2, 0.2, 1.8))                    # posts between the windows
    m.box("t_wood", (0, cy, F + 3.0), (22.4, 0.3, 0.3))
    for k in range(5):
        x = -8.8 + k * 4.4
        m.box("t_pane", (x, cy, F + 2.0), (2.6, 0.03, 1.5))
        for sx in (-1, 1):
            m.box("t_wood", (x + sx * 1.6, cy, F + 2.0), (1.0, 0.06, 1.6))       # panelled screen beside each window
        for j in range(9):                                                 # the brass grille in the middle
            m.box("g_gold", (x - 0.8 + j * 0.2, cy - 0.04, F + 2.05), (0.02, 0.02, 1.0))
        m.box("t_white", (x, cy - 0.06, F + 2.75), (1.4, 0.02, 0.3))      # window card, lettered (no digits in text())
        text(m, ("STAMPS", "PARCELS", "LETTERS", "MONEY", "INQUIRIES")[k], x, cy - 0.08, F + 2.75, 0.14, "g_black", depth=0.005)
        m.box("g_tan", (x + 0.9, cy - 0.15, F + 1.22), (0.35, 0.25, 0.15))   # a parcel waiting on the counter
    for sx in (-1, 1):                                                    # counter ends back to the walls
        m.box("t_wood", (sx * 11.6, cy + (id_ / 2 - cy) / 2, F + 0.55), (0.8, id_ / 2 - cy, 1.1))
    # behind the counter: sorting cubbies on the back wall and parcels stacked on the floor
    for i in range(14):
        for j in range(6):
            m.box("t_wood", (-9.1 + i * 1.4, id_ / 2 - 0.25, F + 1.4 + j * 0.42), (1.36, 0.45, 0.04))
        m.box("t_wood", (-9.8 + i * 1.4, id_ / 2 - 0.25, F + 2.45), (0.04, 0.45, 2.1))
    import random as _r
    rr = _r.Random(7)
    for k in range(10):
        x, y = rr.uniform(-10, 10), rr.uniform(cy + 0.9, id_ / 2 - 0.8)
        sz = (rr.uniform(0.4, 0.8), rr.uniform(0.3, 0.6), rr.uniform(0.25, 0.5))
        m.box("g_tan", (x, y, F + sz[2] / 2), sz, rot=(0, 0, rr.uniform(-0.3, 0.3)))
    # the left wall: rows of brass-doored post boxes
    bx = -iw / 2 + 0.12
    m.box("t_wood", (bx, -1.0, F + 1.9), (0.24, 9.0, 2.6))
    for i in range(20):
        for j in range(7):
            m.box("g_gold", (bx + 0.13, -5.2 + i * 0.44, F + 0.85 + j * 0.34), (0.02, 0.36, 0.26))
    # the right wall: a notice board and a bench; in the middle, two writing desks with ink stands
    nx = iw / 2 - 0.05
    m.box("t_wood", (nx, -2.0, F + 2.2), (0.06, 3.2, 1.8))
    m.box("t_canvas", (nx - 0.04, -2.0, F + 2.2), (0.02, 2.9, 1.5))
    for k in range(9):
        m.box("t_white", (nx - 0.06, -3.1 + (k % 3) * 1.1 + rr.uniform(-0.15, 0.15), F + 1.7 + (k // 3) * 0.48),
              (0.01, rr.uniform(0.3, 0.45), rr.uniform(0.3, 0.4)))
    m.box("t_wood", (iw / 2 - 0.5, 3.0, F + 0.45), (0.5, 3.0, 0.08))
    seats_along(iw / 2 - 0.5, 1.9, iw / 2 - 0.5, 4.1, F + 0.49, -1.0, 0.0, 0.5, 0.49, back=False)   # B1444
    for sy in (-1.3, 1.3):
        m.box("t_wood", (iw / 2 - 0.5, 3.0 + sy, F + 0.22), (0.45, 0.08, 0.44))
    for x in (-5.0, 5.0):
        m.box("t_wood", (x, -1.5, F + 1.08), (2.4, 0.9, 0.06))
        for sx in (-1, 1):
            for sy in (-1, 1):
                m.box("t_wood", (x + sx * 1.1, -1.5 + sy * 0.38, F + 0.53), (0.08, 0.08, 1.06))
        m.box("t_wood", (x, -1.5, F + 0.2), (2.2, 0.06, 0.06))
        for k in (-0.6, 0.6):
            m.cyl("g_black", (x + k, -1.5, F + 1.11), 0.05, 0.07, sides=8)
            m.box("t_white", (x + k + 0.25, -1.4, F + 1.115), (0.22, 0.3, 0.01))
    runner(m, 0, -3.5, F, 2.0, 5.0, field="t_red", border="t_wood_old", motif_mat="t_wood_old",
           inner_line=True)                                     # B1277/B1393: walnut, not black (read as holes)
    # two rows of cast-iron columns hold up the hall ceiling
    for x in (-8.0, 0.0, 8.0):
        for y in (-4.0, 2.2):
            if x == 0.0 and y < 0:
                continue
            # B1393: cream-painted cast iron with a moulded base, gilt bands, flutes and a capital (black in Unity)
            m.cyl("t_trim", (x, y, F), 0.34, 0.25, sides=16, r1=0.3)
            m.cyl("t_trim", (x, y, F + 0.25), 0.26, 0.3, sides=16, r1=0.2)
            m.cyl("g_gold", (x, y, F + 0.55), 0.21, 0.05, sides=16)
            m.cyl("t_trim", (x, y, F), 0.18, HALL, sides=16)
            for q in range(8):
                a_ = 2 * math.pi * q / 8
                m.box("t_white", (x + 0.18 * math.cos(a_), y + 0.18 * math.sin(a_), F + 0.6 + (HALL - 1.3) / 2),
                      (0.03, 0.03, HALL - 1.3), rot=(0, 0, a_))
            m.cyl("g_gold", (x, y, top - 0.72), 0.21, 0.05, sides=16)
            m.cyl("t_trim", (x, y, top - 0.6), 0.18, 0.5, sides=16, r1=0.42)
            m.box("t_trim", (x, y, top - 0.08), (0.9, 0.9, 0.12))
    # a queue of brass posts and red rope before the windows, a stamp machine and a scale for parcels
    for k in range(7):
        x = -6.0 + k * 2.0
        m.cyl("g_gold", (x, cy - 1.6, F), 0.16, 0.06, sides=10)
        m.cyl("g_gold", (x, cy - 1.6, F), 0.035, 0.95, sides=8)
        m.cyl("g_gold", (x, cy - 1.6, F + 0.95), 0.06, 0.08, sides=10, r1=0.03)
        if k < 6:                                                  # B1277: the queue rope sags between the posts
            pts = [(x + 2.0 * t / 8, cy - 1.6, F + 0.88 - 0.18 * math.sin(math.pi * t / 8)) for t in range(9)]
            for a_, b_ in zip(pts, pts[1:]):
                rod(m, "t_red", a_, b_, 0.03, sides=8)
    m.box("t_red", (-12.5, -6.5, F + 0.8), (0.7, 0.5, 1.6))
    m.box("t_white", (-12.5, -6.76, F + 1.25), (0.5, 0.02, 0.35))
    m.box("t_iron", (12.0, cy - 1.0, F + 0.45), (0.7, 0.6, 0.9))
    m.box("t_iron", (12.0, cy - 1.0, F + 0.93), (0.6, 0.5, 0.05))
    # the big clock over the counter and framed posters along the side walls
    m.cyl("t_wood", (0, id_ / 2 - 0.1, F + 4.6), 0.85, 0.12, sides=20, rot=RX(90))
    m.cyl("t_clock", (0, id_ / 2 - 0.24, F + 4.6), 0.72, 0.02, sides=20, rot=RX(90))
    for y in (-7.0, 6.5):
        m.box("t_wood", (iw / 2 - 0.06, y, F + 3.0), (0.05, 1.5, 1.9))
        m.box("t_sign", (iw / 2 - 0.09, y, F + 3.0), (0.02, 1.3, 1.7))
    # hanging lamps; their light comes from the world builder (LAMPS -> landmarks.json)
    spots = [(-8.0, -2.0), (8.0, -2.0), (-8.0, 3.5), (8.0, 3.5), (0.0, 0.5)]
    for x, y in spots:
        pendant(m, x, y, top, drop=2.4)
    LAMPS["LM_PostOffice"] = [(-6.0, -2.0, 2.6), (6.0, -2.0, 2.6), (0.0, 4.0, 2.4)]
    # second pass (Unity stills, run 51591688635, showed a flat ceiling over a wide bare floor): plaster beams on the
    # column lines and across the hall, a frieze band under the ceiling, palms by the doors, a parcel trolley, a
    # wall map of the postal routes and a hanging "STAMPS  PARCELS" sign over the counter
    for by in (-4.0, 2.2):
        m.box("t_trim", (0, by, top - 0.22), (iw - 0.1, 0.4, 0.44))
    for k in range(9):
        bx_ = -12.0 + k * 3.0
        m.box("t_trim", (bx_, 0, top - 0.15), (0.3, id_ - 0.1, 0.3))
    for sx in (-1, 1):
        m.box("t_trim", (sx * (iw / 2 - 0.1), 0, top - 0.5), (0.14, id_ - 0.1, 0.5))
    for sy in (-1, 1):
        m.box("t_trim", (0, sy * (id_ / 2 - 0.1), top - 0.5), (iw - 0.1, 0.14, 0.5))
    for x in (-4.6, 4.6):
        plant(m, x, -id_ / 2 + 1.0, F, 1.3)
    tx_, ty_ = 9.5, -6.0                                                  # a parcel trolley
    m.box("t_iron", (tx_, ty_, F + 0.35), (1.2, 0.7, 0.04))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.cyl("g_black", (tx_ + sx * 0.5, ty_ + sy * 0.3, F), 0.08, 0.12, sides=8)
    m.beam("t_iron", (tx_ - 0.6, ty_ - 0.35, F + 0.35), (tx_ - 0.7, ty_ - 0.35, F + 1.1), 0.03)
    m.beam("t_iron", (tx_ - 0.6, ty_ + 0.35, F + 0.35), (tx_ - 0.7, ty_ + 0.35, F + 1.1), 0.03)
    m.beam("t_iron", (tx_ - 0.7, ty_ - 0.35, F + 1.1), (tx_ - 0.7, ty_ + 0.35, F + 1.1), 0.03)
    for q, (sx_, sz_) in enumerate(((0.5, 0.35), (0.4, 0.3), (0.35, 0.25))):
        m.box("g_tan", (tx_ + 0.1 - q * 0.05, ty_, F + 0.37 + sum(z for _, z in ((0.5, 0.35), (0.4, 0.3), (0.35, 0.25))[:q]) + sz_ / 2),
              (sx_ * 1.4, sx_, sz_), rot=(0, 0, 0.1 * q))
    mx_ = iw / 2 - 0.06                                                    # the route map on the right wall
    m.box("t_wood", (mx_, -6.5, F + 2.4), (0.05, 2.6, 1.7))
    m.box("t_canvas", (mx_ - 0.035, -6.5, F + 2.4), (0.02, 2.4, 1.5))
    for q in range(6):
        m.box(("t_red", "t_blue", "t_green")[q % 3], (mx_ - 0.05, -7.4 + q * 0.35, F + 2.0 + (q * 37 % 9) * 0.1),
              (0.01, 0.5, 0.04), rot=(0.4 * (q % 2) - 0.2, 0, 0))
    m.box("g_black", (0, cy - 0.3, F + 2.85), (6.0, 0.06, 0.6))             # hung low enough to leave the clock clear
    for sx in (-1, 1):
        m.beam("t_iron", (sx * 2.6, cy - 0.3, F + 3.15), (sx * 2.6, cy - 0.3, top - 0.44), 0.02)
    text(m, "STAMPS  PARCELS", 0, cy - 0.34, F + 2.85, 0.32, "g_gold", depth=0.02)
    rooftop(m, w, d, h + 0.75, 1)
    forecourt(m, w, -d / 2 - 2.6)
    for k in range(14):                                                   # cornice brackets
        m.box("t_trim", (-w / 2 + 1.2 + k * (w - 2.4) / 13, -d / 2 - 0.3, h - 0.7), (0.25, 0.5, 0.5))
    for k in range(3):                                                    # loading dock and mail vans' bays at the back
        x = -8 + k * 8
        m.box("c_concrete", (x, d / 2 + 1.5, 0.6), (6.5, 3.0, 1.2))
        m.box("t_corr", (x, d / 2 + 0.05, 3.2), (4.0, 0.1, 3.8))
    return w, d, h + 6


@landmark("LM_Bank", "City Bank")
def bank(m):
    w, d, h = 30.0, 26.0, 16.0
    F, HALL, T = 1.8, 9.0, 0.5                     # banking hall floor (level with the podium), its height, walls
    DW, DH = 3.2, 5.2
    m.box("t_ashlar", (0, 0, F / 2), (w + 0.6, d + 0.6, F))
    hollow(m, w, d, F, h, T, wall="t_wall_gray", gaps=[(0.0, DW, DH)])
    for k in range(int(h / 0.9)):                                         # rusticated stone courses
        z = 1.2 + k * 0.9
        for sx in (-1, 1):
            m.box("t_trim", (sx * (w / 2 + 0.03), 0, z), (0.06, d + 0.06, 0.06))
        m.box("t_trim", (0, d / 2 + 0.03, z), (w + 0.06, 0.06, 0.06))
        front_band(m, "t_trim", w + 0.06, -d / 2 - 0.03, z - 0.03, z + 0.03, 0.06, [(0.0, DW + 0.8, 9.0)] if F < z < F + DH + 0.3 else [])
    bank_outside(m, w, d, F, h, DW, DH)
    m.box("t_trim", (0, -d / 2 - 1.4, 0.9), (w - 2, 4.2, 1.8))              # podium
    steps(m, w - 6, -d / 2 - 4.9, 6, rise=0.3, run=0.45, mat="t_ashlar")                  # meets the porch (was a 0.3 m slot, B1073)
    # the bronze door frame, with the doors folded back against the reveal
    m.box("t_iron", (0, -d / 2 - 0.1, F + DH + 0.25), (DW + 0.7, 0.24, 0.5))
    for sx in (-1, 1):
        m.box("t_iron", (sx * (DW / 2 + 0.18), -d / 2 - 0.08, F + DH / 2), (0.36, 0.2, DH))
        m.box("t_iron", (sx * (DW / 2 - 0.05), -d / 2 + T + 0.8, F + DH / 2 - 0.1), (0.08, 1.6, DH - 0.3))
    forecourt(m, w, -d / 2 - 5.2, lamps=False, benches=2, planters=4)
    # ---- the banking hall inside (B674 landmark interiors)
    iw, id_ = w - 2 * T, d - 2 * T
    top = F + HALL
    m.box("t_floor_check", (0, 0, F + 0.01), (iw, id_, 0.02))
    # a marble floor of big pale slabs inside a dark border, instead of the checkerboard
    m.box("t_wood_old", (0, 0, F + 0.022), (iw - 0.2, id_ - 0.2, 0.004))
    tile_floor(m, -iw / 2 + 0.9, iw / 2 - 0.9, -id_ / 2 + 0.9, id_ / 2 - 0.9, F + 0.02, step=1.5)
    room_shade(m, -iw / 2, iw / 2, -id_ / 2, id_ / 2, F)                  # B1038: dimmer edges and corners
    m.box("t_hall_ceiling", (0, 0, top + 0.1), (iw, id_, 0.2))   # B1038: lit-looking (unlit plaster)
    for sx in (-1, 1):
        m.box("t_wall_sage", (sx * (iw / 2 - 0.02), 0, F + HALL / 2), (0.03, id_, HALL))
        wainscot(m, 'y', sx * (iw / 2 - 0.035), -id_ / 2, id_ / 2, F, h=1.4, sgn=-sx)       # panelled walnut dado
    for sy in (-1, 1):
        g_ = [(0.0, DW, DH)] if sy < 0 else []
        front_band(m, "t_wall_sage", iw, sy * (id_ / 2 - 0.02), F, top, 0.03, g_)
        wainscot(m, 'x', sy * (id_ / 2 - 0.035), -iw / 2, iw / 2, F, h=1.4, sgn=-sy,
                 gaps=[(0.0, DW + 0.4)] if sy < 0 else [(0.0, 4.6)])
    for sx in (-1, 1):                                                    # a coffered cornice round the ceiling
        m.box("t_trim", (sx * (iw / 2 - 0.25), 0, top - 0.25), (0.5, id_, 0.5))
    for sy in (-1, 1):
        m.box("t_trim", (0, sy * (id_ / 2 - 0.25), top - 0.25), (iw, 0.5, 0.5))
    coffered(m, -iw / 2 + 0.5, iw / 2 - 0.5, -id_ / 2 + 0.5, id_ / 2 - 0.5, top, 7, 6)   # B1030 coffers, not 3 bare beams
    # two rows of fluted stone columns along the hall
    for x in (-8.5, 8.5):
        for y in (-6.0, -1.0, 4.0):
            column(m, x, y, F, HALL - 0.6, 0.5, "t_plaster")
    # the tellers' counter across the back: marble top, six windows with bronze grilles, a gate at one end
    cy = id_ / 2 - 5.0
    m.box("t_wood_old", (0, cy, F + 0.58), (19.0, 0.9, 1.15))
    shade(m, 0, cy, F, 19.0, 0.9)
    m.box("t_plaster", (0, cy, F + 1.18), (19.4, 1.05, 0.07))
    for k in range(7):
        m.box("t_iron", (-9.0 + k * 3.0, cy, F + 2.25), (0.14, 0.14, 2.1))
    m.box("t_iron", (0, cy, F + 3.35), (19.2, 0.2, 0.16))
    for k in range(6):
        x = -7.5 + k * 3.0
        m.box("t_pane", (x, cy, F + 2.2), (1.6, 0.03, 1.4))
        for j in range(7):
            m.box("t_iron", (x - 0.6 + j * 0.2, cy - 0.04, F + 2.1), (0.02, 0.02, 0.8))
        for sx in (-1, 1):
            m.box("t_wood_old", (x + sx * 1.15, cy, F + 2.2), (0.6, 0.06, 1.9))
        m.box("g_gold", (x, cy - 0.06, F + 3.1), (0.9, 0.02, 0.22))
        m.box("t_white", (x + 0.5, cy - 0.3, F + 1.22), (0.3, 0.22, 0.01))       # a deposit slip
    m.box("t_wood_old", (-10.5, cy, F + 0.58), (2.0, 0.9, 1.15))
    m.box("t_wood_old", (10.6, cy + 2.5, F + 0.58), (0.9, 4.1, 1.15))
    # the vault door in the back wall: a round steel door with its bars, hinges and wheel, standing ajar
    vy = id_ / 2 - 0.08
    m.cyl("t_iron", (0, vy, F + 2.6), 2.1, 0.12, sides=28, rot=RX(90))
    m.cyl("g_gold", (0, vy - 0.12, F + 2.6), 1.7, 0.22, sides=28, rot=RX(90))
    m.cyl("t_iron", (0, vy - 0.34, F + 2.6), 1.55, 0.05, sides=28, rot=RX(90))
    for k in range(6):
        a_ = math.pi * k / 3
        m.beam("g_gold", (0, vy - 0.42, F + 2.6), (math.cos(a_) * 0.6, vy - 0.42, F + 2.6 + math.sin(a_) * 0.6), 0.06, 0.06)
    m.cyl("g_gold", (0, vy - 0.42, F + 2.6), 0.16, 0.1, sides=12, rot=RX(90))
    # standing desks for writing out slips, benches, potted palms, a rope line and chandeliers
    for x in (-4.0, 4.0):                                                 # B1030: panelled pedestal desks, not crates
        pedestal_desk(m, x, -2.0, F, w=2.6, d=1.0, h=1.1)
        shade(m, x, -2.0, F, 2.6, 1.0)
        m.box("g_gold", (x, -2.0, F + 1.55), (2.24, 0.04, 0.03))
        for e in (-1.1, 1.1):
            m.cyl("g_gold", (x + e, -2.0, F + 1.1), 0.02, 0.45, sides=6)
        bankers_lamp(m, x, -2.0, F + 1.56)
        for e in (-0.7, 0.7):
            m.cyl("g_black", (x + e, -2.3, F + 1.1), 0.05, 0.07, sides=8)    # inkwells and pens
            m.beam("g_black", (x + e, -2.3, F + 1.17), (x + e + 0.05, -2.24, F + 1.32), 0.012)
            m.box("t_white", (x + e * 0.5, -2.32, F + 1.105), (0.22, 0.3, 0.01), rot=(0, 0, 0.2 * e))
            m.box("t_white", (x + e * 0.5, -1.7, F + 1.105), (0.22, 0.3, 0.01), rot=(0, 0, -0.15 * e))
    for sx in (-1, 1):
        m.box("t_wood_old", (sx * (iw / 2 - 0.6), -5.0, F + 0.45), (0.5, 3.4, 0.08))
        for dy in (-1.5, 1.5):
            m.box("t_wood_old", (sx * (iw / 2 - 0.6), -5.0 + dy, F + 0.22), (0.45, 0.08, 0.44))
        for y in (-8.5, 7.5):
            m.cyl("c_concrete", (sx * (iw / 2 - 1.0), y, F), 0.35, 0.6, sides=12, r1=0.42)
            bush(m, sx * (iw / 2 - 1.0), y, F + 0.6, 0.6)
    for k in range(6):
        x = -5.0 + k * 2.0
        m.cyl("g_gold", (x, cy - 1.8, F), 0.16, 0.06, sides=10)
        m.cyl("g_gold", (x, cy - 1.8, F), 0.035, 0.95, sides=8)
        if k < 5:
            m.beam("t_red", (x, cy - 1.8, F + 0.85), (x + 2.0, cy - 1.8, F + 0.85), 0.05, 0.05)
    runner(m, 0, -id_ / 2 + 3.8, F, 2.8, 7.0, field="g_leather")         # an oxblood runner from the doors (B1038)
    for x, y in ((-4.0, -4.0), (4.0, -4.0), (-4.0, 2.5), (4.0, 2.5)):
        m.box("g_gold", (x, y, top - 1.2), (0.03, 0.03, 2.4))
        for k in range(8):                                                # a ring of glowing globes (lamp_bulb is unlit, so it reads as lit)
            a_ = 2 * math.pi * k / 8
            m.cyl("lamp_bulb", (x + math.cos(a_) * 0.55, y + math.sin(a_) * 0.55, top - 2.55), 0.11, 0.24, sides=8)
        m.cyl("g_gold", (x, y, top - 2.45), 0.62, 0.06, sides=16)
        glow(m, x, y, F + 0.08, 3.2)                                       # B1038: a warm pool on the floor below
        glow(m, x, y, top, 2.4, sgn=-1)                                    # and on the ceiling above
    for a0, a1, n_ in ((-w / 2 + 3, -3, 2), (3, w / 2 - 3, 2)):          # the lower front windows, seen from inside
        for i in range(n_):
            x = a0 + (a1 - a0) * (i + 0.5) / n_
            m.box("t_pane", (x, -id_ / 2 + 0.02, 5.5), (1.8, 0.06, 3.4))
            m.box("t_trim", (x, -id_ / 2 + 0.1, 5.5 - 1.78), (2.1, 0.24, 0.1))
    for sx in (-1, 1):
        for i in range(4):
            y = -d / 2 + 3 + (d - 6) * (i + 0.5) / 4
            m.box("t_pane", (sx * (iw / 2 - 0.02), y, 5.5), (0.06, 1.8, 3.4))
            m.box("t_trim", (sx * (iw / 2 - 0.1), y, 5.5 - 1.78), (0.24, 2.1, 0.1))
    # B1030: pilasters between the side windows, framed upper panels, a clock over the vault, a brass sign on the
    # counter and two loan officers' desks behind a low brass rail in the front corners
    for sx in (-1, 1):
        for y in (-10.0, -5.0, 0.0, 5.0, 10.0):
            px = sx * (iw / 2 - 0.1)
            m.box("t_plaster", (px, y, F + 1.4 + (HALL - 1.9) / 2), (0.14, 0.7, HALL - 1.9))
            m.box("t_trim", (px - sx * 0.03, y, top - 0.62), (0.2, 0.9, 0.24))
            m.box("t_trim", (px - sx * 0.03, y, F + 1.5), (0.2, 0.86, 0.2))
        for y in (-7.5, -2.5, 2.5, 7.5):                                  # moulded frames above the windows
            for dz in (0.0, 1.5):
                m.box("t_trim", (sx * (iw / 2 - 0.05), y, F + 6.0 + dz), (0.05, 2.6, 0.06))
            for dy in (-1.3, 1.3):
                m.box("t_trim", (sx * (iw / 2 - 0.05), y + dy, F + 6.75), (0.05, 0.06, 1.56))
    clock(m, "LM_Bank", (0, id_ / 2 - 0.06, F + 6.4), '-y', 0.9)
    for sx in (-1, 1):                                                    # B1038: glowing brass sconces on the pilasters
        for y in (-10.0, -5.0, 0.0, 5.0, 10.0):
            px = sx * (iw / 2 - 0.17)
            m.box("g_gold", (px, y, F + 3.6), (0.05, 0.2, 0.36))
            m.beam("g_gold", (px, y, F + 3.55), (px - sx * 0.3, y, F + 3.75), 0.03)
            m.cyl("lamp_bulb", (px - sx * 0.3, y, F + 3.75), 0.13, 0.26, sides=10, r1=0.09)
            glow(m, sx * (iw / 2 - 0.02), y, F + 4.0, 1.3, axis='x', sgn=-sx)   # B1038: warm wash on the wall
    m.box("t_wood_old", (0, cy - 0.5, F + 1.3), (2.0, 0.06, 0.24))
    text(m, "TELLERS", 0, cy - 0.54, F + 1.3, 0.16, "g_gold", depth=0.01)
    for sx in (-1, 1):
        ox = sx * 11.6
        pedestal_desk(m, ox, -9.6, F, w=2.2, d=1.0, h=0.78, top="g_leather", rot=math.pi)
        shade(m, ox, -9.6, F, 2.2, 1.0)
        bankers_lamp(m, ox - sx * 0.6, -9.5, F + 0.78)
        chair(m, ox, -8.6, F, rot=0.0, mat="g_leather")
        for e in (-0.5, 0.5):
            chair(m, ox + e, -10.7, F, rot=math.pi, mat="g_leather")
        m.box("t_white", (ox + 0.3, -9.7, F + 0.785), (0.3, 0.22, 0.01))
        for k in range(5):                                                # the low brass rail round the corner
            px_ = sx * (9.6 + k * 1.1)
            m.cyl("g_gold", (px_, -7.4, F), 0.03, 0.95, sides=8)
        m.box("g_gold", (sx * 11.8, -7.4, F + 0.95), (4.6, 0.05, 0.05))
        m.box("g_gold", (sx * 11.8, -7.4, F + 0.5), (4.6, 0.03, 0.03))
    LAMPS["LM_Bank"] = [(-4.0, -3.0, 6.3), (4.0, -3.0, 6.3), (0.0, 4.0, 6.3), (0.0, -9.0, 6.3), (-11.6, -9.6, 4.0), (11.6, -9.6, 4.0)]
    LAMPS["LM_Bank:floor"] = F
    for x in (-w / 2 + 2, w / 2 - 2):                                     # bronze lamp standards
        m.cyl("t_iron", (x, -d / 2 - 5.8, 0), 0.12, 4.0, sides=8)
        m.cyl("lamp_glass", (x, -d / 2 - 5.8, 4.0), 0.3, 0.7, sides=8)
    return w, d + 6, h + 3.5


# ---- realism kit for the bank, department store, station, mall and city hall (B1030-B1039): coffered ceilings,
# panelled dados, patterned runners, inlaid floor medallions, banker's lamps and stone coursing, so the big halls
# stop reading as flat painted boxes

def coffered(m, x0, x1, y0, y1, z, nx, ny, beam="t_trim", d=0.42, w=0.32, rosette="g_gold", rim="t_plaster"):
    """A coffered ceiling under the ceiling at z: a grid of deep beams, a stepped rim inside every coffer and a small
    gilded rosette in its middle."""
    cw, cd = (x1 - x0) / nx, (y1 - y0) / ny
    for i in range(nx + 1):
        m.box(beam, (x0 + i * cw, (y0 + y1) / 2, z - d / 2), (w, y1 - y0 + w, d))
    for j in range(ny + 1):
        m.box(beam, ((x0 + x1) / 2, y0 + j * cd, z - d / 2), (x1 - x0 + w, w, d))
    for i in range(nx):
        for j in range(ny):
            cx, cy = x0 + (i + 0.5) * cw, y0 + (j + 0.5) * cd
            for s in (-1, 1):                                             # the stepped rim (a small cove)
                m.box(rim, (cx + s * (cw - w) / 2, cy, z - 0.09), (0.12, cd - w, 0.18))
                m.box(rim, (cx, cy + s * (cd - w) / 2, z - 0.09), (cw - w - 0.24, 0.12, 0.18))
            if rosette:
                m.cyl(rosette, (cx, cy, z - 0.07), 0.22, 0.07, sides=12, r1=0.12)


def spans(a0, a1, gaps):
    """The runs of a line from a0 to a1 left between gaps (centre, width)."""
    out, u = [], a0
    for gc, gw in sorted(gaps):
        if gc - gw / 2 > u:
            out.append((u, gc - gw / 2))
        u = max(u, gc + gw / 2)
    if a1 > u:
        out.append((u, a1))
    return [(a, b) for a, b in out if b - a > 0.05]


def wall_doors(axis, at, near=0.6):
    """The doorways (centre, width + 0.2) already cut in this model's walls along axis near the line at (B1452)."""
    return [(g, gw + 0.2) for (mdl, ax, g, w, gw, gh, z0, t) in DOORWAYS
            if mdl == CUR_LM[0] and ax == axis and abs(w - at) < t / 2 + near and gh >= 1.9]


def wainscot(m, axis, at, a0, a1, z, h=1.25, sgn=1, panel=1.3, mat="t_wood_old", face="t_wood", gaps=()):
    """Panelled dado along a wall: skirting, raised panels between stiles and a moulded cap rail. axis = the wall's
    run ('x' or 'y'), at = the wall face's coordinate, sgn = the room side (+1 toward +y / +x). Gaps (center, width)
    skip doorways."""
    def put(mat_, u0, u1, zc, hz, off, dep):
        c, L = (u0 + u1) / 2, u1 - u0
        if axis == 'x':
            m.box(mat_, (c, at + sgn * off, zc), (L, dep, hz))
        else:
            m.box(mat_, (at + sgn * off, c, zc), (dep, L, hz))
    gaps = list(gaps) + wall_doors(axis, at)                             # B1452: never across a doorway
    runs, u = [], a0
    for gc, gw in sorted(gaps):
        if gc - gw / 2 > u:
            runs.append((u, gc - gw / 2))
        u = max(u, gc + gw / 2)
    if a1 > u:
        runs.append((u, a1))
    # B1491: a doorway past the end (a1) used to stretch the panelling on to it, doubled over the next run
    for u0, u1 in ((max(p, a0), min(q, a1)) for p, q in runs):
        if u1 - u0 < 0.3:
            continue
        put(mat, u0, u1, z + h / 2, h, 0.03, 0.06)                        # the backing boards
        put(mat, u0, u1, z + 0.1, 0.2, 0.06, 0.06)                        # skirting
        put("t_trim", u0, u1, z + h - 0.03, 0.08, 0.08, 0.1)              # cap rail
        n = max(1, int(round((u1 - u0) / panel)))
        pw = (u1 - u0) / n
        for k in range(n):
            p0 = u0 + k * pw
            put(face, p0 + 0.12, p0 + pw - 0.12, z + 0.2 + (h - 0.3) / 2, h - 0.62, 0.075, 0.03)   # raised panel


WEAVE = {"t_red": "t_weave_red", "t_blue": "t_weave_blue", "t_green": "t_weave_green"}


def runner(m, x, y, z, w, d, field="t_red", border="t_wood_old", line="g_gold", axis='y', motif=True, motif_mat=None,
           inner_line=False):
    """A patterned carpet runner: a dark border, a thin gilt line, a field with a row of lozenges and fringes at
    both ends, instead of one flat red sheet."""
    field = WEAVE.get(field, field)                                       # B1460: a woven damask field, not flat color
    m.box(border, (x, y, z + 0.038), (w, d, 0.008))
    m.box(line, (x, y, z + 0.046), (w - 0.36, d - 0.36, 0.004))
    m.box(field, (x, y, z + 0.052), (w - 0.46, d - 0.46, 0.004))
    L, W = (d, w) if axis == 'y' else (w, d)
    if inner_line:                                                        # B1294: a second gilt line inside the border
        m.box(line, (x, y, z + 0.0545), (w - 0.66, d - 0.66, 0.003))
        m.box(field, (x, y, z + 0.0555), (w - 0.74, d - 0.74, 0.003))
    if motif:
        n = max(1, int((L - 0.8) / 1.5))
        for k in range(n):
            u = -L / 2 + 0.4 + (k + 0.5) * (L - 0.8) / n
            px, py = (x, y + u) if axis == 'y' else (x + u, y)
            s = min(W * 0.36, 0.7)
            m.box(motif_mat or border, (px, py, z + 0.058), (s, s, 0.004), rot=(0, 0, math.pi / 4))
            if inner_line:                                                # B1294: a gilt outline round each lozenge
                m.box(line, (px, py, z + 0.056), (s + 0.08, s + 0.08, 0.004), rot=(0, 0, math.pi / 4))
            m.box(line, (px, py, z + 0.064), (s * 0.45, s * 0.45, 0.004), rot=(0, 0, math.pi / 4))
    for e in (-1, 1):                                                     # fringes
        for q in range(int(W / 0.04)):                                    # B1483: close-set tan tufts, not sparse white dashes
            v = -W / 2 + 0.02 + q * 0.04
            if axis == 'y':
                m.box("g_tan", (x + v, y + e * (d / 2 + 0.045), z + 0.036), (0.022, 0.09, 0.004))
            else:
                m.box("g_tan", (x + e * (w / 2 + 0.045), y + v, z + 0.036), (0.09, 0.022, 0.004))


def medallion(m, x, y, z, r, rings=("t_wood_old", "t_trim", "g_gold", "t_plaster"), star=("t_wood_old", "t_trim"), points=8):
    """An inlaid stone compass in the floor: concentric marble rings and a star of long and short points."""
    for k, mt in enumerate(rings):
        m.cyl(mt, (x, y, z + 0.034 + 0.006 * k), r * (1.0 - 0.07 * k), 0.006, sides=40)
    zz = z + 0.042 + 0.006 * len(rings)
    for k in range(points * 2):
        a = 2 * math.pi * k / (points * 2)
        long_ = k % 2 == 0
        R = r * (0.78 if long_ else 0.5)
        hw = r * (0.12 if long_ else 0.09)
        mt = star[0] if long_ else star[1]
        tip = (x + math.cos(a) * R, y + math.sin(a) * R, zz + (0.006 if long_ else 0.0))
        l_ = (x + math.cos(a + math.pi / 2) * hw, y + math.sin(a + math.pi / 2) * hw, tip[2])
        r_ = (x + math.cos(a - math.pi / 2) * hw, y + math.sin(a - math.pi / 2) * hw, tip[2])
        m.poly(mt, [r_, tip, l_])
        m.poly(mt, [l_, (x - math.cos(a) * hw * 0.2, y - math.sin(a) * hw * 0.2, tip[2]), r_])
    m.cyl("g_gold", (x, y, zz + 0.008), r * 0.08, 0.004, sides=16)


def glow(m, x, y, z, r, axis='z', sgn=1, layers=8):
    """B1038 lamp-light fake: stacked see-through warm sheets (t_glowwash, unlit, about 3% each), largest first, so
    a wall, floor or ceiling brightens softly toward the spot nearest a lamp, whatever URP's per-object light limit.
    axis is the surface's normal ('x', 'y' or 'z'); sgn is the side the sheets stand out to."""
    n = int(round(layers * 1.5))                                         # B1038: half again as many, fainter
    for k in range(n):                                                    # sheets (3% each), so no rings show
        rr = r * (1.0 - 0.8 * k / n)                                      # evenly shrinking discs
        o = sgn * (0.012 + 0.002 * k)
        if axis == 'z':
            m.cyl("t_glowwash", (x, y, z + o), rr, 0.001, sides=20)
        elif axis == 'x':
            m.cyl("t_glowwash", (x + o, y, z), rr, 0.001, sides=20, rot=RY(90))
        else:
            m.cyl("t_glowwash", (x, y + o, z), rr, 0.001, sides=20, rot=RXq(90))


def glow_rect(m, x, y, z, w, d, layers=6, sgn=1):
    """glow() for a long light (a strip or a row of panels): stacked warm see-through rectangles on the floor (or,
    with sgn=-1, hanging under a ceiling), each sheet smaller on every side by the same step."""
    n = int(round(layers * 1.5))
    for k in range(n):
        g = 0.8 * min(w, d) * k / n
        m.box("t_glowwash", (x, y, z + sgn * (0.012 + 0.002 * k)), (w - g, d - g, 0.001))


def shade(m, x, y, z, w, d, layers=6, grow=0.12):
    """B1038 baked-shadow fake: stacked see-through dark sheets (t_shade, about 10% each), smallest on top, so the
    floor darkens softly toward the middle of whatever stands there (counters, benches, kiosks)."""
    for k in range(layers):
        g = grow * (layers - 1 - k)
        m.box("t_shade", (x, y, z + 0.075 + 0.002 * k), (w + 2 * g, d + 2 * g, 0.001))


def shade_disc(m, x, y, z, r, layers=6, grow=0.12):
    """The round version of shade(), for fountains, round kiosks and planters."""
    for k in range(layers):
        m.cyl("t_shade", (x, y, z + 0.075 + 0.002 * k), r + grow * (layers - 1 - k), 0.001, sides=24)


def room_shade(m, x0, x1, y0, y1, z, bands=(0.2, 0.45, 0.75, 1.1, 1.6, 2.2), walls="nsew"):
    """Ambient-occlusion fake for a room's floor: overlapping dark bands along the walls (the corners, where two
    walls' bands overlap, come out darkest), the way a real room is dimmer at its edges than under its lamps."""
    for b in bands:
        if 's' in walls:
            m.box("t_shade", ((x0 + x1) / 2, y0 + b / 2, z + 0.074), (x1 - x0, b, 0.001))
        if 'n' in walls:
            m.box("t_shade", ((x0 + x1) / 2, y1 - b / 2, z + 0.074), (x1 - x0, b, 0.001))
        if 'w' in walls:
            m.box("t_shade", (x0 + b / 2, (y0 + y1) / 2, z + 0.074), (b, y1 - y0, 0.001))
        if 'e' in walls:
            m.box("t_shade", (x1 - b / 2, (y0 + y1) / 2, z + 0.074), (b, y1 - y0, 0.001))


def bankers_lamp(m, x, y, z, rot=0.0):
    """A brass desk lamp with a green glass shade lit from inside."""
    c, s_ = math.cos(rot), math.sin(rot)
    m.cyl("g_gold", (x, y, z), 0.09, 0.03, sides=12, r1=0.07)
    m.cyl("g_gold", (x, y, z + 0.03), 0.012, 0.3, sides=6)
    m.box("t_green", (x, y, z + 0.36), (0.36, 0.13, 0.07), rot=(0, 0, rot))
    m.box("lamp_bulb", (x, y, z + 0.322), (0.3, 0.09, 0.01), rot=(0, 0, rot))
    m.beam("g_gold", (x - c * 0.16, y - s_ * 0.16, z + 0.41), (x + c * 0.16, y + s_ * 0.16, z + 0.41), 0.012)
    glow_rect(m, x, y, z - 0.008, 0.9, 0.6, layers=4)                     # B1038: its light on the desk top


def coursing(m, axis, at, a0, a1, z0, z1, sgn=1, step=0.62, mat="t_trim", joint=True, run=1.8):
    """Ashlar coursing on a plain wall: fine horizontal joints every step, with staggered vertical joints, so a flat
    painted wall reads as dressed stone blocks."""
    k = 0
    z = z0 + step
    while z < z1 - 0.05:
        if axis == 'x':
            m.box(mat, ((a0 + a1) / 2, at + sgn * 0.012, z), (a1 - a0, 0.012, 0.03))
        else:
            m.box(mat, (at + sgn * 0.012, (a0 + a1) / 2, z), (0.012, a1 - a0, 0.03))
        if joint:
            u = a0 + (run * 0.5 if k % 2 else run)
            while u < a1 - 0.2:
                if axis == 'x':
                    m.box(mat, (u, at + sgn * 0.012, z - step / 2), (0.03, 0.012, step))
                else:
                    m.box(mat, (at + sgn * 0.012, u, z - step / 2), (0.012, 0.03, step))
                u += run
        z += step
        k += 1


def pedestal_desk(m, x, y, z, w=2.4, d=0.9, h=1.05, rot=0.0, top="t_stone", body="t_wood_old", panel="t_wood"):
    """A standing writing desk: a stone top with a brass edge, two panelled pedestals and a recessed middle."""
    c, s_ = math.cos(rot), math.sin(rot)
    def at(u, v):
        return (x + u * c - v * s_, y + u * s_ + v * c)
    R = (0, 0, rot)
    m.box(top, (*at(0, 0), z + h - 0.04), (w, d, 0.08), rot=R)
    m.box("g_gold", (*at(0, -d / 2 - 0.01), z + h - 0.04), (w, 0.02, 0.09), rot=R)
    m.box(body, (*at(0, 0), z + h - 0.16), (w - 0.1, d - 0.1, 0.16), rot=R)              # apron
    m.box(body, (*at(0, 0.05), z + (h - 0.24) / 2), (w - 1.3, d - 0.4, h - 0.24), rot=R)  # recessed middle
    for su in (-1, 1):
        u = su * (w / 2 - 0.35)
        m.box(body, (*at(u, 0), z + (h - 0.24) / 2), (0.6, d - 0.14, h - 0.24), rot=R)
        m.box(body, (*at(u, 0), z + 0.04), (0.68, d - 0.06, 0.08), rot=R)                  # plinth
        for sv in (-1, 1):
            m.box(panel, (*at(u, sv * (d / 2 - 0.06)), z + (h - 0.24) / 2 + 0.02), (0.44, 0.02, h - 0.5), rot=R)


def escalator(m, sx, SX, UX, UZ, Y0, run=9.5, w=1.5):
    """B1035: an escalator up to the mall's upper walkway on side sx, beside the end wall of the shops: a walkable
    ramp with step grooves between glass balustrades with black handrails, steel skirts and a clad truss, rising
    toward the centre onto a landing joined to the front end of the walkway, which has glass round its open edges."""
    yc = Y0 - 1.55                                                        # the escalator's center line
    xt, xb = sx * (SX + UX), sx * (SX + UX + run)                         # top and bottom ends
    L = math.hypot(run, UZ)
    a = math.atan2(UZ, run)
    ry = -a if sx < 0 else a                                              # tilt so the inner end is up
    mid = ((xt + xb) / 2, yc, UZ / 2)
    ux, uz = (xt - xb) / L, UZ / L                                        # unit vector bottom -> top
    nx_, nz_ = -uz * (1 if xt > xb else -1), ux * (1 if xt > xb else -1)  # up-pointing normal of the ramp
    if nz_ < 0:
        nx_, nz_ = -nx_, -nz_
    def at(t, off):                                                       # t in [-L/2, L/2] along, off along normal
        return (mid[0] + ux * t + nx_ * off, yc, mid[2] + uz * t + nz_ * off)
    m.box("t_iron", at(0, -0.1), (L, w, 0.2), rot=(0, ry, 0))             # the treads' surface
    for k in range(int(L / 0.4)):
        m.box("g_black", at(-L / 2 + 0.2 + k * 0.4, 0.004), (0.03, w - 0.1, 0.01), rot=(0, ry, 0))
    m.box("t_trim", at(0, -0.6), (L, w + 0.2, 0.8), rot=(0, ry, 0))      # clad truss underneath
    for e in (-1, 1):
        yy = yc + e * (w / 2 + 0.05)
        cx_, cz_ = at(0, 0.18)[0], at(0, 0.18)[2]
        m.box("t_iron", (cx_, yy, cz_), (L, 0.1, 0.36), rot=(0, ry, 0))   # skirts
        g = at(0, 0.82)
        m.box("t_pane", (g[0], yy, g[2]), (L, 0.03, 0.9), rot=(0, ry, 0))
        h0, h1 = at(-L / 2, 1.3), at(L / 2, 1.3)
        m.beam("g_black", (h0[0], yy, h0[2]), (h1[0], yy, h1[2]), 0.08, 0.05)
    m.box("t_iron", (xb - sx * 0.4, yc, 0.01), (0.8, w, 0.02))            # comb plates
    # the landing on top of the shops' end, and its glass
    lx = sx * (SX + UX / 2)
    m.box("t_plaster", (lx, Y0 - 1.25, UZ - 0.15), (UX, 2.5, 0.3))
    m.box("t_trim", (lx, Y0 - 2.5, UZ - 0.3), (UX + 0.1, 0.12, 0.6))
    for gx, gy, gw, gd in ((lx, Y0 - 2.5, UX, 0.03), (sx * SX, Y0 - 1.25, 0.03, 2.5),
                           (xt, Y0 - 0.38, 0.03, 0.75)):
        m.box("t_pane", (gx, gy, UZ + 0.55), (gw, gd, 1.0))
        m.box("t_iron", (gx, gy, UZ + 1.08), (max(gw, 0.08), max(gd, 0.08), 0.06))
    for px in (sx * (SX + 0.3), sx * (SX + UX - 0.3)):
        m.cyl("t_iron", (px, Y0 - 2.2, 0.0), 0.12, UZ - 0.3, sides=10)


def mannequin(m, x, y, z, dress="t_red", skin="t_white", yaw=0.0, skirt=True):
    """B1036: a shop-window dress form: a round base and stand, hips, a nipped waist, chest and shoulders in the
    clothes' color, a neck and an egg head, and arms hanging at the sides."""
    c, s_ = math.cos(yaw), math.sin(yaw)
    m.cyl("t_iron", (x, y, z), 0.22, 0.03, sides=12)
    m.cyl("g_gold", (x, y, z + 0.03), 0.018, 0.75, sides=6)
    if skirt:
        m.cyl(dress, (x, y, z + 0.5), 0.3, 0.55, sides=12, r1=0.16)       # skirt flaring from the waist
    else:
        for e in (-0.09, 0.09):                                          # trouser legs
            m.cyl(dress, (x + c * e, y + s_ * e, z + 0.08), 0.075, 0.95, sides=8, r1=0.09)
    m.cyl(dress, (x, y, z + 1.0), 0.17, 0.12, sides=12, r1=0.14)          # hips to waist
    m.cyl(dress, (x, y, z + 1.12), 0.14, 0.2, sides=12, r1=0.18)          # waist to chest
    m.cyl(dress, (x, y, z + 1.32), 0.18, 0.12, sides=12, r1=0.2)
    m.box(dress, (x, y, z + 1.47), (0.44, 0.2, 0.08), rot=(0, 0, yaw))     # shoulders
    m.cyl(skin, (x, y, z + 1.5), 0.045, 0.1, sides=8)
    m.cyl(skin, (x, y, z + 1.6), 0.07, 0.1, sides=10, r1=0.09)
    m.cyl(skin, (x, y, z + 1.7), 0.09, 0.08, sides=10, r1=0.06)
    for e in (-1, 1):
        sxp, syp = x + c * e * 0.22, y + s_ * e * 0.22
        m.beam(dress, (sxp, syp, z + 1.46), (sxp + c * e * 0.04, syp + s_ * e * 0.04, z + 1.12), 0.07)
        m.beam(skin, (sxp + c * e * 0.04, syp + s_ * e * 0.04, z + 1.12), (sxp + c * e * 0.05, syp + s_ * e * 0.05, z + 0.86), 0.05)


def pews(m, x0, x1, y0, n, z, step=1.1, mat="t_wood_old", trim="t_wood"):
    """B1039: rows of wooden public pews from y0 going +y, facing +y: a seat with a front lip, a panelled back
    with a top rail, shaped end panels and a centre support (instead of block seats)."""
    L, cx = x1 - x0, (x0 + x1) / 2
    for r in range(n):
        y = y0 + r * step
        m.box(mat, (cx, y, z + 0.44), (L, 0.44, 0.05))                    # seat
        seats_along(x0 + 0.15, y + 0.05, x1 - 0.15, y + 0.05, z + 0.465, 0.0, 1.0, 0.44, 0.465)   # B1444: facing +y
        shade(m, cx, y, z, L, 0.45, layers=4)                             # B1038: shadow under the pew
        m.box(trim, (cx, y + 0.21, z + 0.42), (L, 0.04, 0.07))            # front lip
        m.box(mat, (cx, y - 0.22, z + 0.72), (L, 0.04, 0.52), rot=(math.radians(-8), 0, 0))   # back
        m.box(trim, (cx, y - 0.26, z + 0.99), (L + 0.04, 0.07, 0.05))     # top rail
        for k in range(max(1, int(L / 1.2))):
            u = x0 + (k + 0.5) * L / max(1, int(L / 1.2))
            m.box(trim, (u, y - 0.2, z + 0.72), (L / max(1, int(L / 1.2)) - 0.16, 0.012, 0.36), rot=(math.radians(-8), 0, 0))
        for e in (x0, x1):                                                 # shaped ends
            m.box(mat, (e, y - 0.02, z + 0.48), (0.06, 0.5, 0.96))
            m.box(trim, (e, y + 0.18, z + 0.86), (0.07, 0.12, 0.14))
        m.box(mat, (cx, y, z + 0.21), (0.06, 0.36, 0.42))                 # centre support
        m.box(mat, (cx, y - 0.12, z + 0.08), (L - 0.1, 0.05, 0.05))        # stretcher


def text_yaw(m, string, x, y, z, hgt, mat="t_white", yaw=0.0, depth=0.02):
    """text() turned about z by yaw (radians) round (x, y): yaw -90 deg faces -x, +90 deg faces +x."""
    text(m, string, x, y, z, hgt, mat, depth=depth, yaw=yaw)


def showcase(m, x, y, z, w=2.6, d=0.8, h=1.05, base=0.55, body="t_wood_old", panel="t_wood", lit=True):
    """A shop counter case: a panelled wood base with a brass kick strip, a glass case on top with brass corner
    posts and a wood rim, lit from inside. Goods go on top of the base (z + base)."""
    m.box(body, (x, y, z + base / 2), (w, d, base))
    m.box("g_gold", (x, y - d / 2 - 0.005, z + 0.05), (w, 0.012, 0.1))
    for k in range(max(1, int(w / 0.9))):
        n_ = max(1, int(w / 0.9))
        u = -w / 2 + (k + 0.5) * w / n_
        m.box(panel, (x + u, y - d / 2 - 0.012, z + base / 2 + 0.04), (w / n_ - 0.16, 0.02, base - 0.3))
    m.box("t_pane", (x, y, z + h - 0.01), (w - 0.04, d - 0.04, 0.02))        # glass top (solid glass boxes read black)
    for su in (-1, 1):
        m.box(body, (x, y + su * (d / 2 - 0.02), z + h + 0.02), (w + 0.04, 0.08, 0.04))
        m.box(body, (x + su * (w / 2 - 0.02), y, z + h + 0.02), (0.08, d + 0.04, 0.04))
    for su in (-1, 1):
        for sv in (-1, 1):
            m.box("g_gold", (x + su * (w / 2 - 0.02), y + sv * (d / 2 - 0.02), z + (base + h) / 2), (0.035, 0.035, h - base))
    if lit:
        m.box("lamp_bulb", (x, y, z + h - 0.015), (w - 0.2, d - 0.3, 0.01))


def dept_outside(m, w, d, h, GH, doors):
    """Hartwell's from the street (B1600): pale stone with tall windows between piers, lit shop windows of dressed
    mannequins and gifts under striped awnings, a brass-edged canopy over the main doors, and a glass bay with the name
    and a clock. It was a dark box whose street windows were flat black sheets."""
    bay = (w - 7.2) / 6
    F, fy = GH + 0.6, -d / 2
    # upper floors: stone, with a window in every bay and floor
    m.box("t_ashlar", (0, 0, (F + h) / 2), (w - 0.5, d - 0.5, h - F))
    fh = (h - F - 0.6) / 4
    def window(x, y, z, ww, hh, ax, sg):                                   # stone sill and head, glass, white bars, a bronze panel below
        def b(mat, u, v, zz, su, sv, sz):                                  # u along the wall, v out of it
            m.box(mat, (x + u, y + sg * v, zz) if ax == 'x' else (x + sg * v, y + u, zz), (su, sv, sz) if ax == 'x' else (sv, su, sz))
        b("t_glass", 0, 0.02, z, ww, 0.12, hh)
        for u in (-ww / 2, -ww / 6, ww / 6, ww / 2):
            b("t_white", u, 0.09, z, 0.12, 0.12, hh)
        for zz in (-hh / 2, hh * 0.2, hh / 2):
            b("t_white", 0, 0.09, z + zz, ww + 0.12, 0.1, 0.1)
        b("t_trim", 0, 0.16, z - hh / 2 - 0.12, ww + 0.5, 0.42, 0.16)
        b("t_blue", 0, 0.03, z - hh / 2 - 0.5, ww, 0.12, 0.56)
        for u in (-ww / 3, 0, ww / 3):                                     # a gilt diamond on each part of the panel
            m.box("g_gold", (x + u, y + sg * 0.1, z - hh / 2 - 0.5) if ax == 'x' else (x + sg * 0.1, y + u, z - hh / 2 - 0.5), (0.22, 0.05, 0.22),
                  rot=(0, math.pi / 4, 0) if ax == 'x' else (math.pi / 4, 0, 0))
    ys = [-d / 2 + 4 + k * (d - 8) / 4 for k in range(5)]
    for f in range(4):
        z = F + fh * f + fh * 0.56
        for k in range(7):
            x = -w / 2 + 3.6 + k * bay
            if k != 3:
                window(x, fy + 0.25, z, 4.4, fh * 0.6, 'x', -1)
            window(x, d / 2 - 0.25, z, 4.4, fh * 0.6, 'x', 1)
        for yy in ys:
            for s in (-1, 1):
                window(s * (w / 2 - 0.25), yy, z, 4.8, fh * 0.6, 'y', s)
    for s in (-1, 1):                                                     # fluted piers between the bays, with caps
        for k in range(8):
            x = -w / 2 + 3.6 + (k - 0.5) * bay
            x = max(-w / 2 + 0.55, min(w / 2 - 0.55, x))
            m.box("t_ashlar", (x, s * (d / 2 - 0.02), (F + h) / 2), (1.1, 0.6, h - F))
            for e in (-0.28, 0.0, 0.28):
                m.box("t_trim", (x + e, s * (d / 2 + 0.3), (F + h) / 2 - 0.4), (0.12, 0.08, h - F - 2.6))
            m.box("t_trim", (x, s * (d / 2 + 0.05), h - 0.75), (1.35, 0.75, 0.3))
        for k in range(6):
            yy = max(-d / 2 + 0.55, min(d / 2 - 0.55, ys[0] + (k - 0.5) * (d - 8) / 4))
            m.box("t_ashlar", (s * (w / 2 - 0.02), yy, (F + h) / 2), (0.6, 1.1, h - F))
            m.box("t_trim", (s * (w / 2 + 0.05), yy, h - 0.75), (0.75, 1.35, 0.3))
    for z, o, t in ((GH + 0.35, 0.9, 0.5), (h + 0.05, 0.9, 0.3), (h + 0.4, 1.7, 0.4), (h + 0.75, 2.2, 0.3)):   # string course and cornice
        m.box("t_trim", (0, 0, z), (w + o, d + o, t))
    m.box("t_ashlar", (0, 0, h + 1.2), (w + 0.6, d + 0.6, 0.6))
    m.box("c_roof", (0, 0, h + 1.35), (w - 0.6, d - 0.6, 0.4))
    # the back at street level: the delivery doors (B1610: a blank wall)
    yb = d / 2
    m.box("t_trim", (0, yb + 0.06, 0.3), (w + 0.2, 0.3, 0.6))
    for k in range(7):
        x = -w / 2 + 3.6 + k * bay
        m.box("t_ashlar", (max(-w / 2 + 0.55, x - bay / 2), yb + 0.1, GH / 2), (1.1, 0.36, GH))
        if k in (1, 2, 4):
            roller_door(m, x, yb + 0.2, 3.4, 3.4)
        elif k in (3, 5):
            service_door(m, x, yb + 0.2, mat="t_blue")
        else:
            tall_window(m, 'x', yb, 1, x, 1.3, 2.6, 2.4, bars=(3, 3))
    m.box("t_ashlar", (w / 2 - 0.55, yb + 0.1, GH / 2), (1.1, 0.36, GH))
    # the glass bay over the main doors
    m.box("t_glass", (0, fy - 0.35, (F + h + 2.4) / 2), (9.0, 1.1, h + 2.4 - F))
    for k in range(7):
        m.box("t_white", (-4.5 + 1.5 * k, fy - 0.92, (F + h + 2.4) / 2), (0.14, 0.12, h + 2.4 - F))
    for k in range(8):
        m.box("t_white", (0, fy - 0.92, F + 0.1 + k * (h + 2.2 - F) / 7), (9.1, 0.1, 0.12))
    for s in (-1, 1):
        m.box("t_ashlar", (s * 5.0, fy - 0.4, (F + h + 3.0) / 2), (1.0, 1.5, h + 3.0 - F))
        m.box("t_trim", (s * 5.0, fy - 0.4, h + 3.1), (1.4, 1.9, 0.3))
        m.box("t_trim", (s * 5.0, fy - 0.4, h + 3.4), (0.9, 1.3, 0.35))
    m.box("t_trim", (0, fy - 0.4, h + 2.6), (9.2, 1.5, 0.4))
    m.box("g_gold", (0, fy - 1.0, h - 1.5), (9.3, 0.08, 2.3))
    m.box("t_red", (0, fy - 1.05, h - 1.5), (9.0, 0.1, 2.0))
    text(m, "HARTWELL", 0, fy - 1.1, h - 1.5, 1.1, "t_white")
    clock(m, "LM_DeptStore", (0, fy - 1.05, h - 5.0), '-y', 1.4)
    # the street floor: a stone foot, shop windows with their displays, striped awnings
    looks = (("t_red", True), ("t_blue", False), ("t_green", True), ("t_plaster_rose", True), ("g_cream", False), ("t_blue", True))
    n = [0]
    def shopfront(cx, cy, W_, ax, sg):
        def b(mat, u, v, z, su, sv, sz, rot=None):
            m.box(mat, (cx + u, cy + sg * v, z) if ax == 'x' else (cx + sg * v, cy + u, z), (su, sv, sz) if ax == 'x' else (sv, su, sz), **({"rot": rot} if rot else {}))
        P = lambda u, v: (cx + u, cy + sg * v) if ax == 'x' else (cx + sg * v, cy + u)
        D = 1.15                                                          # a case standing out from the wall
        b("t_ashlar", 0, D / 2, 0.28, W_, D, 0.56)
        b("t_wood", 0, D / 2, 0.58, W_ - 0.1, D - 0.08, 0.05)
        b(("t_wall_butter", "t_wall_blue", "t_wall_rose")[n[0] % 3], 0, 0.05, 2.15, W_ - 0.1, 0.06, 3.1)
        b("t_trim", 0, D / 2, 3.78, W_ + 0.1, D + 0.1, 0.2)
        b("lamp_bulb", 0, D / 2, 3.67, W_ - 0.8, 0.14, 0.03)
        b("t_pane", 0, D, 2.13, W_ - 0.1, 0.03, 3.05)
        for s in (-1, 1):
            b("t_pane", s * (W_ / 2 - 0.02), D / 2, 2.13, 0.03, D - 0.05, 3.05)
        for u in (-W_ / 2 + 0.04, -W_ / 6, W_ / 6, W_ / 2 - 0.04):
            b("g_gold", u, D + 0.01, 2.13, 0.07, 0.07, 3.08)
        for z in (0.62, 3.64):
            b("g_gold", 0, D + 0.01, z, W_, 0.07, 0.08)
        for q in range(3):                                                # two dressed figures and a stand of gifts in each
            u = (q - 1) * W_ * 0.3
            px, py = P(u, 0.55)
            if (q + n[0]) % 3 == 2:
                m.cyl("t_white", (px, py, 0.6), 0.42, 0.45, sides=20)
                m.cyl("g_gold", (px, py, 1.03), 0.44, 0.04, sides=20)
                for t, (du, dz, sz, mt) in enumerate(((-0.17, 0, 0.3, "t_red"), (0.16, 0, 0.26, "t_blue"), (0.0, 0.3, 0.22, "t_green"))):
                    gx, gy = P(u + du, 0.55)
                    zz = 1.07 + (0.3 if dz else 0) + sz / 2
                    m.box(mt, (gx, gy, zz), (sz, sz, sz))
                    m.box("g_gold", (gx, gy, zz), (sz + 0.01, 0.05, sz + 0.01))
                    m.box("g_gold", (gx, gy, zz), (0.05, sz + 0.01, sz + 0.01))
                    m.box("g_gold", (gx, gy, zz + sz / 2 + 0.03), (0.14, 0.07, 0.05), rot=(0, 0, 0.6))
            else:
                dress, skirt = looks[(q + 2 * n[0]) % len(looks)]
                mannequin(m, px, py, 0.62, dress, yaw=0.0 if ax == 'x' else math.pi / 2, skirt=skirt)
        n[0] += 1
        q_ = int(round(W_ / 0.5)); st = (W_ + 0.3) / q_                     # the awning: sloping stripes and a hanging edge
        for q in range(q_):
            u = -(W_ + 0.3) / 2 + st * (q + 0.5)
            mt = ("t_red", "t_canvas")[q % 2]
            tilt = math.atan2(0.75, 1.9)
            b(mt, u, 1.0, 4.42, st, 2.05, 0.04, rot=(-sg * tilt, 0, 0) if ax == 'x' else (0, sg * tilt, 0))
            b(mt, u, 1.96, 3.93, st, 0.03, 0.3)
        for s in (-1, 1):
            a_, b_ = P(s * W_ / 2, 0.02), P(s * W_ / 2, 1.94)
            m.beam("t_iron", (*a_, 3.95), (*b_, 4.03), 0.04)
    for k in range(7):
        x = -w / 2 + 3.6 + k * bay
        if min(abs(x - q) for q in doors) > 1.0:
            shopfront(x, fy, 5.4, 'x', -1)
        elif k != 3:                                                      # a side door: a small flat hood on brackets
            m.box("t_trim", (x, fy - 0.8, 3.75), (3.6, 1.7, 0.18))
            m.box("g_gold", (x, fy - 1.66, 3.75), (3.6, 0.03, 0.1))
            for s in (-1, 1):
                m.beam("g_gold", (x + s * 1.5, fy - 1.5, 3.84), (x + s * 1.5, fy - 0.05, 4.8), 0.05)
                m.box("t_iron", (x + s * 2.1, fy - 0.14, 2.5), (0.16, 0.2, 0.12))
                m.cyl("lamp_bulb", (x + s * 2.1, fy - 0.24, 2.55), 0.11, 0.3, sides=12)
    for s in (-1, 1):
        for yy in ys:
            shopfront(s * w / 2, yy, 5.0, 'y', s)
    m.box("t_trim", (0, fy - 2.2, 4.75), (11.0, 4.2, 0.36))               # canopy over the main doors
    m.box("g_gold", (0, fy - 4.32, 4.75), (11.04, 0.05, 0.4))
    for s in (-1, 1):
        m.box("g_gold", (s * 5.52, fy - 2.2, 4.75), (0.05, 4.2, 0.4))
        m.cyl("g_gold", (s * 4.6, fy - 3.9, 0.08), 0.11, 4.5, sides=16)
        m.cyl("t_ashlar", (s * 4.6, fy - 3.9, 0.0), 0.3, 0.5, sides=16)
        m.beam("g_gold", (s * 4.6, fy - 3.6, 4.93), (s * 4.6, fy - 0.3, 6.6), 0.07)
    for i in range(6):
        for j in range(3):
            m.cyl("lamp_bulb", (-4.4 + 1.76 * i, fy - 0.9 - 1.3 * j, 4.53), 0.14, 0.05, sides=12)
    night_lamp(0.0, fy - 2.4, 0.0, 4.4, halo=False)
    for x in (-19.0, 19.0):
        night_lamp(x, fy - 1.6, 0.0, 3.6, halo=False)
    rooftop(m, w, d, h + 1.5, 3)
    for x in (-15.0, 0.0, 15.0):
        stripe_flag(m, x, fy + (1.2 if x else 1.8), 6.0, (("t_red", "t_white", "t_red"), ("t_blue", "g_gold", "t_blue"))[x == 0.0], z=h + 1.4)
    forecourt(m, w, fy - 2.2, benches=2, planters=6)


@landmark("LM_DeptStore", "Department Store")
def dept_store(m):
    quick_mesh(m)
    w, d, h = 50.0, 40.0, 24.0
    GH = 5.0                                                              # the walk-in ground floor (B760)
    bay = (w - 7.2) / 6
    doors = [(0.0, 4.0, 3.4), (-2 * bay, 2.4, 3.0), (2 * bay, 2.4, 3.0)]
    x0, x1, y0, y1 = hall(m, "LM_DeptStore", w, d, 0.0, GH, doors, outer="t_ashlar", inner="t_wall_butter",
                          floor="t_plaster", ceil="t_hall_ceiling", T=0.45, lamps=[(-12, -6, 3.6), (12, -6, 3.6), (0, 6, 3.6), (0, -14, 3.6), (-19, 2, 3.6), (19, 2, 3.6)])
    tile_floor(m, x0, x1, y0, y1, 0.02, step=1.2)
    room_shade(m, x0, x1, y0, y1, 0.0)                                    # B1038: dimmer edges and corners
    dept_outside(m, w, d, h, GH, [x for x, _, _ in doors])
    # ---- inside: the sales floor, fitting rooms, a stockroom and a tea room at the back
    BY = 11.0                                                             # the back rooms' wall
    wall_x(m, "t_wall_butter", BY, x0, x1, 0.0, GH, 0.2, [(-18.0, 1.6, 2.4), (-2.0, 2.0, 2.6), (12.0, 2.4, 2.6)])
    wall_y(m, "t_wall_butter", -8.0, BY, y1, 0.0, GH, 0.2, [])
    wall_y(m, "t_wall_butter", 6.0, BY, y1, 0.0, GH, 0.2, [])
    # a grid of lit ceiling panels over the sales floor and a dark wood skirting with a dado rail round it
    for i in range(int((x1 - x0 - 2.0) / 4.0)):
        for j in range(int((BY - y0 - 1.5) / 4.0)):
            m.box("lamp_bulb", (x0 + 3.0 + i * 4.0, y0 + 2.5 + j * 4.0, GH - 0.02), (1.4, 1.4, 0.02))
            glow_rect(m, x0 + 3.0 + i * 4.0, y0 + 2.5 + j * 4.0, 0.08, 3.0, 3.0, layers=4)   # B1038: a soft pool under each panel
            glow_rect(m, x0 + 3.0 + i * 4.0, y0 + 2.5 + j * 4.0, GH - 0.03, 2.6, 2.6, layers=4, sgn=-1)   # and on the ceiling
    for xx, ww in ((x0 + 0.1 + (x1 - x0) / 2 - 0.1, x1 - x0 - 0.2),):
        m.box("t_wood_old", (0, BY - 0.13, 0.15), (ww, 0.06, 0.3))
    for gx in (-16.5, -5.5, 5.5, 16.5):                                   # square columns on a grid
        for gy in (-10.0, 1.0):
            m.box("t_plaster", (gx, gy, GH / 2), (0.7, 0.7, GH))
            m.box("t_trim", (gx, gy, GH - 0.2), (0.9, 0.9, 0.3))
    # perfume and jewelry counters by the main door (glass-topped cases)
    for k, (cx, cy) in enumerate(((-6.0, -12.5), (6.0, -12.5), (-6.0, -6.5), (6.0, -6.5))):
        showcase(m, cx, cy, 0.0, w=3.6, d=0.8)                            # B1031: framed glass cases, not boxes
        shade(m, cx, cy, 0.0, 3.6, 0.8)
        for q in range(6):                                                # bottles, boxes and jewelry trays inside
            gx_ = cx - 1.4 + q * 0.56
            mt = ("g_gold", "t_plaster_rose", "t_white", "t_blue")[(q + k) % 4]
            if q % 3 == 0:
                m.box("g_black", (gx_, cy, 0.58), (0.4, 0.3, 0.05))
                for e in (-0.1, 0.1):
                    m.cyl("g_gold", (gx_ + e, cy, 0.605), 0.04, 0.02, sides=8)
            elif q % 3 == 1:
                m.cyl(mt, (gx_, cy, 0.55), 0.06, 0.16, sides=8)
                m.cyl("g_gold", (gx_, cy, 0.71), 0.025, 0.05, sides=6)
            else:
                m.box(mt, (gx_, cy, 0.62), (0.18, 0.12, 0.14))
                m.box("g_gold", (gx_, cy, 0.62), (0.185, 0.02, 0.145))
        m.cyl("g_gold", (cx + 1.2, cy + 0.15, 1.09), 0.12, 0.02, sides=12)  # a gilt vanity mirror on the case
        m.cyl("g_gold", (cx + 1.2, cy + 0.15, 1.11), 0.015, 0.3, sides=6)
        m.box("g_gold", (cx + 1.2, cy + 0.15, 1.62), (0.5, 0.04, 0.62))
        m.box("t_glass", (cx + 1.2, cy + 0.12, 1.62), (0.42, 0.02, 0.54))
    runner(m, 0, -9.5, 0.0, 3.0, 9.0, field="g_leather")
    # ladies' and men's clothing on the left and right: rails, tables, mannequins and wall shelves
    for side in (-1, 1):
        for i in range(3):
            for j in range(3):
                x, y = side * (11.0 + i * 3.6), -14.0 + j * 4.5
                if (i + j) % 2:
                    rack(m, x, y, 0.0, 2.0, seed=31 + i * 7 + j + side)
                else:
                    display(m, x, y, 0.0, 1.8, 1.0, seed=41 + i * 5 + j + side)
        for k in range(4):                                                # wall shelves of folded goods
            shelves(m, side * (x1 - 0.25), -16.0 + k * 3.4, 0.0, w=3.0, h=2.4, axis='y', seed=50 + k + side * 9, plain=True)
        for k in range(3):                                                # mannequins in the aisle
            mx, my = side * 9.0, -16.0 + k * 3.0
            mannequin(m, mx, my, 0.0, ("t_red", "t_blue", "t_green")[k], yaw=math.pi / 2, skirt=side < 0)
    # shoes and hats along the back of the sales floor
    for k in range(8):
        sxk = (-22.0, -15.6, -13.0, -10.4)[k] if k < 4 else 1.5 + (k - 4) * 2.6   # B1452: clear of the fitting-room door
        shelves(m, sxk, BY - 0.35, 0.0, w=2.4, h=1.8, axis='x', seed=70 + k)
    desk(m, 0.0, 6.0, 0.0, w=3.0, d=0.8, h=1.0, top="t_wood")              # a till in the middle
    m.box("g_gold", (0.6, 6.0, 1.15), (0.5, 0.4, 0.3))
    for k in range(3):
        picture(m, -6 + k * 6, BY - 0.15, 3.6, 2.4, 1.0, axis='x', mat="t_sign", sgn=-1)
    # fitting rooms (left back): cubicles with curtains and a mirror
    for k in range(5):
        cx = x0 + 1.6 + k * 2.8
        wall_y(m, "t_wood", cx + 1.4, BY + 0.1, y1 - 2.5, 0.0, 2.4, 0.06)
        m.box("g_black", (cx, y1 - 0.08, 1.4), (1.0, 0.03, 1.8))
        slab_bench(m, cx - 0.9, y1 - 0.6, 0.0, 1.0, axis="y", fx=1)
    for k in range(5):
        cx = x0 + 1.6 + k * 2.8
        m.box("t_iron", (cx, BY + 2.2, 2.45), (2.7, 0.03, 0.03))
        m.box(("t_red", "t_plaster_rose")[k % 2], (cx - 0.6, BY + 2.2, 1.3), (1.2, 0.04, 2.2))
    # stockroom (middle back): steel shelving with boxes
    for k in range(4):
        shelves(m, -6.0 + k * 3.4 if k < 2 else -6.0 + k * 3.4, y1 - 0.3, 0.0, w=3.0, h=3.0, axis='x', seed=90 + k, mat="t_iron", n=5)
    for k in range(8):
        m.box("g_tan", (-6.5 + (k % 4) * 3.0, 15.0 + (k // 4) * 1.2, 0.3 * (1 + k % 2)), (0.8, 0.6, 0.6 * (1 + k % 2)))
    # tea room (right back): tables, a counter and a cake case
    for k in range(6):
        cafe_set(m, 9.5 + (k % 3) * 4.5, 14.0 + (k // 3) * 3.2, 0.0)
    m.box("t_wood", (x1 - 0.6, 15.0, 0.55), (1.0, 5.0, 1.1))
    m.box("t_glass", (x1 - 0.6, 15.0, 1.4), (0.9, 2.0, 0.6))
    for k in range(5):
        m.cyl(("g_cream", "t_plaster_rose", "g_tan")[k % 3], (x1 - 0.6, 14.2 + k * 0.4, 1.12), 0.14, 0.12, sides=10)
    for gx, gy in ((-12, -6), (12, -6), (0, 6)):
        pendant(m, gx, gy, GH, drop=0.6, shade="g_gold")
        glow(m, gx, gy, 0.08, 3.0)                                          # B1038: warm pools below the pendants
        glow(m, gx, gy, GH, 1.6, sgn=-1)
    # realism pass: hanging department signs, a perfume and jewelry counter by the doors, handbags, a rug and
    # lit glass cases, a store directory and a brass rail by the tea room
    for sx_, sy_, word in ((-9.0, -12.0, "WOMEN"), (9.0, -12.0, "MEN"), (-9.0, BY - 1.5, "SHOES"), (9.0, BY - 1.5, "HATS"),
                           (14.0, 11.5, "TEA ROOM"), (-14.0, 11.5, "FITTING")):
        m.box("t_wood", (sx_, sy_, GH - 0.9), (2.6, 0.06, 0.5))
        for e in (-1.1, 1.1):
            m.beam("g_gold", (sx_ + e, sy_, GH - 0.65), (sx_ + e, sy_, GH), 0.012)
        text(m, word, sx_, sy_ - 0.04, GH - 0.9, 0.24, "g_gold", depth=0.01)
    for s in (-1, 1):                                                     # perfume and jewelry counters
        cx = s * 4.0
        showcase(m, cx, -15.0, 0.0, w=2.6, d=0.8, body="t_wood", panel="t_wood_old")
        for q in range(8):
            mt = ("g_gold", "t_plaster_rose", "t_blue", "t_glass")[q % 4] if s < 0 else ("g_gold", "t_white")[q % 2]
            if s < 0:
                m.cyl(mt, (cx - 1.0 + q * 0.28, -15.0, 0.55), 0.05, 0.14, sides=8)
                m.cyl("g_gold", (cx - 1.0 + q * 0.28, -15.0, 0.69), 0.02, 0.04, sides=6)
            else:
                m.cyl("g_black", (cx - 1.0 + q * 0.28, -15.0, 0.55), 0.09, 0.03, sides=10)
                m.cyl(mt, (cx - 1.0 + q * 0.28, -15.0, 0.58), 0.06, 0.03, sides=10)
    for k in range(6):                                                    # handbags on a stand
        m.box(("g_leather", "t_red", "g_black")[k % 3], (-2.0 + (k % 3) * 0.55, -9.5 + (k // 3) * 0.6, 1.0), (0.4, 0.15, 0.3))
    m.box("t_wood", (-1.45, -9.2, 0.42), (1.8, 1.4, 0.84))
    runner(m, 0.0, -2.0, 0.0, 6.0, 4.0, axis="x", field="g_leather")
    # B1031: panelled dados, beams on the column lines and a cornice round the sales floor ceiling
    for sx, xw in ((-1, x0 + 0.04), (1, x1 - 0.04)):
        wainscot(m, 'y', xw, y0, BY, 0.0, h=1.1, sgn=-sx)
    wainscot(m, 'x', y0 + 0.04, x0, x1, 0.0, h=1.1, sgn=1, gaps=[(x, dw + 0.4) for x, dw, dh in doors])
    # B1038: the back wall of the sales floor finished like the side walls (Unity stills: bare above the shelves):
    # a panelled dado with the doorways cut out, a cornice, and a moulded frame round each print
    wainscot(m, 'x', BY - 0.12, x0, x1, 0.0, h=1.1, sgn=-1, gaps=[(-18.0, 2.0), (-2.0, 2.4), (12.0, 2.8)])
    m.box("t_trim", (0, BY - 0.3, GH - 0.15), (x1 - x0, 0.4, 0.3))
    for k in range(3):
        px = -6 + k * 6
        for dz in (-0.75, 0.75):
            m.box("t_trim", (px, BY - 0.13, 3.6 + dz), (3.0, 0.05, 0.08))
        for dx in (-1.5, 1.5):
            m.box("t_trim", (px + dx, BY - 0.13, 3.6), (0.08, 0.05, 1.58))
    for gy in (-10.0, 1.0):
        m.box("t_trim", (0, gy, GH - 0.22), (x1 - x0, 0.5, 0.44))
    for sx, xw in ((-1, x0), (1, x1)):
        m.box("t_trim", (xw - sx * 0.2, (y0 + BY) / 2, GH - 0.15), (0.4, BY - y0, 0.3))
    m.box("t_trim", (0, y0 + 0.2, GH - 0.15), (x1 - x0, 0.4, 0.3))
    m.box("t_iron", (-3.0, -18.8, 1.0), (1.2, 0.12, 2.0))                    # store directory
    m.box("t_white", (-3.0, -18.87, 1.2), (1.0, 0.02, 1.4))
    for q in range(4):
        text(m, ("WOMEN", "MEN", "SHOES", "TEA")[q], -3.0, -18.89, 1.7 - q * 0.3, 0.1, "g_black", depth=0.005)
    m.box("g_gold", (11.0, 12.2, 1.0), (8.0, 0.05, 0.05))
    for q in range(5):
        m.cyl("g_gold", (7.0 + q * 2.0, 12.2, 0.0), 0.03, 1.0, sides=6)
    return w, d + 4, h + 10

def seal(m, x, y, z, yaw, up=0.5):
    """A harbor seal resting on a rock with its head raised (B1557): up 0 to 1 is how high it looks."""
    c, s = math.cos(yaw), math.sin(yaw)
    P = lambda u, v, w: (x + u * c - v * s, y + u * s + v * c, z + w)
    sweep(m, "t_iron", [(P(-0.95, 0, 0.1), 0, 0), (P(-0.8, 0, 0.12), 0.09, 0.06), (P(-0.45, 0, 0.17), 0.2, 0.16), (P(0.05, 0, 0.22), 0.27, 0.22), (P(0.4, 0, 0.3 + 0.08 * up), 0.22, 0.2),
                        (P(0.62, 0, 0.42 + 0.2 * up), 0.15, 0.14), (P(0.78, 0, 0.5 + 0.25 * up), 0.13, 0.115), (P(0.9, 0, 0.49 + 0.25 * up), 0.07, 0.06), (P(0.96, 0, 0.48 + 0.25 * up), 0, 0)], 16)
    for t in (-1, 1):
        sweep(m, "t_iron", [(P(0.3, t * 0.16, 0.16), 0, 0), (P(0.34, t * 0.28, 0.08), 0.09, 0.03), (P(0.3, t * 0.42, 0.04), 0.07, 0.02), (P(0.24, t * 0.52, 0.03), 0, 0)], 8)
        sweep(m, "t_iron", [(P(-0.85, t * 0.03, 0.1), 0, 0), (P(-1.0, t * 0.09, 0.09), 0.06, 0.02), (P(-1.15, t * 0.17, 0.08), 0.06, 0.015), (P(-1.24, t * 0.2, 0.08), 0, 0)], 8)
        ball(m, "g_black", *P(0.85, t * 0.075, 0.55 + 0.25 * up), 0.018, sides=8)
    ball(m, "g_black", *P(0.955, 0, 0.5 + 0.25 * up), 0.025, sides=8)


@landmark("LM_Aquarium", "City Aquarium")
def aquarium(m):
    quick_mesh(m)
    w, d = 52.0, 42.0
    WH = 7.5                                                              # the walk-in halls' ceiling (B760)
    m.box("t_ashlar", (0, 0, 0.4), (w, d, 0.8))
    lobby_steps(m, 0, -d / 2, 14.0, 0.8, mat="t_ashlar")                                  # up the 0.8 m plinth to the doors (B1073)
    doors = [(-4.0, 2.6, 3.2), (0.0, 2.6, 3.2), (4.0, 2.6, 3.2)]
    x0, x1, y0, y1 = hall(m, "LM_Aquarium", w - 6, d - 4, 0.8, WH - 0.8, doors, outer="c_fac_glass", inner="t_wall_blue",
                          floor="m_mosaic", ceil="g_black", T=0.4, top=0.3, door_frame="t_white",
                          lamps=[(0, -13, 4.5), (-15, 9, 3.6), (15, 9, 3.6), (0, 12, 3.0)])
    for k in range(13):                                                   # a long curved shell roof like a wave
        y0_, y1_ = -d / 2 + 2 + (d - 4) * k / 13, -d / 2 + 2 + (d - 4) * (k + 1) / 13
        h0 = 9 + 6 * math.sin(math.pi * k / 13)
        h1 = 9 + 6 * math.sin(math.pi * (k + 1) / 13)
        H = (h0 + h1) / 2
        def zz(f):
            return max(WH + 0.4, 0.8 + H * f)
        pts = [(-w / 2 + 3, WH + 0.1), (w / 2 - 3, WH + 0.1), (w / 2 - 3, zz(0.55))]
        pts += [(w / 2 - 3 - (w - 6) * q / 10, zz(0.55 + 0.45 * math.sin(math.pi * q / 10))) for q in range(1, 10)]
        pts += [(-w / 2 + 3, zz(0.55))]
        m.prism("c_fac_glass" if k % 3 else "t_white", pts, 'y', y0_, y1_)
    # concrete front frame with the three doorways, the glass over them and fins above
    wall_x(m, "t_plaster", -d / 2 + 1.4, -(w - 4) / 2, (w - 4) / 2, 0.8, 12.2, 1.0, [(x, dw + 0.2, dh) for x, dw, dh in doors])
    # B1557: three waves roll across the top of the front, deep blue behind, foam in front (it was dark concrete and fins)
    fy, X0, n = -d / 2 + 0.9, -(w - 4) / 2, 64
    for mat, y0_, y1_, base, amp, waves, ph in (("t_blue", fy + 0.12, fy + 0.9, 14.3, 1.3, 2.5, 0.0), ("m_mosaic", fy - 0.1, fy + 0.12, 13.4, 0.85, 3.5, 1.3), ("t_white", fy - 0.32, fy - 0.1, 11.2, 0.6, 5.0, 2.4)):
        top = lambda q: base + amp * math.sin(2 * math.pi * waves * q / n + ph) + 0.35 * amp * math.sin(4 * math.pi * waves * q / n + ph)
        for q in range(n):
            e_ = {"t_blue": 0.04, "m_mosaic": -0.03, "t_white": -0.08}[mat]                  # ends a hair apart, so none flicker
            xa, xb = X0 + e_ + (w - 4 - 2 * e_) * q / n, X0 + e_ + (w - 4 - 2 * e_) * (q + 1) / n
            m.prism(mat, [(xa, 9.4), (xb, 9.4), (xb, top(q + 1)), (xa, top(q))], 'y', y0_, y1_)
    for s_ in (-1, 1):                                                     # ends of the front, tiled, with portholes
        m.box("m_mosaic", (s_ * (w / 2 - 4.5), fy - 0.16, 1.5), (4.9, 0.14, 1.4))
        for z_ in (3.9, 7.0):
            m.cyl("t_steel", (s_ * (w / 2 - 4.5), fy + 0.02, z_), 1.2, 0.2, sides=32, rot=RX(90))
            m.cyl("t_glass", (s_ * (w / 2 - 4.5), fy - 0.12, z_), 1.0, 0.1, sides=32, rot=RX(90))
            for q in range(12):
                a = math.pi * q / 6
                m.cyl("t_iron", (s_ * (w / 2 - 4.5) + 1.1 * math.cos(a), fy - 0.17, z_ + 1.1 * math.sin(a)), 0.05, 0.05, sides=8, rot=RX(90))
    forecourt(m, w, -d / 2 - 0.5, benches=0, planters=2)                 # the pool and the whale fill the middle
    for x in (-7.5, 7.5):
        benches(m, x, -d / 2 - 7.6, 0.08, 1)
    wall_x(m, "t_glass", -d / 2 + 0.85, -(w - 14) / 2, (w - 14) / 2, 1.0, 7.0, 0.1, [(x, dw + 0.4, dh + 0.2) for x, dw, dh in doors])
    for k in range(9):
        x = -w / 2 + 7 + k * (w - 14) / 8
        if abs(x) < 6.0:
            continue
        m.box("t_white", (x, -d / 2 + 0.8, 4.0), (0.25, 0.2, 6.0))
    m.box("t_white", (0, -d / 2 - 2.5, 5.0), (16.0, 6.0, 0.35))           # entrance canopy
    for x in (-7, 7):
        m.cyl("t_white", (x, -d / 2 - 5.0, 0.8), 0.18, 4.2, sides=10)
    m.box("t_blue", (0, -d / 2 + 0.45, 8.4), (17.0, 0.5, 1.9))            # blue name band
    for z_ in (7.42, 9.38):
        m.box("t_steel", (0, -d / 2 + 0.43, z_), (17.2, 0.6, 0.1))
    text(m, "AQUARIUM", 0, -d / 2 + 0.2, 8.4, 1.25, "t_white", depth=0.08)
    # outdoor seal pool and a whale tail sculpture by the door
    # (an oval between the steps and the sidewalk: round, it reached 5 m into the street, B1586)
    px, py, sq = -15.0, -d / 2 - 3.8, 0.55
    n0 = len(m.bm.verts)
    annulus(m, "t_ashlar", px, py, 5.55, 6.0, 0.0, 1.05, n=48)
    m.cyl("t_wall_blue", (px, py, 0), 5.56, 0.3, sides=48)
    m.cyl("t_water", (px, py, 0.3), 5.57, 0.6, sides=48)
    for v in list(m.bm.verts)[n0:]:
        v.co.y = py + (v.co.y - py) * sq
    for x_, y_, r_, h_ in ((0.6, 0.8, 1.9, 1.35), (-1.6, 0.2, 1.4, 1.2), (2.6, -0.4, 1.2, 1.15), (-0.4, 2.4, 1.2, 1.9), (-3.0, -1.6, 0.8, 1.1), (3.2, 2.2, 0.7, 1.2)):
        boulder(m, px + x_, py + y_ * sq, 0.25, r_ * 0.8, h=h_)
    for x_, y_, z_, yaw, up in ((0.7, 0.5, 1.6, 0.4, 1.0), (-1.7, 0.0, 1.45, 2.6, 0.3), (2.7, -0.5, 1.4, -0.7, 0.6)):
        seal(m, px + x_, py + y_ * sq, z_, yaw * 0.5, up)
    # a whale's tail in bronze, diving into a round of blue tiles
    px, py = 15.0, -d / 2 - 3.8
    annulus(m, "t_ashlar", px, py, 2.6, 2.95, 0.0, 0.5, n=40)
    m.cyl("m_mosaic", (px, py, 0), 2.62, 0.32, sides=40)
    sweep(m, "g_leather", [((px, py - 0.5, 0.0), 0, 0), ((px, py - 0.5, 0.2), 0.85, 0.75), ((px, py - 0.35, 1.3), 0.6, 0.55), ((px, py - 0.05, 2.5), 0.36, 0.34), ((px, py + 0.2, 3.4), 0.24, 0.26), ((px, py + 0.32, 4.0), 0, 0)], 18)
    for sgn in (-1, 1):
        sl = m.slot("g_leather")                                          # each fluke: a swept-back blade, thick at the root
        prof = [(0.0, 3.35, 4.05, 0.16), (0.5, 3.55, 4.45, 0.14), (1.1, 3.9, 4.85, 0.11), (1.8, 4.35, 5.05, 0.07), (2.4, 4.72, 5.02, 0.04), (2.75, 4.86, 4.9, 0.01)]
        secs = []
        for u, z0_, z1_, th in prof:
            yy = py + 0.24 + 0.1 * u
            secs.append([m.bm.verts.new((px + sgn * u, yy + th * o, z0_ + (z1_ - z0_) * t)) for t, o in ((0, 0), (0.3, -1), (0.7, -0.7), (1, 0), (0.7, 0.7), (0.3, 1))])
        for a_, b_ in zip(secs, secs[1:]):
            for q in range(6):
                v4 = (a_[q], a_[(q + 1) % 6], b_[(q + 1) % 6], b_[q])
                f = m.bm.faces.new(v4 if sgn < 0 else v4[::-1])
                f.material_index = sl
                f.smooth = True
                f.normal_update()
    for sgn in (-1, 1):
        shade_tree(sgn * 27.8, -26.5, "TreeA", 0.42, 60 * sgn)
        shade_tree(sgn * 27.8, 0.0, "TreeC", 0.36, 130 * sgn)
        shade_tree(sgn * 27.8, 16.0, "TreeA", 0.36, 200 * sgn)
        night_lamp(sgn * (w / 2 - 1.0), -d / 2 - 8.1, 0.08, 4.6)
    # ---- inside: entrance hall, two tank galleries, the ocean tunnel and a touch pool
    Z = 0.8
    wall_x(m, "t_wall_blue", -4.0, x0, x1, Z, WH, 0.3, [(-14.0, 3.0, 3.4), (0.0, 4.0, 3.4), (14.0, 3.0, 3.4)])
    wall_y(m, "t_wall_blue", -8.0, -4.0, y1, Z, WH, 0.3, [(9.0, 3.0, 3.4)])
    wall_y(m, "t_wall_blue", 8.0, -4.0, y1, Z, WH, 0.3, [(9.0, 3.0, 3.4)])
    desk(m, -10.0, -8.0, Z, w=5.0, d=0.9, h=1.1, mat="t_white", top="t_wood", screens=3)    # tickets
    m.box("t_blue", (-10.0, -4.2, Z + 3.0), (5.0, 0.06, 0.9))
    text(m, "TICKETS", -10.0, -4.24, Z + 3.0, 0.45, "t_white", depth=0.03)
    tank(m, x0 + 0.7, -12.0, Z, w=9.0, d=1.2, h=3.2, axis='y', seed=3)      # a big tank on the hall's left wall
    # the hall's back wall: a lit name band over each doorway and a wave mural above them
    for sx_, word in ((-14.0, "REEF GALLERY"), (0.0, "OCEAN TUNNEL"), (14.0, "TOUCH POOL")):
        m.box("lamp_glass", (sx_, -4.19, Z + 4.2), (5.2, 0.05, 0.8))
        text(m, word, sx_, -4.24, Z + 4.2, 0.4, "t_blue", depth=0.02)
    for q in range(22):
        wx = x0 + 1.5 + q * (x1 - x0 - 3.0) / 21
        hgt = 0.7 + 0.5 * math.sin(q * 0.9)
        m.box(("t_blue", "m_mosaic")[q % 2], (wx, -4.18, Z + 5.3 + hgt / 2), ((x1 - x0 - 3.0) / 21 + 0.02, 0.04, hgt))
    for x in (6.0, 10.0, 14.0):                                           # shop shelf and benches in the hall
        m.box("t_wood", (x, -15.5, Z + 0.45), (2.4, 0.5, 0.08))
        seats_along(x - 0.9, -15.5, x + 0.9, -15.5, Z + 0.49, 0.0, 1.0, 0.5, 0.49, back=False)   # B1444
    shelves(m, x1 - 0.3, -12.0, Z, w=6.0, h=2.2, axis='y', seed=141)
    for k in range(3):
        m.box("m_shell", (x1 - 0.3, -14.0 + k * 2.0, Z + 2.5), (0.3, 0.6, 0.4))
    # left gallery: tanks down both walls; right gallery: tanks and a touch pool
    for k in range(3):
        tank(m, x0 + 0.7, -0.5 + k * 6.5, Z, w=5.0, d=1.2, h=2.6, axis='y', seed=10 + k)
        tank(m, x1 - 0.7, -0.5 + k * 6.5, Z, w=5.0, d=1.2, h=2.6, axis='y', seed=20 + k)
    m.cyl("c_concrete", (16.0, 9.0, Z), 2.6, 0.9, sides=24)
    m.cyl("t_water", (16.0, 9.0, Z + 0.82), 2.4, 0.1, sides=24)
    for k in range(9):
        a = k * 0.7
        m.box(("m_coral", "t_beachrock", "m_shell")[k % 3], (16.0 + math.cos(a) * 1.5, 9.0 + math.sin(a) * 1.3, Z + 0.88),
              (0.35, 0.3, 0.15), rot=(0, 0, a))
    for x in (-16.0, 16.0):                                               # benches in the galleries
        m.box("t_wood", (x, 2.0, Z + 0.45), (0.5, 2.4, 0.08))
        seats_along(x, 1.1, x, 2.9, Z + 0.49, -x, 0.0, 0.5, 0.49, back=False)                 # B1444
    # the ocean tunnel in the middle: a long glass walk with water on both sides and overhead
    TY0, TY1 = -2.0, y1
    for sx in (-1, 1):
        # the deep water behind, stopping short of the side galleries' doors at y 9 (B1452: it filled them), with a
        # glass end
        m.box("t_water", (sx * 6.7, 3.8, Z + 1.8), (2.2, 7.6, 3.6))
        m.box("t_pane", (sx * 6.7, 7.63, Z + 1.8), (2.2, 0.06, 3.6))
        m.box("t_pane", (sx * 3.75, (TY0 + TY1) / 2 + 1.0, Z + 1.6), (0.06, TY1 - TY0 - 2.0, 3.2))
    m.box("t_water", (0, (TY0 + TY1) / 2 + 1.0, Z + 4.85), (7.5, TY1 - TY0 - 2.0, 1.4))
    m.box("t_pane", (0, (TY0 + TY1) / 2 + 1.0, Z + 3.63), (7.5, TY1 - TY0 - 2.0, 0.06))
    import random as _r
    rr = _r.Random(5)
    # B1427: fish swim on both sides of the tunnel, two sharks and a ray glide overhead (World.TankSwimmers)
    for sx in (-1, 1):
        swim((min(sx * 3.95, sx * 5.4), TY0 + 2.6, Z + 0.7), (max(sx * 3.95, sx * 5.4), TY1 - 1.6, Z + 3.2), 13, size=0.8)
        swim((min(sx * 4.05, sx * 5.4), TY0 + 2.6, Z + 0.9), (max(sx * 4.05, sx * 5.4), TY1 - 1.6, Z + 3.0), 9, size=1.3)
    swim((-3.0, TY0 + 3.5, Z + 3.98), (3.0, TY1 - 3.5, Z + 4.02), 2, SWIM_SHARK, 2.6)
    swim((-2.8, TY0 + 3.0, Z + 3.88), (2.8, TY1 - 3.0, Z + 3.9), 1, SWIM_RAY, 1.0)
    # second pass (B760 realism): blue edge lights down the mosaic walkway (a dark walkway over it read as a void in
    # Unity runs 51630398014 and 51637484823), and the acrylic panel joints
    # as slim frames every 2.4 m, so the tunnel reads as glass panels and not a cobbled street
    ty_mid, ty_len = (TY0 + TY1) / 2 + 1.0, TY1 - TY0 - 2.0
    for sx in (-1, 1):
        m.box("lamp_glass", (sx * 3.3, ty_mid, Z + 0.042), (0.06, ty_len, 0.01))
        m.box("t_iron", (sx * 3.55, ty_mid, Z + 0.12), (0.3, ty_len, 0.24))             # the sill the glass stands on
    nj = int(ty_len / 2.4)
    for k in range(nj + 1):
        jy = ty_mid - ty_len / 2 + k * ty_len / nj
        for sx in (-1, 1):
            m.box("t_iron", (sx * 3.71, jy, Z + 1.75), (0.08, 0.1, 3.3))
        m.box("t_iron", (0, jy, Z + 3.6), (7.5, 0.1, 0.08))
    # B1280: the tunnel ends at a window into the deep tank (it ended at a bare gray wall): water, a rock reef, kelp
    # and a school of fish behind glass in an iron frame
    m.box("t_water", (0, TY1 - 0.35, Z + 1.8), (7.4, 0.5, 3.6))
    m.box("t_pane", (0, TY1 - 1.25, Z + 1.75), (7.4, 0.06, 3.3))
    m.box("t_iron", (0, TY1 - 1.25, Z + 0.12), (7.5, 0.3, 0.24))
    for px in (-2.5, -0.4, 1.8, 3.0):
        boulder(m, px, TY1 - 0.75, Z + 0.1, rr.uniform(0.3, 0.4))
    for q in range(7):
        kx = -3.2 + q * 1.05
        kelp(m, (kx, TY1 - 0.7, Z + 0.1), (kx + rr.uniform(-0.3, 0.3), TY1 - 0.7, Z + rr.uniform(2.0, 3.3)), 0.1, 0.03, seed=q)
    swim((-3.1, TY1 - 1.12, Z + 0.9), (3.1, TY1 - 0.95, Z + 3.0), 12, size=0.9)          # B1427: a school at the window
    for x, y in ((0, -13), (-15, 9), (15, 9)):
        pendant(m, x, y, WH, drop=1.6, shade="t_white")
    # realism pass: a sand bed, kelp, rocks and coral behind the tunnel glass, bigger fish with tails, a jellyfish
    # column in the hall, info panels by the tanks and a whale skeleton hung over the entrance hall
    for sx in (-1, 1):
        m.box("t_beachrock", (sx * 4.7, (TY0 + TY1) / 2 + 1.0, Z + 0.05), (1.8, TY1 - TY0 - 2.1, 0.1))
        for k in range(10):
            ky = TY0 + 2.0 + k * (TY1 - TY0 - 3.0) / 9
            kx = sx * rr.uniform(4.3, 5.4)
            for q in range(3):
                kelp(m, (kx, ky + q * 0.15, Z + 0.1), (kx + rr.uniform(-0.3, 0.3), ky + q * 0.15 + rr.uniform(-0.3, 0.3), Z + rr.uniform(1.8, 3.2)), 0.1, 0.03, seed=k * 3 + q)
            kind = rr.choice(("rock", "coral", "shell"))                    # B1280: rounded rocks and branching
            px, py = sx * rr.uniform(4.2, 5.3), ky + 0.6                       # coral, not white cubes
            if kind == "rock":
                boulder(m, px, py, Z + 0.1, rr.uniform(0.3, 0.45))
            elif kind == "coral":
                coral(m, px, py, Z + 0.1, rr.uniform(1.2, 1.8), rr.choice(("m_coral", "g_orange", "t_plaster_rose")), k)
            else:
                boulder(m, px, py, Z + 0.1, rr.uniform(0.25, 0.35), "t_beachrock", 0.25)
                m.cyl("m_shell", (px + 0.15, py, Z + 0.3), 0.12, 0.05, sides=10, r1=0.03)
    m.cyl("t_glass", (-2.0, -14.0, Z), 0.9, 4.2, sides=16)                   # jellyfish column
    m.cyl("t_blue", (-2.0, -14.0, Z), 1.0, 0.4, sides=16)
    for k in range(6):
        jz = Z + 1.0 + k * 0.5
        a_ = k * 1.3
        m.cyl("t_plaster_rose", (-2.0 + math.cos(a_) * 0.4, -14.0 + math.sin(a_) * 0.4, jz), 0.18, 0.12, sides=10, r1=0.05)
    for x in (x0 + 0.1, x1 - 0.1):
        for k in range(3):
            m.box("t_white", (x, 2.2 + k * 6.5, Z + 2.9), (0.04, 1.0, 0.6))
            m.box("t_blue", (x + (0.02 if x < 0 else -0.02), 2.2 + k * 6.5, Z + 3.1), (0.02, 0.8, 0.12))
    for k in range(14):                                                   # whale skeleton over the hall
        f = k / 13
        m.cyl("t_white", (-6.0 + 12.0 * f, -12.0, Z + 5.6 + 0.4 * math.sin(math.pi * f)), 0.18 - 0.08 * f, 0.4, sides=8, rot=RY(90))
        if 2 <= k <= 9:
            for s in (-1, 1):
                m.beam("t_white", (-6.0 + 12.0 * f, -12.0, Z + 5.6), (-6.0 + 12.0 * f, -12.0 + s * 0.9, Z + 4.9), 0.05)
    m.box("t_white", (-6.6, -12.0, Z + 5.5), (1.2, 0.7, 0.5))
    for x in (-4.0, 4.0):
        m.beam("t_iron", (x, -12.0, Z + 5.8), (x, -12.0, WH), 0.01)
    return w, d + 14, 16.0

@landmark("LM_TVTower", "TV Tower")
def tv_tower(m):
    H = 150.0
    m.cyl("c_concrete", (0, 0, 0), 12.0, 1.0, sides=24)                  # podium
    # the round glass ticket hall you walk into (B760): tickets, a souvenir shop, the lift doors on the shaft, the
    # tower's story on the walls
    for k in range(24):
        a = 2 * math.pi * k / 24
        cx_, cy_ = math.cos(a) * 10.35, math.sin(a) * 10.35
        if k == 18:                                                       # the front (-y): doorway
            m.box("c_fac_glass", (cx_, cy_, 1.0 + 3.0 + 1.5), (0.3, 2.75, 3.0), rot=(0, 0, a))
            continue
        m.box("c_fac_glass", (cx_, cy_, 1.0 + 3.0), (0.3, 2.75, 6.0), rot=(0, 0, a))
    m.cyl("t_plaster", (0, 0, 1.0), 10.2, 0.02, sides=24)                 # pale terrazzo with brass rings and rays
    for r_ in (9.6, 6.6):                                                 # brass rings as short straight strips
        for k in range(24):
            a = 2 * math.pi * k / 24
            m.box("g_gold", (math.cos(a) * r_, math.sin(a) * r_, 1.025), (0.06, 2 * r_ * math.sin(math.pi / 24) + 0.02, 0.006), rot=(0, 0, a))
    for k in range(24):
        a = 2 * math.pi * (k + 0.5) / 24
        m.box("g_gold", (math.cos(a) * 8.1, math.sin(a) * 8.1, 1.027), (3.0, 0.05, 0.006), rot=(0, 0, a))
    m.cyl("t_ceiling", (0, 0, 6.7), 10.4, 0.3, sides=24)
    m.cyl("t_plaster", (0, 0, 1.0), 4.3, 5.8, sides=20)                   # the shaft's base inside the hall
    lifts(m, 0, -4.25, 1.0, n=2, gap=2.4, face=-1, frame="g_gold", door="t_steel")   # B1269: brushed steel, not black
    lifts(m, 0, 4.25, 1.0, n=2, gap=2.4, face=1, frame="g_gold", door="t_steel")
    for fy in (-1, 1):                                             # B1269: a brass floor dial over each lift
        for lx in (-1.2, 1.2):
            y_ = fy * 4.25 + fy * 0.08
            m.cyl("g_gold", (lx, y_, 4.05), 0.34, 0.03, sides=16, rot=RXq(90 * fy))
            m.cyl("t_white", (lx, y_ + fy * 0.02, 4.05), 0.28, 0.02, sides=16, rot=RXq(90 * fy))
            m.box("g_black", (lx + 0.08, y_ + fy * 0.04, 4.1), (0.2, 0.01, 0.025), rot=(0, math.radians(-35), 0))
    # the shaft: a dark oak skirting, a brass rail at hand height and a moulded band over the lift heads
    m.cyl("t_wood", (0, 0, 1.0), 4.34, 0.16, sides=20)
    m.cyl("t_trim", (0, 0, 4.5), 4.36, 0.14, sides=20)
    m.cyl("g_gold", (0, 0, 4.62), 4.38, 0.04, sides=20)
    desk(m, -6.0, -3.0, 1.0, w=3.0, d=0.8, h=1.1, mat="t_red", top="t_white", screens=2)
    m.box("t_red", (6.2, 1.0, 1.55), (0.6, 5.0, 1.1))                     # souvenir shop counter and shelves
    # B1287: the two red counters read as plain boxes in Unity run 51701679494: a steel kick plinth, white-framed
    # panels and a brass name plate on their visitor sides, a white top on the souvenir counter, and snow globes,
    # model towers and a postcard stand on it
    m.box("t_steel", (-6.0, -3.0 - 0.41, 1.08), (3.0, 0.03, 0.16))
    for q in range(3):
        px = -7.0 + q * 1.0
        for dz in (1.28, 1.92):
            m.box("t_white", (px, -3.0 - 0.415, dz), (0.86, 0.02, 0.05))
        for e in (-1, 1):
            m.box("t_white", (px + e * 0.405, -3.0 - 0.415, 1.6), (0.05, 0.02, 0.6))
    m.box("g_gold", (-6.0, -3.0 - 0.42, 1.98), (1.2, 0.01, 0.14))
    text(m, "TICKETS", -6.0, -3.0 - 0.43, 1.98, 0.09, "g_black", depth=0.005)
    m.box("t_white", (6.2, 1.0, 2.13), (0.72, 5.1, 0.06))                       # counter top
    m.box("t_steel", (6.2 - 0.31, 1.0, 1.08), (0.03, 5.0, 0.16))
    for q in range(5):
        py = 1.0 - 2.0 + q * 1.0
        for dz in (1.28, 1.92):
            m.box("t_white", (6.2 - 0.315, py, dz), (0.02, 0.86, 0.05))
        for e in (-1, 1):
            m.box("t_white", (6.2 - 0.315, py + e * 0.405, 1.6), (0.02, 0.05, 0.6))
    for q in range(4):                                                         # snow globes
        gy = -0.8 + q * 0.5
        m.cyl("t_wood_old", (6.2, gy, 2.16), 0.07, 0.05, sides=10)
        m.cyl("t_white", (6.2, gy, 2.21), 0.055, 0.03, sides=10)
        m.cyl("t_pane", (6.2, gy, 2.21), 0.065, 0.12, sides=12, r1=0.03)
    for q in range(3):                                                         # model towers
        ty_ = 1.4 + q * 0.4
        m.cyl("t_steel", (6.2, ty_, 2.16), 0.05, 0.02, sides=8)
        for lo_, hi_, r_, q_, mat in ((2.18, 2.27, 0.05, 0.033, "t_red"), (2.27, 2.36, 0.033, 0.018, "t_white"), (2.36, 2.5, 0.014, 0.003, "t_red")):
            m.cyl(mat, (6.2, ty_, lo_), r_, hi_ - lo_, sides=4, r1=q_)
        m.box("t_white", (6.2, ty_, 2.3), (0.075, 0.075, 0.025))
    m.cyl("t_steel", (6.2, 3.0, 2.16), 0.015, 0.6, sides=6)                    # postcard stand
    for q in range(3):
        for e in (-1, 1):
            m.box(("t_blue", "t_green", "g_orange")[q], (6.2 - e * 0.04, 3.0, 2.3 + q * 0.15), (0.01, 0.14, 0.1))
    shelves(m, 8.4, 1.0, 1.0, w=4.0, h=2.2, axis='y', seed=171)
    lobby_steps(m, 0, -12.0, 3.2, 1.0)
    for k in range(4):
        a = math.radians(205 + k * 15)
        picture(m, math.cos(a) * 10.0, math.sin(a) * 10.0, 3.4, 1.4, 1.0, axis='y' if abs(math.cos(a)) > 0.7 else 'x',
                mat="t_sign", sgn=1 if math.cos(a) < 0 else -1)
    for k in range(4):                                             # B1269: brass queue posts with a sagging velvet rope
        px = -2.0 + k * 1.3
        m.cyl("g_gold", (px, -7.0, 1.0), 0.17, 0.05, sides=14, r1=0.14)
        m.cyl("g_gold", (px, -7.0, 1.05), 0.032, 0.9, sides=10)
        m.cyl("g_gold", (px, -7.0, 1.95), 0.06, 0.08, sides=10, r1=0.03)
        if k < 3:
            pts = [(px + 1.3 * t / 8, -7.0, 1.88 - 0.16 * math.sin(math.pi * t / 8)) for t in range(9)]
            for a_, b_ in zip(pts, pts[1:]):
                rod(m, "t_red", a_, b_, 0.028, sides=8)
    # realism pass: a name band over the front lifts, a model of the tower in a glass case, a postcard spinner,
    # a ring of ceiling lights, benches and plants round the glass
    m.box("t_red", (0, -4.45, 5.0), (3.6, 0.1, 0.6))
    text(m, "TO THE TOP", 0, -4.52, 5.0, 0.3, "t_white", depth=0.01)
    m.box("t_wood", (-6.5, 3.5, 1.45), (1.0, 1.0, 0.9))
    m.box("t_pane", (-6.5, 3.5, 2.55), (0.9, 0.9, 1.3))      # clear case (t_glass reads black)
    corner = ((1, 1), (1, -1), (-1, -1), (-1, 1))                          # B1542: the model has the mast's lattice too
    for i, (w0, w1) in enumerate(((0.2, 0.13), (0.13, 0.085), (0.085, 0.055), (0.055, 0.03))):
        z0, mat = 1.9 + i * 0.22, "t_red" if i % 2 == 0 else "t_white"
        for (ax, ay), (bx, by) in zip(corner, corner[1:] + corner[:1]):
            m.beam(mat, (-6.5 + ax * w0, 3.5 + ay * w0, z0), (-6.5 + ax * w1, 3.5 + ay * w1, z0 + 0.22), 0.018)
            m.beam(mat, (-6.5 + ax * w0, 3.5 + ay * w0, z0), (-6.5 + bx * w1, 3.5 + by * w1, z0 + 0.22), 0.009)
            m.beam(mat, (-6.5 + ax * w1, 3.5 + ay * w1, z0 + 0.22), (-6.5 + bx * w1, 3.5 + by * w1, z0 + 0.22), 0.01)
    m.box("t_white", (-6.5, 3.5, 2.33), (0.24, 0.24, 0.07))
    m.box("t_white", (-6.5, 3.5, 2.62), (0.13, 0.13, 0.05))
    m.cyl("t_red", (-6.5, 3.5, 2.78), 0.014, 0.3, sides=6, r1=0.004)
    m.cyl("t_iron", (5.0, -4.5, 1.0), 0.03, 1.6, sides=6)                    # postcard spinner
    for q in range(4):
        for r in range(3):
            a_ = q * math.pi / 2
            m.box(("t_blue", "g_orange", "t_white", "t_green")[(q + r) % 4], (5.0 + math.cos(a_) * 0.15, -4.5 + math.sin(a_) * 0.15, 1.7 + r * 0.25),
                  (0.2, 0.02, 0.15), rot=(0, 0, a_ + math.pi / 2))
    for k in range(16):
        a_ = 2 * math.pi * k / 16
        m.box("lamp_bulb", (math.cos(a_) * 7.5, math.sin(a_) * 7.5, 6.53), (0.5, 0.5, 0.03), rot=(0, 0, a_))
    for k in range(4):
        a_ = math.radians(120 + k * 25)
        if k in (1, 2):
            continue
        m.box("t_wood", (math.cos(a_) * 8.8, math.sin(a_) * 8.8, 1.45), (0.5, 2.0, 0.08), rot=(0, 0, a_))
    for k in range(1, 6):
        a_ = math.radians(15 + k * 30)
        plant(m, math.cos(a_) * 9.4, math.sin(a_) * 9.4, 1.0, 1.0)
    # third pass: hanging boards over the ticket desk and the souvenir shop, a brass rail round the model case,
    # and soft floor shade under the counters
    for x, y, word in ((-6.0, -3.6, "TICKETS"), (7.2, -1.8, "SOUVENIRS")):
        for q in (-1, 1):
            m.cyl("t_iron", (x + q * 1.0, y, 5.0), 0.015, 1.7, sides=6)
        m.box("t_red", (x, y, 4.75), (2.4, 0.06, 0.5))
        text(m, word, x, y - 0.04, 4.75, 0.24, "t_white", depth=0.01)
    for q in range(4):
        a_ = q * math.pi / 2 + math.pi / 4
        m.cyl("g_gold", (-6.5 + math.cos(a_) * 0.85, 3.5 + math.sin(a_) * 0.85, 1.0), 0.03, 0.9, sides=6)
    for x0_, y0_, x1_, y1_ in ((-7.1, 2.9, -5.9, 2.9), (-7.1, 4.1, -5.9, 4.1), (-7.1, 2.9, -7.1, 4.1), (-5.9, 2.9, -5.9, 4.1)):
        m.beam("g_gold", (x0_, y0_, 1.9), (x1_, y1_, 1.9), 0.03)
    shade(m, -6.0, -3.0, 1.0, 3.0, 0.8, layers=3)
    shade(m, 6.2, 1.0, 1.0, 0.6, 5.0, layers=3)
    LAMPS["LM_TVTower"] = [(0, -6.5, 4.8), (0, 6.5, 4.8), (-6.5, 0, 4.8)]
    LAMPS["LM_TVTower:floor"] = 1.0
    m.cyl("c_concrete", (0, 0, 7.0), 11.0, 0.6, sides=24)
    # B1542 ("TV tower looks the same as the observation tower", "Neither should look like Seattle Space Needle"):
    # a red and white steel lattice mast on four legs that stand round the hall, with two square glazed decks, a slim
    # lift shaft up the middle, broadcast dishes and an antenna. No concrete column and no round pod.
    prof = [(0.0, 9.3), (12.0, 7.9), (24.0, 6.6), (36.0, 5.5), (48.0, 4.6), (60.0, 3.8), (71.0, 3.2), (82.0, 2.7),
            (93.0, 2.25), (104.0, 1.85), (115.0, 1.5)]
    side = ((1, 1), (1, -1), (-1, -1), (-1, 1))
    for i in range(len(prof) - 1):
        (z0, w0), (z1, w1) = prof[i], prof[i + 1]
        mat = "t_red" if i % 2 == 0 else "t_white"
        leg, tie = max(0.4, 1.15 - i * 0.09), max(0.16, 0.42 - i * 0.03)
        for (ax, ay), (bx, by) in zip(side, side[1:] + side[:1]):
            m.beam(mat, (ax * w0, ay * w0, z0), (ax * w1, ay * w1, z1), leg)
            m.beam(mat, (ax * w1, ay * w1, z1), (bx * w1, by * w1, z1), tie * 1.3)
            if i == 0:                                                     # an open arch over the way in on each side
                m.beam(mat, (ax * w0 * 0.93, ay * w0 * 0.93, 5.0), ((ax * 0.7 + bx * 0.3) * w1, (ay * 0.7 + by * 0.3) * w1, z1), 0.4)
                m.beam(mat, (bx * w0 * 0.93, by * w0 * 0.93, 5.0), ((bx * 0.7 + ax * 0.3) * w1, (by * 0.7 + ay * 0.3) * w1, z1), 0.4)
            else:
                m.beam(mat, (ax * w0, ay * w0, z0), (bx * w1, by * w1, z1), tie)
                m.beam(mat, (bx * w0, by * w0, z0), (ax * w1, ay * w1, z1), tie)
                zm, wm = (z0 + z1) / 2, (w0 + w1) / 2
                m.beam(mat, (ax * wm, ay * wm, zm), (bx * wm, by * wm, zm), tie * 0.8)
    for ax, ay in side:                                                    # concrete feet
        m.box("c_concrete", (ax * 9.3, ay * 9.3, 0.45), (2.2, 2.2, 0.9), rot=(0, 0, math.pi / 4))
    m.box("t_steel", (0, 0, 55.0), (2.4, 2.4, 95.0))                       # the lift shaft, with a window strip
    for t in (-1, 1):
        m.box("c_fac_glass", (0, t * 1.22, 55.0), (0.9, 0.06, 93.0))
    for zd, w, h in ((46.0, 15.0, 8.0), (90.5, 8.4, 4.6)):                 # two square decks
        m.box("t_white", (0, 0, zd), (w, w, 0.9))
        m.box("c_fac_glass", (0, 0, zd + h / 2 + 0.2), (w - 0.5, w - 0.5, h - 0.4))
        if h > 6:
            m.box("t_white", (0, 0, zd + h / 2 + 0.2), (w - 0.1, w - 0.1, 0.7))
        m.box("t_white", (0, 0, zd + h + 0.3), (w + 0.5, w + 0.5, 0.8))
        m.box("t_red", (0, 0, zd + h + 0.9), (w - 0.8, w - 0.8, 0.5))
        for ax, ay in side:
            m.box("t_white", (ax * (w / 2 - 0.2), ay * (w / 2 - 0.2), zd + h / 2 + 0.2), (0.45, 0.45, h))
    for k, (zd, yaw) in enumerate(((62.0, 200), (66.0, 20), (75.0, 290), (79.0, 110), (85.0, 245), (100.0, 160))):
        a, w = math.radians(yaw), 4.0 - k * 0.35                           # broadcast dishes on the lattice
        tilt = Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(math.radians(-90), 4, 'X')
        m.cyl("t_white", (-math.sin(a) * w, math.cos(a) * w, zd), 0.35, 0.6, sides=16, r1=1.3 - k * 0.08, rot=tilt)
    z = 115.0
    m.box("t_white", (0, 0, z + 0.2), (4.0, 4.0, 0.5))
    for k in range(6):                                                     # the antenna, banded red and white
        r0, r1 = 0.85 - k * 0.12, 0.85 - (k + 1) * 0.12
        m.cyl("t_white" if k % 2 else "t_red", (0, 0, z + 0.4 + k * 5.0), r0, 5.0, sides=8, r1=r1)
    m.cyl("lamp_bulb", (0, 0, z + 30.4), 0.28, 0.5, sides=8)
    return 24.0, 24.0, z + 31


@landmark("LM_Skyscraper", "Liberty Tower")
def skyscraper(m):
    w, H = 30.0, 160.0
    dr = [(0.0, 3.0, 3.4), (-6.0, 2.0, 3.0), (6.0, 2.0, 3.0)]
    tower_lobby(m, "LM_Skyscraper", w + 6, w + 6, 8.0, dr, outer="t_ashlar", inner="t_plaster", floor="t_floor_check",
                seed=1, left="mail", right="cafe", lift_n=4, frame="g_gold")
    wall_x(m, "t_glass", -(w + 6) / 2 - 0.05, -(w - 2) / 2, (w - 2) / 2, 0.5, 6.7, 0.1, [(x, dw + 0.3, dh + 0.2) for x, dw, dh in dr])
    tower_base(m, w + 6, w + 6, 8.0, dr, metal="t_goldleaf", sign="LIBERTY TOWER", board="t_wood_old", ink="g_gold", grounds=9.6)
    tiers = [(w, 70.0), (w - 6, 40.0), (w - 12, 25.0), (w - 18, 15.0)]   # stepped-back art deco tiers
    z = 8.0
    for k, (tw, th) in enumerate(tiers):
        m.box("c_fac_concrete" if k % 2 == 0 else "c_fac_tile", (0, 0, z + th / 2), (tw, tw, th))
        for s in (-1, 1):                                                 # vertical piers up each face
            for q in range(int(tw // 3) + 1):
                a = -tw / 2 + q * tw / int(tw // 3)
                m.box("t_ashlar", (a, s * (tw / 2 + 0.15), z + th / 2), (0.45, 0.3, th))
                m.box("t_ashlar", (s * (tw / 2 + 0.15), a, z + th / 2), (0.3, 0.45, th))
        m.box("t_ashlar", (0, 0, z + th - 0.3), (tw + 0.9, tw + 0.9, 0.6))
        z += th
    m.cyl("t_ashlar", (0, 0, z), 5.0, 6.0, sides=8, r1=3.8)               # crown
    for k in range(8):
        a = 2 * math.pi * k / 8
        m.box("g_gold", (math.cos(a) * 4.6, math.sin(a) * 4.6, z + 3.0), (0.25, 1.6, 4.0), rot=(0, 0, a))
    m.cyl("t_iron", (0, 0, z + 6.0), 3.6, 14.0, sides=8, r1=0.6)          # steel spire
    m.cyl("t_iron", (0, 0, z + 20.0), 0.4, 14.0, sides=6, r1=0.05)
    m.cyl("t_red", (0, 0, z + 33.6), 0.2, 0.4, sides=6)
    return w + 6, w + 6, z + 34


def concert_foyer(m, x0, x1, y0, y1, z):
    """Inside the Concert Hall's glass foyer: box office, a bar room, a cloakroom, the doors to the hall, a staircase
    up to a balcony with seats along the glass, posters and benches."""
    H = 8.6
    wall_y(m, "t_wall_rose", -12.0, y0, y1, z, z + H, 0.25, [(y0 + 3.0, 2.4, 2.8)])
    wall_y(m, "t_wall_rose", 12.0, y0, y1, z, z + H, 0.25, [(y0 + 3.0, 2.4, 2.8)])
    m.box("t_wall_rose", (0, y1 - 0.03, z + H / 2), (24.0, 0.06, H))            # back wall behind the foyer
    for k, x in enumerate((-6.0, -2.0, 2.0, 6.0)):                         # padded doors into the hall
        m.box("t_trim", (x, y1 - 0.09, z + 1.5), (2.0, 0.08, 3.0))
        m.box("t_red", (x, y1 - 0.13, z + 1.4), (1.8, 0.04, 2.7))
        for q in range(4):
            for r in range(6):
                m.box("g_gold", (x - 0.6 + q * 0.4, y1 - 0.16, z + 0.5 + r * 0.38), (0.04, 0.02, 0.04))
        m.box("lamp_bulb", (x, y1 - 0.12, z + 3.3), (0.9, 0.04, 0.25))
    runner(m, 0, (y0 + y1) / 2, z, 20.0, 4.5, field="t_red", border="g_black", axis='x')   # B1274: patterned, not flat
    desk(m, -9.0, y1 - 1.6, z, w=3.4, d=0.8, h=1.15, mat="t_wood", top="t_plaster", screens=2)   # box office
    m.box("g_black", (-9.0, y1 - 0.1, z + 2.4), (3.4, 0.04, 1.0))
    text(m, "BOX OFFICE", -9.0, y1 - 0.13, z + 2.4, 0.4, "t_white", depth=0.03)
    for k in range(3):                                                    # posters on the back wall
        picture(m, 9.0 - k * 1.3 - 4.5, y1 - 0.06, z + 4.4, 1.0, 1.4, axis='x', mat="t_sign", sgn=-1)
    for x in (-6.0, 0.0, 6.0):                                            # benches and palms by the glass
        m.box("t_wood", (x, y0 + 1.2, z + 0.45), (2.4, 0.5, 0.08))
        seats_along(x - 0.9, y0 + 1.2, x + 0.9, y0 + 1.2, z + 0.49, 0.0, -1.0, 0.5, 0.49, back=False)   # B1444: looking out
        for sx in (-1, 1):
            m.box("t_iron", (x + sx * 1.0, y0 + 1.2, z + 0.22), (0.06, 0.45, 0.44))
    for x in (-10.0, 10.0):
        plant(m, x, y0 + 1.0, z, 1.3)
    # a balcony along the back wall, reached by a stair on the right
    BZ = z + 4.2
    m.box("t_wood", (-2.0, y1 - 1.3, BZ - 0.15), (19.0, 2.6, 0.3))
    for x in (-10.8, -4.0, 2.0, 7.2):
        m.cyl("t_iron", (x, y1 - 2.5, z), 0.12, 4.05, sides=8)
    m.box("t_iron", (-2.0, y1 - 2.58, BZ + 0.95), (19.0, 0.05, 0.05))
    for k in range(39):
        m.box("t_iron", (-11.4 + k * 0.5, y1 - 2.58, BZ + 0.5), (0.03, 0.03, 0.9))
    top = stair(m, 9.0, y0 + 0.9, z, BZ - 0.0, w=1.6, axis='y', sgn=1)
    for x in (-8.0, -5.0, -2.0, 1.0, 4.0):                               # balcony seats and little tables
        cafe_set(m, x, y1 - 1.3, BZ)
    # the bar (left room)
    m.box("t_wood", (x0 + 1.0, (y0 + y1) / 2 + 0.5, z + 0.55), (0.8, 5.0, 1.1))
    m.box("t_stone", (x0 + 1.05, (y0 + y1) / 2 + 0.5, z + 1.13), (1.0, 5.1, 0.06))
    shelves(m, x0 + 0.25, (y0 + y1) / 2 + 0.5, z + 1.2, w=4.0, h=1.6, axis='y', seed=121, n=3)
    for k in range(4):
        m.cyl("t_iron", (x0 + 2.0, y0 + 2.4 + k * 1.3, z), 0.04, 0.75, sides=6)
        m.cyl("g_leather", (x0 + 2.0, y0 + 2.4 + k * 1.3, z + 0.75), 0.2, 0.06, sides=10)
    cafe_set(m, x0 + 5.0, y0 + 2.0, z)
    cafe_set(m, x0 + 5.0, y1 - 2.0, z)
    # the cloakroom (right room): a counter and rails of coats
    m.box("t_wood", (x1 - 3.0, (y0 + y1) / 2, z + 0.55), (0.7, y1 - y0 - 2.0, 1.1))
    for k in range(3):
        rack(m, x1 - 1.2 + 0.0 * k, y0 + 1.6 + k * 2.4, z, 2.0, seed=130 + k, axis='y')
    # realism pass: the hall's name over the doors, three glass pendant chandeliers, a grand piano by the glass, an
    # easel with tonight's programme and a ticket queue line
    m.box("g_gold", (0, y1 - 0.08, z + 6.6), (9.0, 0.04, 0.5))
    text(m, "CONCERT HALL", 0, y1 - 0.11, z + 6.6, 0.3, "t_red", depth=0.01)
    for x in (-6.0, 0.0, 6.0):
        m.beam("t_iron", (x, (y0 + y1) / 2 - 0.5, z + H), (x, (y0 + y1) / 2 - 0.5, z + H - 2.0), 0.015)
        for r in range(3):
            m.cyl("t_glass", (x, (y0 + y1) / 2 - 0.5, z + H - 2.0 - r * 0.35), 0.9 - r * 0.25, 0.3, sides=16, r1=0.7 - r * 0.25)
        m.cyl("lamp_bulb", (x, (y0 + y1) / 2 - 0.5, z + H - 2.9), 0.2, 0.2, sides=10)
    px, py = -6.0, y0 + 3.4                                               # the grand piano
    m.box("g_black", (px, py, z + 0.85), (1.5, 2.0, 0.3))
    m.prism("g_black", [(py - 1.0, z + 1.0), (py + 0.4, z + 1.0), (py - 1.0, z + 1.9)], 'x', px - 0.74, px + 0.74)
    m.box("t_white", (px, py - 1.08, z + 0.95), (1.4, 0.2, 0.04))
    for e in ((-0.6, -0.8), (0.6, -0.8), (0.0, 0.85)):
        m.cyl("g_black", (px + e[0], py + e[1], z), 0.06, 0.7, sides=8)
    m.box("g_black", (px, py - 1.6, z + 0.25), (0.8, 0.35, 0.5))
    for s in (-1, 1):                                                     # the easel
        m.beam("t_wood", (2.0 + s * 0.35, y0 + 3.0, z), (2.0, y0 + 3.0, z + 1.9), 0.03)
    m.box("t_white", (2.0, y0 + 2.95, z + 1.3), (0.7, 0.03, 0.95))
    m.box("t_red", (2.0, y0 + 2.93, z + 1.65), (0.6, 0.01, 0.12))
    for q in range(4):
        m.box("g_black", (2.0, y0 + 2.93, z + 1.45 - q * 0.15), (0.5, 0.01, 0.03))
    for k in range(4):
        m.cyl("g_gold", (-10.5 + k * 1.0, y1 - 3.2, z), 0.03, 0.95, sides=6)
    m.beam("t_red", (-10.5, y1 - 3.2, z + 0.85), (-7.5, y1 - 3.2, z + 0.85), 0.04)
    # second pass (the bar and cloakroom walls were bare rose plaster): wood panelling with a rail on the room side
    # of each partition, framed concert posters, a long bar mirror, brass sconces and a picture rail
    for sx in (-1, 1):
        xw = sx * (12.0 + 0.13)
        for ya, yb in ((y0 + 0.05, y0 + 1.75), (y0 + 4.25, y1 - 0.05)):
            m.box("t_wood", (xw + sx * 0.02, (ya + yb) / 2, z + 0.6), (0.04, yb - ya, 1.2))
            m.box("t_trim", (xw + sx * 0.05, (ya + yb) / 2, z + 1.22), (0.05, yb - ya, 0.05))
            m.box("g_gold", (xw + sx * 0.03, (ya + yb) / 2, z + 3.6), (0.03, yb - ya, 0.04))
        for k, py in enumerate((y0 + 5.2, y0 + 7.0)):
            if py < y1 - 0.8:
                painting(m, xw + sx * 0.01, py, z + 2.5, 1.0, 1.4, axis='y', sgn=sx, seed=400 + k + (sx > 0) * 2, frame="g_gold")
        for py in (y0 + 1.0, y0 + 4.6, y1 - 0.6):
            m.box("g_gold", (xw + sx * 0.06, py, z + 2.4), (0.08, 0.1, 0.3))
            m.cyl("lamp_bulb", (xw + sx * 0.16, py, z + 2.5), 0.07, 0.16, sides=8)
    m.box("t_glass", (x0 + 0.08, (y0 + y1) / 2 + 0.5, z + 3.4), (0.02, 4.0, 0.9))
    m.box("g_gold", (x0 + 0.07, (y0 + y1) / 2 + 0.5, z + 3.4), (0.02, 4.2, 1.05))


def cloth(m, mat, x, y, z, w, h):
    """A hanging banner, x to x + w, with soft folds down its length (B1557)."""
    sl = m.slot(mat)
    for flip in (0, 1):
        rows = [[m.bm.verts.new((x + w * k / 10, y + 0.05 * math.sin(k * 1.35) + 0.008 * flip, z + e * h)) for e in (0, 1)] for k in range(11)]
        for a, b in zip(rows, rows[1:]):
            f = m.bm.faces.new((a[0], b[0], b[1], a[1]) if not flip else (a[0], a[1], b[1], b[0]))
            f.material_index = sl
            f.smooth = True
            f.normal_update()


def concert_outside(m, w, d, shells):
    """The Concert Hall's plinth, forecourt and back (B1616): a pale stone edge and paving bands instead of one black
    slab, ribbon windows round the shells, and the stage door and loading dock behind, where there was nothing."""
    X, Y = w / 2 + 1, d / 2 + 1
    for s in (-1, 1):                                                     # the plinth's stone face and its lip
        m.box("t_ashlar", (s * (X + 0.02), 0, 0.27), (0.14, 2 * Y + 0.14, 0.54))
        m.box("t_trim", (s * (X - 0.12), 0, 0.575), (0.5, 2 * Y + 0.2, 0.09))
        m.box("t_ashlar", (0, s * (Y + 0.02), 0.27), (2 * X, 0.14, 0.54))
        m.box("t_trim", (0, s * (Y - 0.12), 0.574), (2 * X - 0.3, 0.5, 0.09))
    for k in range(1, 12):                                                # paving bands
        x = -X + 2 * X * k / 12
        m.box("t_trim", (x, -Y + 1.85, 0.602), (0.3, 2.9, 0.012))
        m.box("t_trim", (x, Y - 4.0, 0.602), (0.3, 7.3, 0.012))
    m.box("t_trim", (0, Y - 7.6, 0.603), (2 * X - 0.8, 0.3, 0.012))
    for cx, cy, rw, hh, lean in shells:                                   # a ribbon of windows round each shell
        t0, t1 = 0.3, 0.3 + 1.8 / hh
        tm = (t0 + t1) / 2
        R = rw / 2 * math.sqrt(1 - tm ** 2.2) + 0.12
        ox, z0, z1 = cx + lean * hh * tm, 0.6 + hh * t0, 0.6 + hh * t1
        N = 32
        pts = [(ox + math.cos(2 * math.pi * k / N) * R, cy + math.sin(2 * math.pi * k / N) * R) for k in range(N + 1)]
        for (ax, ay), (bx, by) in zip(pts, pts[1:]):
            m.beam("c_fac_glass", (ax, ay, (z0 + z1) / 2), (bx, by, (z0 + z1) / 2), 0.5, z1 - z0)
            m.beam("t_trim", (ax, ay, z0 - 0.08), (bx, by, z0 - 0.08), 0.85, 0.16)
            m.beam("t_trim", (ax, ay, z1 + 0.08), (bx, by, z1 + 0.08), 0.85, 0.16)
            m.box("t_white", (ax, ay, (z0 + z1) / 2), (0.62, 0.12, z1 - z0), rot=(0, 0, math.atan2(ay - cy, ax - ox)))
    bx0, bx1, yb, zt = 4.6, 16.6, 19.0, 5.4                               # the stage house behind the shells
    xc = (bx0 + bx1) / 2
    m.box("t_ashlar", (xc, (8.0 + yb) / 2, (0.6 + zt) / 2), (bx1 - bx0, yb - 8.0, zt - 0.6))
    m.box("t_trim", (xc, (8.0 + yb) / 2, zt + 0.12), (bx1 - bx0 + 0.5, yb - 8.0 + 0.5, 0.26))
    m.box("t_trim", (xc, yb + 0.05, 0.8), (bx1 - bx0 + 0.2, 0.2, 0.4))
    roller_door(m, 13.6, yb, 3.6, 3.4, z=0.6)
    service_door(m, 7.2, yb, z=0.6, mat="t_red")
    m.box("t_beam_dark", (7.2, yb + 0.06, 3.95), (3.4, 0.12, 0.6))
    text(m, "STAGE DOOR", 7.2, yb + 0.14, 3.95, 0.34, "g_gold", depth=0.03, yaw=math.pi)
    downpipe(m, 10.6, yb, zt - 0.6 + 0.5)
    for y in (11.5, 15.0):
        tall_window(m, 'y', bx1, 1, y, 2.3, 1.5, 2.0, bars=(2, 3))


@landmark("LM_ConcertHall", "Concert Hall")
def concert_hall(m):
    quick_mesh(m)
    w, d = 50.0, 46.0
    m.box("c_pave", (0, 0, 0.3), (w + 2, d + 2, 0.6))
    # a stack of curved, leaning shells clad in steel, with a glass foyer between
    shells = [(-12, -1.0, 18, 16, 0.25), (8, 2, 22, 20, -0.2), (-2, 12, 16, 14, 0.12)]
    for cx, cy, rw, hh, lean in shells:                                   # B1557: smooth pale shells, closed at the crown
        prof = lambda t: rw / 2 * math.sqrt(max(0.0, 1 - t ** 2.2))
        N = 18
        rings = [(Vector((cx + lean * hh * (q / N), cy, 0.6 + hh * (q / N))), max(0.02, prof(q / N))) for q in range(N + 1)]
        smooth_lathe(m, "t_trim", rings, sides=48)
        m.cyl("t_ashlar", (cx, cy, 0.6), rw / 2 + 0.35, 0.9, sides=48)
        for k in range(16):                                               # standing seams, and a gutter ring part way up
            a = 2 * math.pi * k / 16
            pts = [Vector((cx + lean * hh * t + math.cos(a) * prof(t) * 1.004, cy + math.sin(a) * prof(t) * 1.004, 0.6 + hh * t)) for t in [q / 14 * 0.985 for q in range(15)]]
            for p_, q_ in zip(pts, pts[1:]):
                m.beam("t_steel", p_, q_, 0.09)
        for t in (0.33, 0.66):
            for k in range(48):
                a, b = 2 * math.pi * k / 48, 2 * math.pi * (k + 1) / 48
                m.beam("t_steel", (cx + lean * hh * t + math.cos(a) * prof(t), cy + math.sin(a) * prof(t), 0.6 + hh * t), (cx + lean * hh * t + math.cos(b) * prof(t), cy + math.sin(b) * prof(t), 0.6 + hh * t), 0.1)
        ball(m, "g_gold", cx + lean * hh, cy, 0.7 + hh, 0.3, sides=14)
    # the glass foyer you walk into (B760): foyer, bar on the left, cloakroom on the right
    fd = [(-8 + k * 4, 2.2, 3.0) for k in range(5)]
    x0, x1, y0, y1 = hall(m, "LM_ConcertHall", 40.0, 9.0, 0.6, 8.6, fd, outer="t_pane", inner="t_pane",
                          floor="t_floor_check", ceil="t_ceiling", T=0.3, cy=-d / 2 + 7.5, base="c_pave", top=0.25,
                          door_frame="t_iron", lamps=[(-4, -15.5, 6.0), (4, -15.5, 6.0), (-16, -15.5, 3.2)])
    tile_floor(m, x0, x1, y0, y1, 0.62, step=1.4)                         # polished stone under the rugs
    concert_foyer(m, x0, x1, y0, y1, 0.6)
    fy = -d / 2 + 7.5 - 4.5                                               # B1557: clear glass in white mullions, so the lit foyer shows
    for q in range(21):
        x = -20 + 2 * q
        low = 0.6 if min(abs(x - c) for c, *_ in fd) > 1.2 else 3.9
        m.box("t_white", (x, fy - 0.06, (low + 8.6) / 2), (0.14, 0.26, 8.6 - low))
    for z_ in (4.0, 6.3):
        m.box("t_white", (0, fy - 0.05, z_), (40.0, 0.18, 0.12))
    for s_ in (-1, 1):
        for q in range(1, 5):
            m.box("t_white", (s_ * 20.05, fy + q * 1.8, 4.6), (0.26, 0.14, 8.0))
        for z_ in (4.0, 6.3):
            m.box("t_white", (s_ * 20.05, fy + 4.5, z_), (0.18, 9.0, 0.12))
        m.box("t_ashlar", (s_ * 20.0, fy, 4.6), (0.8, 0.8, 8.0))
    m.box("t_trim", (0, -d / 2 + 8, 9.05), (41.4, 10.6, 0.8))              # the roof: a deep pale edge with a thin steel lip
    m.box("t_steel", (0, -d / 2 + 8, 9.52), (43.0, 12.0, 0.18))
    m.box("t_trim", (0, -d / 2 + 1.3, 5.6), (30.0, 3.4, 0.34))             # entrance canopy, its name along the edge
    m.box("t_steel", (0, -d / 2 + 1.3, 5.8), (30.4, 3.8, 0.08))
    for x in (-14.0, -7.0, 7.0, 14.0):
        m.cyl("t_steel", (x, -d / 2 - 0.1, 0.6), 0.13, 4.9, sides=14)
    m.box("t_beam_dark", (0, -d / 2 - 0.5, 6.45), (16.0, 0.16, 1.2))
    text(m, "CONCERT HALL", 0, -d / 2 - 0.6, 6.45, 0.85, "g_gold", depth=0.06)
    for q in range(8):                                                    # lamps under the canopy
        m.cyl("lamp_bulb", (-12.25 + 3.5 * q, -d / 2 + 1.0, 5.4), 0.16, 0.04, sides=14)
    grand_steps(m, 28.0, -d / 2 - 1.0, 0.6, 4, "t_ashlar", cheek=False)    # pale stone steps (B1616: they were near black)
    for s_ in (-1, 1):
        m.box("t_ashlar", (s_ * 14.35, -d / 2 - 1.75, 0.4), (0.7, 1.5, 0.8))
        m.box("t_trim", (s_ * 14.35, -d / 2 - 1.75, 0.85), (0.86, 1.66, 0.1))
    concert_outside(m, w, d, shells)
    for k, x in enumerate((-22.0, -18.0, 18.0, 22.0)):                    # banners on poles, clear of the doors
        m.cyl("t_ashlar", (x, -d / 2 - 0.3, 0.6), 0.35, 0.4, sides=16)
        m.cyl("t_steel", (x, -d / 2 - 0.3, 0.9), 0.08, 8.2, sides=12)
        ball(m, "g_gold", x, -d / 2 - 0.3, 9.2, 0.14, sides=10)
        for z_ in (8.7, 4.7):
            m.beam("t_steel", (x, -d / 2 - 0.3, z_), (x + 1.35, -d / 2 - 0.3, z_), 0.05)
        cloth(m, ("t_red", "t_blue")[k % 2], x + 0.1, -d / 2 - 0.3, 4.75, 1.2, 3.9)
        m.cyl("g_gold", (x + 0.7, -d / 2 - 0.22, 6.3), 0.24, 0.2, sides=16, rot=RX(90))                       # a note on each
        m.box("g_gold", (x + 0.9, -d / 2 - 0.32, 7.0), (0.06, 0.18, 1.4))
        m.box("g_gold", (x + 1.03, -d / 2 - 0.32, 7.62), (0.3, 0.18, 0.14))
    for s_ in (-1, 1):
        for y_, r_ in ((-9.0, 0.42), (2.0, 0.45), (13.0, 0.45)):
            shade_tree(s_ * 23.6, y_, "TreeA" if y_ < 0 else "TreeC", r_, 77 * y_ * s_)
            annulus(m, "t_ashlar", s_ * 23.6, y_, 0.95, 1.2, 0.6, 0.8, n=24)
            m.cyl("g_soil", (s_ * 23.6, y_, 0.6), 0.96, 0.08, sides=24)
        for x in (15.2, 20.0):
            m.box("t_ashlar", (s_ * x, -d / 2 + 1.0, 0.95), (2.6, 1.1, 0.7))
            m.box("g_soil", (s_ * x, -d / 2 + 1.0, 1.31), (2.4, 0.9, 0.04))
            for q in (-0.75, 0.0, 0.75):
                bush(m, s_ * x + q, -d / 2 + 1.0, 1.25, 0.42)
        night_lamp(s_ * 7.0, -d / 2 - 0.8, 0.62, 5.0, halo=False)
        night_lamp(s_ * 19.0, -d / 2 - 0.8, 0.62, 5.0, halo=False)
    return w, d + 4, 24.0


def observatory_rooms(m, x0, x1, y0, y1, z, h):
    """Inside the Observatory: the entrance hall with an orrery and display cases, a planetarium (left) and a
    telescope gallery (right), with star charts on the walls."""
    for sx in (-1, 1):
        wall_y(m, "t_wall_sage", sx * 6.0, y0, y1, z, h, 0.25, [(y0 + 4.0, 2.2, 2.8)])
    # orrery: a brass sun on a column with planets on arms
    m.cyl("t_wood", (0, 1.0, z), 1.2, 0.9, sides=16)
    m.cyl("g_gold", (0, 1.0, z + 0.9), 0.08, 1.4, sides=8)
    m.cyl("g_orange", (0, 1.0, z + 2.3), 0.38, 0.6, sides=14, r1=0.3)
    for k, (r, mt) in enumerate(((0.9, "t_stone"), (1.4, "t_plaster_ochre"), (1.9, "t_blue"), (2.5, "t_red"), (3.2, "g_tan"))):
        a = k * 1.3
        m.beam("g_gold", (0, 1.0, z + 2.5), (math.cos(a) * r, 1.0 + math.sin(a) * r, z + 2.5), 0.03)
        R = 0.12 + 0.05 * k                                               # planets as rounded balls
        bx_, by_, zc = math.cos(a) * r, 1.0 + math.sin(a) * r, z + 2.35 + R
        for z_, r0, r1, hh in ((zc - R, 0.02, 0.7 * R, 0.3 * R), (zc - 0.7 * R, 0.7 * R, R, 0.7 * R),
                               (zc, R, 0.7 * R, 0.7 * R), (zc + 0.7 * R, 0.7 * R, 0.02, 0.3 * R)):
            m.cyl(mt, (bx_, by_, z_), r0, hh, sides=12, r1=r1)
    for x in (-3.5, 3.5):                                                 # glass display cases of meteorites
        m.box("t_wood", (x, -4.0, z + 0.45), (1.6, 0.8, 0.9))
        m.box("t_pane", (x, -4.0, z + 1.15), (1.5, 0.7, 0.5))
        for q in range(3):
            m.box("t_beachrock", (x - 0.5 + q * 0.5, -4.0, z + 1.0), (0.25, 0.2, 0.18), rot=(0, 0, q))
    for k in range(3):
        picture(m, -3.0 + k * 3.0, y1, z + 3.0, 2.0, 1.4, axis='x', mat="t_blue", sgn=-1)
    # the entrance hall dressed: pale flags, a night-blue dado with a brass rail, plaster pilasters, a cornice,
    # a ring of constellations on the ceiling over the orrery, and the daylight of the arched front windows
    tile_floor(m, -5.85, 5.85, y0, y1, z + 0.02, step=1.5, grout="t_blue")
    for sx in (-1, 1):
        xw = sx * 5.86
        for ya, yb in ((y0 + 0.1, y0 + 2.8), (y0 + 5.2, y1 - 0.1)):
            m.box("t_blue", (xw, (ya + yb) / 2, z + 0.6), (0.05, yb - ya, 1.2))
            m.box("g_gold", (xw - sx * 0.02, (ya + yb) / 2, z + 1.23), (0.05, yb - ya, 0.06))
        for py in (y0 + 6.0, y0 + 12.0, y1 - 0.5):
            m.box("t_plaster", (xw - sx * 0.04, py, z + (h - z) / 2 - 0.4), (0.2, 0.5, h - z - 0.8))
        m.box("t_plaster", (xw - sx * 0.05, (y0 + y1) / 2, h - 0.95), (0.22, y1 - y0 - 0.1, 0.3))
        m.box("lamp_glass", (sx * 3.9, y0 + 0.05, z + 3.0), (1.5, 0.06, 2.6))          # front windows, lit
        m.cyl("lamp_glass", (sx * 3.9, y0 + 0.08, z + 4.3), 0.75, 0.06, sides=20, rot=RXq(90))
        m.box("t_plaster", (sx * 3.9, y0 + 0.1, z + 3.2), (0.08, 0.08, 3.4))
        m.box("t_plaster", (sx * 3.9, y0 + 0.14, z + 1.62), (1.9, 0.26, 0.14))
    m.box("t_blue", (0, y1 - 0.05, z + 0.6), (11.6, 0.05, 1.2))
    m.box("g_gold", (0, y1 - 0.07, z + 1.23), (11.6, 0.05, 0.06))
    m.box("t_plaster", (0, y1 - 0.11, h - 0.95), (11.6, 0.22, 0.3))
    m.box("t_plaster", (0, y0 + 0.11, h - 0.95), (11.6, 0.22, 0.3))
    m.cyl("g_black", (0, 1.0, h - 0.72), 4.2, 0.1, sides=40)                           # the sky over the orrery
    m.cyl("g_gold", (0, 1.0, h - 0.7), 4.35, 0.06, sides=40)
    import random as _rs
    rs = _rs.Random(77)
    for k in range(12):                                                               # twelve constellations
        a = 2 * math.pi * k / 12
        cx_, cy_ = math.cos(a) * 3.0, 1.0 + math.sin(a) * 3.0
        pts = [(cx_ + rs.uniform(-0.55, 0.55), cy_ + rs.uniform(-0.55, 0.55)) for _ in range(4)]
        for (ax_, ay_), (bx2, by2) in zip(pts, pts[1:]):
            m.beam("g_gold", (ax_, ay_, h - 0.73), (bx2, by2, h - 0.73), 0.012)
        for ax_, ay_ in pts:
            m.cyl("lamp_bulb", (ax_, ay_, h - 0.76), 0.05, 0.04, sides=8)
    # planetarium (left): rows of reclining seats under a dark ceiling with stars, a projector in the middle
    m.box("g_black", ((x0 - 6.0) / 2, (y0 + y1) / 2, h - 0.6), (abs(x0 + 6.0) - 0.3, y1 - y0 - 0.1, 0.2))
    import random as _r
    rr = _r.Random(9)
    for k in range(60):
        m.box("lamp_bulb", (rr.uniform(x0 + 0.3, -6.3), rr.uniform(y0 + 0.3, y1 - 0.3), h - 0.71), (0.05, 0.05, 0.01))
    for r in range(4):
        for c in range(4):
            sx_, sy_ = x0 + 1.6 + c * 1.9, y0 + 7.0 + r * 1.6
            m.box("t_blue", (sx_, sy_, z + 0.25), (0.7, 0.8, 0.5))
            seat_at(sx_, sy_, z + 0.5, 1.0, 0.0, 0.7, 0.8, 0.5)                                  # B1444
            m.box("t_blue", (sx_, sy_ + 0.42, z + 0.7), (0.7, 0.12, 0.8), rot=(math.radians(-25), 0, 0))
    m.cyl("t_iron", ((x0 - 6.0) / 2, y0 + 4.5, z), 0.2, 1.1, sides=10)
    m.cyl("g_black", ((x0 - 6.0) / 2, y0 + 4.5, z + 1.1), 0.35, 0.5, sides=12)
    # telescope gallery (right): old brass telescopes on tripods, a globe and star charts
    for k in range(3):
        tx, ty = 8.0 + k * 2.2, y0 + 7.0 + (k % 2) * 3.0
        for q in range(3):
            a = 2 * math.pi * q / 3
            m.beam("t_wood", (tx, ty, z + 1.3), (tx + math.cos(a) * 0.5, ty + math.sin(a) * 0.5, z), 0.04)
        m.beam("g_gold", (tx - 0.4, ty - 0.6, z + 1.1), (tx + 0.5, ty + 0.8, z + 1.9), 0.12)
    m.cyl("t_wood", (x1 - 1.5, y0 + 3.0, z), 0.25, 0.9, sides=8)
    art_globe(m, (x1 - 1.5, y0 + 3.0, z + 1.22), 0.33)                         # B1452: a mapped globe
    for k in range(3):
        picture(m, x1, y0 + 6.5 + k * 3.0, z + 2.6, 2.2, 1.5, axis='y', mat="g_black", sgn=-1)   # star charts
        for q in range(14):
            m.box("g_gold", (x1 - 0.07, y0 + 6.5 + k * 3.0 + rr.uniform(-0.95, 0.95), z + 2.6 + rr.uniform(-0.6, 0.6)), (0.005, 0.05, 0.05))
    for x in (0.0, -9.5, 9.5):
        pendant(m, x, -3.5 if x == 0 else 3.0, h, drop=2.0, shade="g_gold")
    # realism pass: stars on the hall's charts, a hanging solar system mobile, a moon globe, a planetarium screen
    # glow, a timeline band, and a reading of the night sky at the desk
    for k in range(3):
        for q in range(12):
            m.box("lamp_bulb", (-3.0 + k * 3.0 + rr.uniform(-0.9, 0.9), y1 - 0.07, z + 3.0 + rr.uniform(-0.6, 0.6)), (0.04, 0.005, 0.04))
    for z_, r0, r1, hh in ((h - 1.4, 0.02, 0.35, 0.15), (h - 1.25, 0.35, 0.5, 0.2), (h - 1.05, 0.5, 0.35, 0.2), (h - 0.85, 0.35, 0.02, 0.15)):
        m.cyl("g_gold", (0, 1.0, z_), r0, hh, sides=16, r1=r1)                 # the sun of the mobile
    for k, (r, mt) in enumerate(((1.6, "t_plaster"), (2.4, "g_orange"), (3.2, "t_blue"), (4.0, "t_red"), (5.0, "g_gold"))):
        a = k * 1.3
        px, py = math.cos(a) * r, 1.0 + math.sin(a) * r
        m.beam("t_iron", (px, py, h), (px, py, h - 1.0), 0.008)
        R = 0.12 + 0.05 * k
        zc = h - 1.0 - R
        for z_, r0, r1, hh in ((zc - R, 0.02, 0.7 * R, 0.3 * R), (zc - 0.7 * R, 0.7 * R, R, 0.7 * R),
                               (zc, R, 0.7 * R, 0.7 * R), (zc + 0.7 * R, 0.7 * R, 0.02, 0.3 * R)):
            m.cyl(mt, (px, py, z_), r0, hh, sides=12, r1=r1)
    m.cyl("t_wood", (-6.5, -4.0, z), 0.3, 0.9, sides=8)                       # the moon globe, clear of the door
    m.cyl("t_plaster", (-6.5, -4.0, z + 1.2), 0.42, 0.75, sides=14, r1=0.42)
    m.box("t_blue", (0, y1 - 0.08, z + 4.3), (8.0, 0.04, 0.5))
    text(m, "THE NIGHT SKY", 0, y1 - 0.11, z + 4.3, 0.24, "t_white", depth=0.01)


@landmark("LM_Observatory", "Observatory")
def observatory(m):
    w, d, h = 30.0, 22.0, 9.0
    # the walk-in ground floor (B760): an entrance hall with a model solar system, a planetarium room with a starry
    # dome ceiling, and a telescope gallery with old instruments
    m.box("t_trim", (0, 0, 0.45), (w + 0.6, d + 0.6, 0.9))
    x0, x1, y0, y1 = hall(m, "LM_Observatory", w, d, 0.9, h - 0.9, [(0.0, 2.4, 3.4)], outer="t_white",
                          inner="t_wall_sage", floor="t_floor_check", ceil="t_ceiling", T=0.4, top=0.4, base="t_trim",
                          lamps=[(0, -3.5, 5.5), (-9.5, 3.0, 4.5), (9.5, 3.0, 4.5)])
    observatory_rooms(m, x0, x1, y0, y1, 0.9, h)
    observatory_outside(m, w, d, h, 0.9)
    top = 20.2
    m.box("t_trim", (0, -d / 2 - 1.9, 0.45), (10.6, 3.8, 0.9))              # the porch floor before the portal (B1073)
    steps(m, 9.0, -d / 2 - 4.4, 4, mat="t_trim")
    forecourt(m, w, -d / 2 - 4.4, benches=2, planters=4)
    m.cyl("t_iron", (-12, -d / 2 - 6, 0), 0.08, 6.0, sides=6)             # a sundial and weather mast out front
    m.cyl("t_ashlar", (8, -d / 2 - 6, 0), 1.2, 0.3, sides=24)
    m.cyl("t_ashlar", (8, -d / 2 - 6, 0.3), 0.5, 0.5, sides=20, r1=0.42)
    m.cyl("t_trim", (8, -d / 2 - 6, 0.8), 1.05, 0.2, sides=32)
    m.prism("g_gold", [(8, 1.0), (8.9, 1.0), (8, 1.8)], 'y', -d / 2 - 6.04, -d / 2 - 5.96)
    return w, d + 8, top


@landmark("LM_ParkingGarage", "City Parking Garage")
def parking_garage(m):
    w, d, lv = 50.0, 40.0, 6
    LANES = (-19.0, 10.0)                                                 # ramps alternate between two lanes (B760)
    for k in range(lv + 1):                                               # open decks with parapets
        z = k * 3.2
        if k == 0:
            m.box("c_concrete", (0, 0, z + 0.15), (w, d, 0.3))
        else:                                                             # a hole over the ramp coming up
            hx = LANES[(k - 1) % 2]
            m.box("c_concrete", (0, (-d / 2 - 3.0) / 2, z + 0.15), (w, d / 2 - 3.0, 0.3))
            m.box("c_concrete", (0, (d / 2 + 9.9) / 2, z + 0.15), (w, d / 2 - 9.9, 0.3))
            m.box("c_concrete", ((-w / 2 + hx - 4.0) / 2, 3.45, z + 0.15), (hx - 4.0 + w / 2, 12.9, 0.3))
            m.box("c_concrete", ((w / 2 + hx + 4.0) / 2, 3.45, z + 0.15), (w / 2 - hx - 4.0, 12.9, 0.3))
            for sx in (-1, 1):
                m.box("t_iron", (hx + sx * 4.0, 3.45, z + 1.3), (0.06, 12.9, 0.06))
                for q in range(5):
                    m.box("t_iron", (hx + sx * 4.0, -3.0 + q * 3.2, z + 0.8), (0.06, 0.06, 1.0))
            m.box("t_iron", (hx, -3.0, z + 1.3), (8.0, 0.06, 0.06))
        if k:
            for s in (-1, 1):
                m.box("c_concrete", (0, s * (d / 2 - 0.15), z + 0.75), (w, 0.3, 0.9))
                m.box("c_concrete", (s * (w / 2 - 0.15), 0, z + 0.75), (0.3, d - 0.6, 0.9))   # between the front and back ones (B1615: black corners)
                m.box("t_green" if k % 2 else "t_white", (0, s * (d / 2 + 0.02), z + 1.05), (w, 0.04, 0.12))
    for i in range(6):
        for j in range(5):
            m.box("c_concrete", (-w / 2 + 1 + i * (w - 2) / 5, -d / 2 + 1 + j * (d - 2) / 4, lv * 1.6), (0.7, 0.7, lv * 3.2))
    # B1533: painted ceilings, beams and level colors on the columns, as real garages have (it was bare dark concrete)
    LEVEL = ("t_blue", "g_orange", "t_green", "t_red", "g_gold", "t_blue")
    for k in range(1, lv + 1):
        z, hx = k * 3.2 - 0.01, LANES[(k - 1) % 2]
        for (cx, cy, sx, sy) in ((0, (-d / 2 - 3.0) / 2, w - 0.8, d / 2 - 3.8), (-4.3, (d / 2 + 9.9) / 2, w - 9.4, d / 2 - 10.7),
                                 ((-w / 2 + hx - 4.0) / 2, 3.45, hx - 4.4 + w / 2, 12.9), ((w / 2 + hx + 4.0) / 2, 3.45, w / 2 - hx - 4.4, 12.9)):
            m.box("t_hall_ceiling", (cx, cy, z), (sx, sy, 0.02))
        for y, bx, bw in ((-9.5, 0, w - 0.8), (-18.6, 0, w - 0.8), (18.6, -4.4, w - 9.6)):
            m.box("c_concrete", (bx, y, z - 0.16), (bw, 0.45, 0.34))
        for i in range(5):
            for j in (-12.0, 14.0):
                if j > 0 and i == 4:
                    continue                                          # over the stair and lift core
                glow_rect(m, -w / 2 + 5 + i * 10.0, j, z - 0.012, 4.2, 2.6, sgn=-1)
                glow_rect(m, -w / 2 + 5 + i * 10.0, j, z - 2.87, 4.6, 3.0, sgn=1)
        for i in range(6):
            for j in range(5):
                x, y = -w / 2 + 1 + i * (w - 2) / 5, -d / 2 + 1 + j * (d - 2) / 4
                if x > w / 2 - 9 and y > d / 2 - 9:
                    continue
                m.box("t_white", (x, y, z - 2.0), (0.72, 0.72, 1.6))
                m.box(LEVEL[k - 1], (x, y, z - 1.35), (0.73, 0.73, 0.4))
    m.box("c_concrete", (w / 2 - 5, d / 2 - 5, (3.5 + lv * 3.2 + 4) / 2), (7.0, 7.0, lv * 3.2 + 4 - 3.5))  # core above
    m.box("t_glass", (w / 2 - 5, d / 2 - 8.55, (3.8 + lv * 3.2 + 3) / 2), (4.0, 0.1, lv * 3.2 + 3 - 3.8))
    for k in range(lv):                                                   # the ramps, walkable deck to deck
        z = k * 3.2
        m.box("c_patch", (LANES[k % 2], 0, z + 1.75), (8.0, 20.2, 0.3), rot=(math.radians(9.1), 0, 0))
        for sx in (-1, 1):
            m.box("t_white", (LANES[k % 2] + sx * 3.6, 0, z + 1.92), (0.12, 19.8, 0.01), rot=(math.radians(9.1), 0, 0))
    # the stair and lift core: a lift lobby with a pay machine at the street level
    hall(m, "LM_ParkingGarage", 7.0, 7.0, 0.3, 2.9, [(0.0, 1.6, 2.3)], outer="c_concrete", inner="t_wall_gray",
         floor="c_pave", ceil="c_concrete", T=0.3, cx=w / 2 - 5, cy=d / 2 - 5, top=0.3, base="c_concrete",
         lamps=[(w / 2 - 5, d / 2 - 5, 2.4), (0, -12, 2.5), (-15, -12, 2.5), (15, -12, 2.5), (-15, 14, 2.5), (5, 14, 2.5)])
    lifts(m, w / 2 - 5, d / 2 - 1.8, 0.3, n=1, face=-1, frame="t_iron")
    m.box("t_blue", (w / 2 - 7.9, d / 2 - 6.0, 1.1), (0.5, 0.6, 1.6))       # pay machine
    m.box("g_black", (w / 2 - 7.62, d / 2 - 6.0, 1.4), (0.03, 0.4, 0.3))
    m.box("t_blue", (0, -d / 2 - 0.3, 2.3), (10.0, 0.2, 1.7))             # blue sign over the entrance
    text(m, "PARKING", 0, -d / 2 - 0.44, 2.3, 1.0, "t_white")
    m.box("t_blue", (w / 2 - 5, -d / 2 - 0.2, 19.0), (5.0, 0.2, 6.0))       # tall P panel on the corner
    text(m, "P", w / 2 - 5, -d / 2 - 0.34, 19.0, 4.2, "t_white")
    m.box("t_red", (-10, -d / 2 - 2, 1.0), (4.0, 0.12, 0.12))              # barrier arm and booth
    m.box("c_fac_glass", (-14, -d / 2 - 2, 1.3), (2.0, 2.0, 2.6))
    import random as _r
    rp = _r.Random(44)
    for k in range(lv + 1):                                               # bays, arrows, lights and level numbers
        z = k * 3.2 + 0.3
        for row, yb, face in ((0, -d / 2 + 3.0, -1), (1, d / 2 - 3.0, 1)):
            for i in range(17):
                x = -w / 2 + 2.5 + i * 2.7
                if row == 1 and x > w / 2 - 9.5:
                    continue
                m.box("t_white", (x - 1.35, yb, z + 0.005), (0.1, 5.0, 0.01))
                m.box("c_concrete", (x, yb + face * 2.1, z + 0.08), (1.6, 0.2, 0.15))
                if k < lv and rp.random() < 0.21 and not (k == 0 and row == 0 and abs(x) < 5.5):    # the way in stays open
                    park(x, yb - face * 0.25, z, rp.randrange(len(CAR_MODELS)), 0 if (face > 0) == (rp.random() < 0.7) else 180)
        for hx in LANES:
            m.box("t_white", (hx, -14.0, z + 0.005), (0.3, 2.0, 0.01))
        if k:
            for i in range(5):
                for j in (-12.0, 14.0):
                    m.box("lamp_bulb", (-w / 2 + 5 + i * 10.0, j, z - 0.32), (1.2, 0.15, 0.04))
        if k < lv:
            m.box("g_gold", (-4.8, -0.38, z + 1.6), (1.9, 0.02, 0.5))           # level plates, in words
            text(m, "LEVEL " + BAY_WORDS[k], -4.8, -0.4, z + 1.6, 0.26, "g_black", depth=0.01)
    for k in range(7):                                                    # parked cars on the top deck
        x = -w / 2 + 6 + k * 6
        park(x, -8, lv * 3.2 + 0.3, (k * 3 + 1) % len(CAR_MODELS))
    m.box("t_red", (w / 2 - 8.6, d / 2 - 7.0, 1.4), (0.3, 0.6, 0.8))             # hose cabinet by the lobby
    return w, d + 4, lv * 3.2 + 4


@landmark("LM_FerrisWheel", "City Wheel")
def ferris_wheel(m):
    R, hub = 22.0, 25.0
    m.box("c_pave", (0, 0, 0.2), (40.0, 30.0, 0.4))
    lobby_steps(m, 0, -15.0, 4.0, 0.4)                                    # up onto the platform (B1073)
    for s in (-1, 1):                                                     # A-frame legs
        for t in (-1, 1):
            m.beam("t_white", (t * 11, s * 4.0, 0.4), (0, s * 1.6, hub), 0.9)
    m.cyl("t_white", (0, -2.2, hub), 1.4, 4.4, sides=16, rot=RX(90) @ Matrix.Translation((0, 0, -2.2)) @ Matrix.Translation((0, 0, 0)))
    n = 24
    for s in (-1.1, 1.1):
        pts = [Vector((math.cos(2 * math.pi * k / 48) * R, s, hub + math.sin(2 * math.pi * k / 48) * R)) for k in range(49)]
        for p, q in zip(pts, pts[1:]):
            m.beam("t_white", p, q, 0.35)
        for k in range(n):
            a = 2 * math.pi * k / n
            m.beam("t_white", (0, s, hub), (math.cos(a) * R, s, hub + math.sin(a) * R), 0.14)
    for k in range(n // 2):                                               # gondolas hang under the rim
        a = 2 * math.pi * k / (n // 2)
        x, z = math.cos(a) * R, hub + math.sin(a) * R
        m.beam("t_iron", (x, 0, z), (x, 0, z - 1.6), 0.08)
        col = ("t_red", "t_blue", "g_gold", "t_green")[k % 4]
        m.cyl(col, (x, 0, z - 3.6), 1.15, 2.2, sides=10, rot=Matrix())
        m.cyl("t_glass", (x, 0, z - 3.1), 1.18, 1.0, sides=10)
        m.cyl(col, (x, 0, z - 1.4), 1.25, 0.5, sides=10, r1=0.3)
    # ticket hall you walk into (B760), with a door out to the boarding deck under the wheel
    fx0, fx1, fy0, fy1 = hall(m, "LM_FerrisWheel", 10.0, 4.0, 0.4, 3.0, [(0.0, 1.8, 2.4)], outer="c_fac_glass", inner="c_fac_glass",
         floor="t_floor_check", ceil="t_ceiling", T=0.15, cy=-10.0, top=0.2, base="c_pave", back=[(2.5, 1.6, 2.4)],
         lamps=[(0, -10, 2.6), (0, -3, 3.0)])
    tile_floor(m, fx0, fx1, fy0, fy1, 0.42, step=0.8, mat="t_plaster", grout="t_iron")   # terrazzo, not a checkerboard
    m.box("t_red", (0, -10, 3.8), (10.6, 4.6, 0.4))
    desk(m, -3.0, -9.2, 0.4, w=2.6, d=0.6, h=1.0, mat="t_red", top="t_white", screens=1)
    for k in range(3):
        picture(m, -4.6, -11.2 + k * 1.1, 2.0, 0.8, 1.0, axis='y', mat="t_sign", sgn=1)
    m.box("t_wood", (0, -4.0, 0.55), (8.0, 4.0, 0.3))                     # boarding deck under the lowest gondola
    for x in (-3.8, 3.8):
        m.box("t_iron", (x, -4.0, 1.4), (0.05, 4.0, 1.0))
    for k in (0, 1, 3, 4):                                                # queue rails; the middle lane is the
        m.box("t_iron", (-4 + k * 2, -13.5, 1.2), (0.06, 4.0, 0.06))       # way to the door (B1452: a rail split it)
    # realism pass: a "TICKETS" board, a height chart for children, a queue line to the back door, a photo booth
    # counter with prints, a bench and a plant
    m.box("t_red", (-3.0, -8.24, 2.7), (2.4, 0.04, 0.4))
    text(m, "TICKETS", -3.0, -8.27, 2.7, 0.22, "t_white", depth=0.01)
    m.box("t_white", (-1.2, -8.24, 1.4), (0.3, 0.03, 1.6))
    for q in range(8):
        m.box(("t_red", "g_gold")[q % 2], (-1.2, -8.27, 0.7 + q * 0.2), (0.25, 0.01, 0.02))
    for k in range(4):
        m.cyl("g_gold", (1.0 + k * 0.6, -10.6, 0.4), 0.03, 0.95, sides=6)
    m.beam("t_red", (1.0, -10.6, 1.25), (2.8, -10.6, 1.25), 0.04)
    m.box("t_wood", (3.8, -11.3, 0.9), (1.4, 0.5, 1.0))
    for q in range(5):
        m.box("t_white", (3.3 + q * 0.25, -11.3, 1.53), (0.2, 0.02, 0.26), rot=(math.radians(-15), 0, 0))
    m.box("t_wood", (-1.5, -11.6, 0.85), (1.6, 0.4, 0.06))
    plant(m, 4.4, -8.7, 0.4, 0.9)
    return 40.0, 30.0, hub + R + 1.5


def arena_inside(m, name, ax, ay, z):
    """Inside the Sports Center arena: a foyer with a snack bar, a basketball court ringed by stands, a scoreboard,
    and two locker rooms at the back."""
    FY = ay - 21.0                                                        # foyer wall
    wall_x(m, "t_wall_butter", FY, ax - 12.0, ax + 12.0, z, z + 4.5, 0.3, [(ax - 6.0, 3.0, 3.2), (ax + 6.0, 3.0, 3.2)])
    for sd in (-1, 1):                                                    # foyer side walls, inside the drum
        wall_y(m, "t_wall_butter", ax + sd * 12.0, ay - 26.5, FY, z, z + 4.5, 0.3)
    m.box("t_plaster", (ax, (FY + ay - 27.0) / 2, z + 0.01), (22.0, FY - ay + 27.0, 0.02))
    tile_floor(m, ax - 11.0, ax + 11.0, ay - 27.0, FY, z + 0.02, step=1.2)              # stone slabs, not a checkerboard
    m.box("t_wood", (ax + 11.4, ay - 23.8, z + 0.55), (0.8, 4.0, 1.1))      # snack bar on the right wall
    m.box("t_red", (ax + 11.82, ay - 23.8, z + 2.6), (0.06, 4.0, 1.0))
    m.box("t_iron", (ax + 11.6, ay - 22.6, z + 1.4), (0.5, 0.8, 0.6))
    desk(m, ax - 8.5, ay - 25.5, z, w=3.0, d=0.8, h=1.1, mat="t_blue", top="t_white", screens=2)   # tickets
    for x in (-3.0, 3.0):
        slab_bench(m, ax + x, ay - 25.0, z, 2.4)
    # the court: maple floor, lines, two hoops
    m.box("t_wood", (ax, ay + 1.0, z + 0.03), (30.0, 17.0, 0.06))
    for x in (-14.0, 0.0, 14.0):
        m.box("t_white", (ax + x, ay + 1.0, z + 0.065), (0.06, 15.0, 0.01))
    for yy in (-7.5, 7.5):
        m.box("t_white", (ax, ay + 1.0 + yy, z + 0.065), (28.0, 0.06, 0.01))
    m.cyl("t_white", (ax, ay + 1.0, z + 0.06), 1.8, 0.01, sides=24)
    m.cyl("t_wood", (ax, ay + 1.0, z + 0.062), 1.74, 0.01, sides=24)
    for sd in (-1, 1):
        hx = ax + sd * 13.4
        m.box("t_iron", (hx + sd * 1.4, ay + 1.0, z + 1.8), (0.3, 0.3, 3.6))
        m.beam("t_iron", (hx + sd * 1.4, ay + 1.0, z + 3.6), (hx + sd * 0.2, ay + 1.0, z + 3.4), 0.12)
        # B1390 (Unity still: a black board and bare lines): a clear backboard in a white frame with the shooter's
        # square, a ring with a net, and painted keys, free-throw circles and three-point arcs on the maple
        m.box("t_white", (hx + sd * 0.15, ay + 1.0, z + 3.4), (0.05, 1.86, 1.11))
        m.box("t_pane", (hx + sd * 0.12, ay + 1.0, z + 3.4), (0.02, 1.76, 1.01))
        for e in (-1, 1):
            m.box("t_white", (hx + sd * 0.1, ay + 1.0 + e * 0.29, z + 3.25), (0.02, 0.05, 0.45))
        m.box("t_white", (hx + sd * 0.1, ay + 1.0, z + 3.45), (0.02, 0.63, 0.05))
        m.box("t_white", (hx + sd * 0.1, ay + 1.0, z + 3.05), (0.02, 0.63, 0.05))
        for q in range(16):                                              # an open orange ring
            a_ = 2 * math.pi * q / 16
            m.box("g_orange", (hx - sd * 0.25 + 0.22 * math.cos(a_), ay + 1.0 + 0.22 * math.sin(a_), z + 3.05),
                  (0.03, 0.095, 0.03), rot=(0, 0, a_))
        for q in range(10):                                                # the net
            a_ = 2 * math.pi * q / 10
            rod(m, "t_white", (hx - sd * 0.25 + 0.22 * math.cos(a_), ay + 1.0 + 0.22 * math.sin(a_), z + 3.05),
                (hx - sd * 0.25 + 0.13 * math.cos(a_ + 0.5), ay + 1.0 + 0.13 * math.sin(a_ + 0.5), z + 2.65), 0.008, 0.008, sides=4)
        m.box("t_iron", (hx + sd * 1.4, ay + 1.0, z + 0.25), (1.2, 1.4, 0.5))    # padded stanchion base
        m.box("t_blue", (hx + sd * 1.4, ay + 1.0, z + 0.52), (1.24, 1.44, 0.06))
        kx = ax + sd * 14.0 - sd * 5.8                                   # the key: painted lane to the free-throw line
        m.box("t_red", (ax + sd * (14.0 - 5.8 / 2), ay + 1.0, z + 0.066), (5.8, 4.9, 0.008))
        m.box("t_white", (kx, ay + 1.0, z + 0.068), (0.06, 4.9, 0.008))
        for e in (-1, 1):
            m.box("t_white", (ax + sd * (14.0 - 5.8 / 2), ay + 1.0 + e * 2.45, z + 0.068), (5.8, 0.06, 0.008))
        for q in range(24):                                              # free-throw circle and three-point arc
            a_ = math.pi * (q + 0.5) / 24 - math.pi / 2
            m.box("t_white", (kx - sd * 1.8 * math.cos(a_), ay + 1.0 + 1.8 * math.sin(a_), z + 0.068),
                  (0.06, 0.25, 0.008), rot=(0, 0, -sd * a_))
        for q in range(36):
            a_ = math.pi * (q + 0.5) / 36 - math.pi / 2
            px_, py_ = ax + sd * 12.6 - sd * 6.75 * math.cos(a_), 6.75 * math.sin(a_)
            if abs(py_) < 6.6:
                m.box("t_white", (px_, ay + 1.0 + py_, z + 0.068), (0.06, 0.62, 0.008), rot=(0, 0, -sd * a_))
        m.box("t_red", (hx + sd * 2.2, ay + 1.0, z + 0.5), (0.6, 6.0, 1.0))      # padded wall
    # stands down both long sides and the far end
    for sd in (-1, 1):
        for r in range(8):
            yy = ay + 1.0 + sd * (10.0 + r * 0.85)
            m.box("c_concrete", (ax, yy, z + (r + 1) * 0.22), (30.0, 0.85, (r + 1) * 0.44))
            for q in range(25):          # folding seats: a pan on a stem with a back (Unity stills: solid blocks)
                sm = ("t_blue", "t_white")[(r + q) % 7 == 0]
                sx_, top = ax - 14.4 + q * 1.2, z + (r + 1) * 0.44
                m.box("t_iron", (sx_, yy + sd * 0.05, top + 0.2), (0.06, 0.06, 0.4))
                m.box(sm, (sx_, yy - sd * 0.02, top + 0.42), (0.5, 0.42, 0.07))
                seat_at(sx_, yy - sd * 0.02, top + 0.455, 0.0, -sd, 0.5, 0.42, 0.455)             # B1444
                m.box(sm, (sx_, yy + sd * 0.22, top + 0.68), (0.5, 0.06, 0.5))
    for r in range(6):
        xx = ax + 17.5 + r * 0.85
        m.box("c_concrete", (xx, ay + 1.0, z + (r + 1) * 0.22), (0.85, 16.0, (r + 1) * 0.44))
    m.box("g_black", (ax, ay + 1.0, z + 10.5), (4.0, 4.0, 2.4))            # hanging scoreboard
    for sd in (-1, 1):
        m.box("lamp_bulb", (ax + sd * 2.01, ay + 1.0, z + 10.5), (0.02, 2.4, 0.8))
        m.box("lamp_bulb", (ax, ay + 1.0 + sd * 2.01, z + 10.5), (2.4, 0.02, 0.8))
    m.box("t_iron", (ax, ay + 1.0, z + 12.6), (0.1, 0.1, 1.8))
    # locker rooms at the back, behind a wall with two doors
    LY = ay + 21.0
    wall_x(m, "t_wall_gray", LY, ax - 16.0, ax + 16.0, z, z + 4.0, 0.3, [(ax - 8.0, 1.8, 2.6), (ax + 8.0, 1.8, 2.6)])
    wall_y(m, "t_wall_gray", ax, LY, ay + 28.5, z, z + 4.0, 0.3)
    for sd in (-1, 1):
        wall_y(m, "t_wall_gray", ax + sd * 16.0, LY, ay + 23.6, z, z + 4.0, 0.3)
        for k in range(10):
            m.box(("t_blue", "t_red")[sd > 0], (ax + sd * (2.0 + k * 1.0), ay + 26.6, z + 1.0), (0.9, 0.5, 2.0))
        slab_bench(m, ax + sd * 7.0, LY + 2.6, z, 8.0)
    # realism pass: score digits, banners of past wins, rows of high lights, team benches, ball racks, a trophy
    # case in the lobby and the team's horse-head logo in the centre circle
    text(m, "HOME", ax, ay + 1.0 - 2.03, z + 10.75, 0.32, "g_orange", depth=0.01)
    text(m, "GUEST", ax, ay + 1.0 - 2.03, z + 10.25, 0.32, "g_orange", depth=0.01)
    for k in range(6):
        bx = ax - 12.5 + k * 5.0
        m.box(("t_blue", "t_red", "g_gold")[k % 3], (bx, ay + 1.0 + 16.5, z + 8.5), (1.6, 0.04, 2.6))
        m.box("t_white", (bx, ay + 1.0 + 16.47, z + 8.9), (1.0, 0.02, 0.5))
        m.beam("t_iron", (bx - 0.8, ay + 17.5, z + 9.8), (bx + 0.8, ay + 17.5, z + 9.8), 0.03)
    for r in range(3):
        for c in range(5):
            m.box("lamp_bulb", (ax - 12.0 + c * 6.0, ay + 1.0 - 6.0 + r * 6.0, z + 12.9), (1.4, 0.5, 0.05))
    for sd in (-1, 1):
        slab_bench(m, ax + sd * 5.0, ay + 1.0 - 8.6, z, 5.0, d=0.45, mat="t_blue" if sd < 0 else "t_red", fy=1)
        for q in range(5):
            m.cyl("t_white", (ax + sd * 5.0 - 2.0 + q, ay + 1.0 - 8.4, z + 0.5), 0.05, 0.22, sides=8)
        m.box("t_iron", (ax + sd * 9.5, ay + 1.0 - 8.8, z + 0.5), (1.2, 0.5, 1.0))
        for q in range(4):
            m.cyl("g_orange", (ax + sd * 9.5 - 0.42 + q * 0.28, ay + 1.0 - 8.8, z + 1.14), 0.12, 0.24, sides=10, r1=0.12)
    m.box("t_wood", (ax - 4.0, ay - 26.4, z + 0.45), (3.0, 0.6, 0.9))         # trophy case
    m.box("t_pane", (ax - 4.0, ay - 26.4, z + 1.55), (3.0, 0.6, 1.3))       # clear (t_glass shows near black in Unity)
    for q in range(5):
        m.cyl("g_gold", (ax - 5.2 + q * 0.6, ay - 26.4, z + 0.9), 0.12, 0.35 + 0.1 * (q % 2), sides=10, r1=0.06)
        m.cyl("g_gold", (ax - 5.2 + q * 0.6, ay - 26.4, z + 1.25 + 0.1 * (q % 2)), 0.15, 0.12, sides=10, r1=0.18)
    m.cyl("t_blue", (ax, ay + 1.0, z + 0.063), 1.2, 0.006, sides=20)
    m.box("g_gold", (ax, ay + 1.0, z + 0.07), (0.5, 1.3, 0.004), rot=(0, 0, 0.4))
    # warm the foyer and the drum (Unity stills showed bare gray): a team-blue dado and a lit ring under the roof
    for k in range(36):
        if k == 27:
            continue
        a = 2 * math.pi * k / 36
        m.box("t_blue", (ax + math.cos(a) * 29.42, ay + math.sin(a) * 29.42, z + 1.25), (0.05, 5.2, 2.5), rot=(0, 0, a))
        m.box("t_white", (ax + math.cos(a) * 29.41, ay + math.sin(a) * 29.41, z + 2.55), (0.05, 5.2, 0.12), rot=(0, 0, a))
        m.box("lamp_bulb", (ax + math.cos(a) * 29.3, ay + math.sin(a) * 29.3, z + 13.2), (0.1, 4.4, 0.25), rot=(0, 0, a))
        m.box("g_black", (ax + math.cos(a) * 29.36, ay + math.sin(a) * 29.36, z + 4.6), (0.08, 5.2, 0.9), rot=(0, 0, a))     # ribbon board
        m.box(("t_blue", "t_red", "g_orange")[k % 3], (ax + math.cos(a) * 29.31, ay + math.sin(a) * 29.31, z + 4.6), (0.02, 3.6, 0.5), rot=(0, 0, a))
    # B1283: the bare tan wall over the ribbon board (Unity still run 51701679494) gets cream pilasters between the
    # bays, a white rail under the windows and the team's championship banners: cloth in team colors with a white
    # band, a gold star and a fringe, hung from rods on brackets
    for k in range(36):
        a = 2 * math.pi * (k + 0.5) / 36
        if 25 <= k <= 28:
            continue
        m.box("t_trim", (ax + math.cos(a) * 29.36, ay + math.sin(a) * 29.36, z + 7.6), (0.08, 0.35, 5.0), rot=(0, 0, a))
    for k in range(36):
        if k == 27:
            continue
        a = 2 * math.pi * k / 36
        m.box("t_white", (ax + math.cos(a) * 29.34, ay + math.sin(a) * 29.34, z + 9.9), (0.1, 5.2, 0.14), rot=(0, 0, a))
    for k in range(36):
        if k % 2 or 23 <= k <= 31:                                    # every other bay, none over the doorway side
            continue
        a = 2 * math.pi * k / 36
        def at(r):
            return (ax + math.cos(a) * r, ay + math.sin(a) * r)
        col = ("t_blue", "t_red", "t_green")[(k // 2) % 3]
        m.box(col, (*at(29.2), z + 7.3), (0.04, 1.7, 2.8), rot=(0, 0, a))
        m.box("t_white", (*at(29.17), z + 7.9), (0.02, 1.7, 0.3), rot=(0, 0, a))
        m.box("g_gold", (*at(29.17), z + 7.0), (0.02, 0.5, 0.5), rot=(0, 0, a + 0.0))
        m.box("g_gold", (*at(29.16), z + 7.0), (0.02, 0.36, 0.36), rot=(math.pi / 4, 0, a))   # star points
        m.box("g_gold", (*at(29.18), z + 5.88), (0.02, 1.7, 0.06), rot=(0, 0, a))             # fringe
        m.box("t_iron", (*at(29.15), z + 8.75), (0.06, 2.0, 0.05), rot=(0, 0, a))              # hanging rod
    # a real arena roof: steel trusses radiating to a central ring over the scoreboard, a catwalk, a band of high
    # windows round the drum and acoustic panels between the trusses (Unity stills: a flat dark lid over bare walls)
    for k in range(12):
        a = 2 * math.pi * (k + 0.25) / 12
        ca, sa = math.cos(a), math.sin(a)
        p_in = (ax + ca * 3.0, ay + sa * 3.0)
        p_out = (ax + ca * 29.2, ay + sa * 29.2)
        m.beam("t_iron", (p_in[0], p_in[1], z + 13.4), (p_out[0], p_out[1], z + 13.4), 0.14)            # top chord
        m.beam("t_iron", (p_in[0], p_in[1], z + 12.4), (p_out[0], p_out[1], z + 11.6), 0.1)             # bottom chord
        for q in range(7):                                                                         # web
            f0, f1 = q / 7, (q + 1) / 7
            pa = (p_in[0] + (p_out[0] - p_in[0]) * f0, p_in[1] + (p_out[1] - p_in[1]) * f0)
            pb = (p_in[0] + (p_out[0] - p_in[0]) * f1, p_in[1] + (p_out[1] - p_in[1]) * f1)
            m.beam("t_iron", (pa[0], pa[1], z + 12.4 - 0.8 * f0), (pb[0], pb[1], z + 13.4), 0.05)
        ab = 2 * math.pi * (k + 0.75) / 12                                                         # acoustic panels
        m.box("t_white", (ax + math.cos(ab) * 18.0, ay + math.sin(ab) * 18.0, z + 13.3), (5.5, 2.2, 0.08), rot=(0, 0, ab))
    m.cyl("t_iron", (ax, ay + 0.0, z + 12.3), 3.2, 1.2, sides=24)                                 # the centre ring
    for k in range(36):
        a = 2 * math.pi * k / 36
        m.box("t_iron", (ax + math.cos(a) * 12.6, ay + math.sin(a) * 12.6, z + 11.1), (0.9, 2.25, 0.08), rot=(0, 0, a))   # catwalk
        m.box("t_iron", (ax + math.cos(a) * 12.1, ay + math.sin(a) * 12.1, z + 11.55), (0.05, 2.15, 0.05), rot=(0, 0, a))
        m.box("t_iron", (ax + math.cos(a) * 13.1, ay + math.sin(a) * 13.1, z + 11.55), (0.05, 2.25, 0.05), rot=(0, 0, a))
        if k != 27:
            m.box("lamp_glass", (ax + math.cos(a) * 29.4, ay + math.sin(a) * 29.4, z + 9.6), (0.06, 3.6, 1.6), rot=(0, 0, a))
            m.box("t_white", (ax + math.cos(a) * 29.36, ay + math.sin(a) * 29.36, z + 8.7), (0.12, 5.2, 0.15), rot=(0, 0, a))
    for sd in (-1, 1):
        if sd < 0:
            m.box("t_blue", (ax - 11.83, ay - 23.8, z + 0.6), (0.04, 5.0, 1.2))
    LAMPS.setdefault(name, []).extend([(ax - 8, ay + 1, 10.0), (ax + 8, ay + 1, 10.0), (ax, ay - 25.0, 3.6)])
    LAMPS[name + ":floor"] = z


@landmark("LM_SportsCenter", "Sports Center")
def sports_center(m):
    """2 x 2 blocks: an indoor arena, an outdoor running track around a football pitch, and tennis courts."""
    quick_mesh(m)
    m.box("c_pave", (0, 0, 0.15), (126.0, 126.0, 0.3))
    # arena: oval drum with a shallow domed roof, on the north half
    ax, ay = -22.0, 30.0
    rings = [(Vector((ax, ay, 0.3)), 1.0)]
    # the drum is a ring of wall panels with the doorway open at the front (B760: you walk into the arena)
    for k in range(36):
        a = 2 * math.pi * k / 36
        cx_, cy_ = ax + math.cos(a) * 29.75, ay + math.sin(a) * 29.75
        if k == 27:                                                       # the front (-y): a 4.3 m high doorway
            m.box("c_fac_concrete", (cx_, cy_, 0.3 + 4.3 + (14.0 - 4.3) / 2), (0.5, 5.3, 14.0 - 4.3), rot=(0, 0, a))
            for sd in (-1, 1):
                m.box("c_fac_concrete", (cx_ + sd * 2.35, cy_, 0.3 + 2.15), (0.5, 0.6, 4.3), rot=(0, 0, a))
            continue
        m.box("c_fac_concrete", (cx_, cy_, 0.3 + 7.0), (0.5, 5.3, 14.0), rot=(0, 0, a))
        m.box("t_wall_butter", (ax + math.cos(a) * 29.47, ay + math.sin(a) * 29.47, 0.3 + 6.85), (0.06, 5.25, 13.7), rot=(0, 0, a))
    m.cyl("t_ceiling", (ax, ay, 14.0), 29.6, 0.3, sides=36)
    for k in range(36):                                                   # B1557: a stone foot, slim fins, glass between them and a cornice
        a = 2 * math.pi * (k + 0.5) / 36
        ca, sa = math.cos(a), math.sin(a)
        m.box("t_white", (ax + ca * 30.35, ay + sa * 30.35, 7.4), (0.8, 0.32, 14.2), rot=(0, 0, a))
        m.box("t_ashlar", (ax + ca * 30.4, ay + sa * 30.4, 0.85), (1.1, 0.7, 1.1), rot=(0, 0, a))
        a = 2 * math.pi * k / 36
        ca, sa = math.cos(a), math.sin(a)
        for z_, h_, r_ in ((14.3, 0.7, 30.55), (9.4, 0.3, 30.25), (5.0, 0.3, 30.25)):
            m.box("t_white", (ax + ca * r_, ay + sa * r_, z_), (0.9 if h_ > 0.5 else 0.5, 5.42, h_), rot=(0, 0, a))
        if k in (26, 27, 28):
            continue
        m.box("t_ashlar", (ax + ca * 30.1, ay + sa * 30.1, 0.75), (0.5, 5.2, 0.9), rot=(0, 0, a))
        m.box("t_glass", (ax + ca * 30.06, ay + sa * 30.06, 3.05), (0.16, 4.7, 3.6), rot=(0, 0, a))
        for u in (-1.2, 1.2):
            m.box("t_white", (ax + ca * 30.12 - sa * u, ay + sa * 30.12 + ca * u, 3.05), (0.18, 0.1, 3.6), rot=(0, 0, a))
        if k % 2 == 0:                                                    # tall sport banners on every other bay
            m.box(("t_blue", "t_red", "t_green")[k // 2 % 3], (ax + ca * 30.22, ay + sa * 30.22, 9.5), (0.1, 3.0, 7.6), rot=(0, 0, a))
            m.box("t_white", (ax + ca * 30.25, ay + sa * 30.25, 6.6), (0.1, 3.0, 0.3), rot=(0, 0, a))
            m.cyl(("g_orange", "t_white", "g_gold")[k // 2 % 3], (ax + ca * 30.2, ay + sa * 30.2, 10.6), 1.05, 0.12, sides=32, rot=Matrix.Rotation(a, 4, 'Z') @ RY(90))
            for u in (-0.42, 0.42):
                m.box("t_iron", (ax + ca * 30.3 - sa * u, ay + sa * 30.3 + ca * u, 10.6), (0.06, 0.05, 1.9), rot=(0, 0, a))
            m.box("t_iron", (ax + ca * 30.3, ay + sa * 30.3, 10.6), (0.06, 2.08, 0.05), rot=(0, 0, a))
    arena_inside(m, "LM_SportsCenter", ax, ay, 0.3)
    dome(m, (ax, ay, 14.3), 30.0, h=7.0, mat="t_white", sides=36, lantern=False)
    m.box("t_white", (ax, ay - 32.0, 5.0), (16.0, 6.0, 0.4))              # entrance canopy
    m.box("t_blue", (ax, ay - 35.05, 6.2), (16.0, 0.12, 1.8))
    text(m, "SPORTS CENTER", ax, ay - 35.12, 6.2, 0.9, "t_white")
    for x in (-7.5, 7.5):
        m.cyl("t_white", (ax + x, ay - 34.6, 0.3), 0.2, 4.7, sides=10)
    # outdoor track and pitch on the south-east: six clay lanes with white lines round a mown pitch (B1557)
    tx, ty = 22.0, -26.0
    def oval(R_, S=10.0, n=20):                                            # two half circles joined by straights
        return [(tx + S + R_ * math.cos(math.pi * (k / n - 0.5)), ty + R_ * math.sin(math.pi * (k / n - 0.5))) for k in range(n + 1)] + \
               [(tx - S + R_ * math.cos(math.pi * (k / n + 0.5)), ty + R_ * math.sin(math.pi * (k / n + 0.5))) for k in range(n + 1)]
    def ring(mat, ra, rb, z):
        A, B = oval(ra), oval(rb)
        sl = m.slot(mat)
        for k in range(len(A)):
            q = (k + 1) % len(A)
            f = m.bm.faces.new([m.bm.verts.new((*p, z)) for p in (A[k], B[k], B[q], A[q])])
            f.material_index = sl
            f.normal_update()
            if f.normal.z < 0:
                f.normal_flip()
    ring("g_clay", 23.4, 30.6, 0.33)
    for k in range(7):
        ring("t_white", 23.4 + 1.2 * k - 0.04, 23.4 + 1.2 * k + 0.04, 0.336)
    fld = oval(23.36)
    f = m.bm.faces.new([m.bm.verts.new((*p, 0.33)) for p in fld])
    f.material_index = m.slot("t_lawn")
    f.normal_update()
    for k in range(5):                                                    # mown stripes
        m.box("t_lawn_dark", (tx - 20 + k * 10, ty, 0.334), (5.0, 34.0, 0.006))
    L = lambda x, y, a, b: m.box("t_white", (tx + x, ty + y, 0.341), (a, b, 0.006))
    L(0, 0, 0.12, 34.0)
    for s in (-1, 1):
        L(0, s * 17.0, 50.12, 0.12); L(s * 25.0, 0, 0.12, 34.0)
        L(s * 17.0, 0, 0.12, 18.0); L(s * 21.0, 9.0, 8.0, 0.12); L(s * 21.0, -9.0, 8.0, 0.12)
        for q in (-1, 1):                                                 # goals with round posts and nets
            m.cyl("t_white", (tx + s * 25, ty + q * 3.0, 0.3), 0.06, 2.4, sides=12)
            m.beam("t_iron", (tx + s * 25, ty + q * 3.0, 2.7), (tx + s * 26.6, ty + q * 3.0, 0.32), 0.04)
        rod(m, "t_white", (tx + s * 25, ty - 3.0, 2.7), (tx + s * 25, ty + 3.0, 2.7), 0.06, sides=12)
        m.beam("t_iron", (tx + s * 26.6, ty - 3.0, 0.34), (tx + s * 26.6, ty + 3.0, 0.34), 0.04)
        for q in range(25):
            m.beam("t_white", (tx + s * 25, ty - 3.0 + q * 0.25, 2.7), (tx + s * 26.6, ty - 3.0 + q * 0.25, 0.34), 0.014)
        for q in range(1, 10):
            m.beam("t_white", (tx + s * (25 + 0.16 * q), ty - 3.0, 2.7 - 0.236 * q), (tx + s * (25 + 0.16 * q), ty + 3.0, 2.7 - 0.236 * q), 0.014)
    for k in range(40):
        a, b = 2 * math.pi * k / 40, 2 * math.pi * (k + 1) / 40
        m.beam("t_white", (tx + 4.5 * math.cos(a), ty + 4.5 * math.sin(a), 0.341), (tx + 4.5 * math.cos(b), ty + 4.5 * math.sin(b), 0.341), 0.12, 0.006)
    for s in (-1, 1):                                                     # a covered stand along each side, with seats to sit on
        Y = lambda v: ty + s * v
        for k in range(8):
            top = 0.75 + k * 0.42                                         # solid rows down to the ground
            m.box("c_concrete", (tx, Y(32.5 + k * 0.8), top / 2), (56.0, 0.8, top))
            for q in range(4):                                            # four blocks with stairs between them
                xm = tx - 21.0 + q * 14.0
                m.box(("t_blue", "t_red")[(q + k // 4) % 2], (xm, Y(32.62 + k * 0.8), top + 0.42), (12.4, 0.4, 0.06))
                m.box(("t_blue", "t_red")[(q + k // 4) % 2], (xm, Y(32.84 + k * 0.8), top + 0.66), (12.4, 0.05, 0.4))
                for u in range(7):
                    m.box("t_iron", (xm - 6.0 + 2.0 * u, Y(32.7 + k * 0.8), top + 0.24), (0.06, 0.34, 0.4))
                seats_along(xm - 6.0, Y(32.6 + k * 0.8), xm + 6.0, Y(32.6 + k * 0.8), top + 0.45, 0.0, -s, 0.42, 0.45, each=1.5)
        for e in (-1, 1):
            for k in range(8):                                            # stepped side walls
                m.box("t_ashlar", (tx + e * 28.15, Y(32.5 + k * 0.8), (1.7 + k * 0.42) / 2), (0.3, 0.8, 1.7 + k * 0.42))
        m.box("t_ashlar", (tx, Y(39.05), 2.9), (56.6, 0.3, 5.8))          # the back wall, panelled
        m.box("t_trim", (tx, Y(39.05), 5.85), (56.9, 0.5, 0.16))
        for q in range(8):
            m.box("t_trim", (tx - 28 + 8 * q, Y(39.25), 2.9), (0.5, 0.2, 5.6))
            if q < 7:
                m.box(("t_blue", "t_red")[q % 2], (tx - 24 + 8 * q, Y(39.24), 3.2), (4.4, 0.08, 2.6))
                m.box("t_white", (tx - 24 + 8 * q, Y(39.27), 2.3), (4.4, 0.08, 0.2))
                m.cyl(("t_white", "g_gold")[q % 2], (tx - 24 + 8 * q, Y(39.3), 3.5), 0.62, 0.06, sides=24, rot=RX(90))
            m.box("t_steel", (tx - 28 + 8 * q, Y(38.7), 5.0), (0.24, 0.24, 5.0 + 1.6))                       # posts and beams carry the roof
            m.beam("t_steel", (tx - 28 + 8 * q, Y(39.0), 8.05), (tx - 28 + 8 * q, Y(31.8), 7.05), 0.18, 0.3)
            m.beam("t_steel", (tx - 28 + 8 * q, Y(38.7), 6.2), (tx - 28 + 8 * q, Y(35.8), 7.5), 0.12)
        m.box("t_white", (tx, Y(35.4), 7.78), (57.0, 7.6, 0.14), rot=(s * math.atan2(1.0, 7.2), 0, 0))
        m.box("t_steel", (tx, Y(31.66), 7.24), (57.2, 0.12, 0.3))
        for q in range(29):                                               # a rail along the front row
            m.cyl("t_steel", (tx - 28 + 2 * q, Y(32.05), 0.3), 0.025, 1.05, sides=6)
        for z_ in (0.8, 1.35):
            m.beam("t_steel", (tx - 28, Y(32.05), z_), (tx + 28, Y(32.05), z_), 0.05)
    for (x, y) in ((tx - 37, ty - 29), (tx + 37, ty - 29), (tx - 37, ty + 26), (tx + 37, ty + 29)):   # floodlights: a mast and a rack of lamps
        m.cyl("t_ashlar", (x, y, 0.3), 0.8, 0.8, sides=16)
        m.cyl("t_steel", (x, y, 0.9), 0.34, 25.0, sides=14, r1=0.16)
        face = math.atan2(ty - y, tx - x) + math.pi / 2
        c_, s_ = math.cos(face), math.sin(face)
        for r_ in range(3):
            z_ = 24.4 + r_ * 0.9
            m.beam("t_iron", (x - 2.0 * c_, y - 2.0 * s_, z_), (x + 2.0 * c_, y + 2.0 * s_, z_), 0.1)
            for q in range(5):
                u = -1.7 + 0.85 * q
                lx, ly = x + u * c_ + 0.18 * s_, y + u * s_ - 0.18 * c_
                m.box("t_iron", (lx, ly, z_ + 0.32), (0.66, 0.24, 0.52), rot=(0, 0, face))
                m.box("lamp_panel", (lx + 0.13 * s_, ly - 0.13 * c_, z_ + 0.32), (0.58, 0.04, 0.44), rot=(0, 0, face))
        for u in (-1.2, 1.2):
            m.beam("t_iron", (x + u * c_, y + u * s_, 24.2), (x + u * c_, y + u * s_, 27.0), 0.08)
    # tennis courts on the south-west: full lines, a real net and wire fences you can see through
    for k in range(3):
        cx, cy = -46.0, -14.0 - k * 20.0
        m.box("t_green", (cx, cy, 0.32), (32.0, 18.0, 0.02))
        m.box("t_blue", (cx, cy, 0.33), (23.8, 11.0, 0.02))
        T_ = lambda x, y, a, b: m.box("t_white", (cx + x, cy + y, 0.342), (a, b, 0.006))
        for s in (-1, 1):
            T_(s * 11.85, 0, 0.1, 11.0); T_(0, s * 5.45, 23.8, 0.1); T_(0, s * 4.1, 23.8, 0.08); T_(s * 6.4, 0, 0.08, 8.2)
            m.cyl("t_green", (cx, cy + s * 6.0, 0.3), 0.06, 1.1, sides=10)
        T_(0, 0, 12.8, 0.08)
        m.box("t_white", (cx, cy, 1.3), (0.05, 12.0, 0.08))
        for q in range(61):
            m.box("t_iron", (cx, cy - 6.0 + 0.2 * q, 0.8), (0.012, 0.012, 0.92))
        for q in range(6):
            m.box("t_iron", (cx, cy, 0.38 + 0.16 * q), (0.012, 12.0, 0.012))
        slab_bench(m, cx - 3.0, cy + 7.6, 0.33, 2.2, fy=-1)
        slab_bench(m, cx + 3.0, cy + 7.6, 0.33, 2.2, fy=-1)
    for y in (-4.6, -24.0, -44.0, -63.4 + 0.9):
        for q in range(9):
            m.cyl("t_green", (-62.0 + 4 * q, y, 0.3), 0.05, 3.2, sides=8)
        for z_ in (0.4, 1.9, 3.45):
            m.beam("t_green", (-62.0, y, z_), (-30.0, y, z_), 0.045)
        for q in range(100):                                              # the wire, both slants
            u = -62.0 + 0.32 * q
            for e in (-1, 1):
                a, b = u, u + e * 3.05
                za, zb = 0.4, 3.45
                if b > -30.0: zb = za + (zb - za) * (-30.0 - a) / (b - a); b = -30.0
                if b < -62.0: zb = za + (zb - za) * (-62.0 - a) / (b - a); b = -62.0
                m.beam("t_steel", (a, y, za), (b, y, zb), 0.012)
    # lawns, trees and benches in the corners, along the arena's walk and by the street
    for x, y, a, b in ((-13.4, -30.0, 6.4, 52.0), (45.0, 44.0, 32.0, 32.0), (-59.0, 30.0, 6.0, 58.0), (12.0, 57.0, 26.0, 8.0)):
        m.box("t_ashlar", (x, y, 0.36), (a, b, 0.14))
        m.box("t_lawn", (x, y, 0.38), (a - 0.5, b - 0.5, 0.14))
    for k, (x, y) in enumerate(((-13.4, -10.0), (-13.4, -23.0), (-13.4, -36.0), (-13.4, -49.0), (37.0, 36.0), (52.0, 34.0), (45.0, 46.0), (36.0, 55.0), (54.0, 54.0), (-59.0, 8.0), (-59.0, 22.0), (-59.0, 37.0), (-59.0, 52.0), (6.0, 57.0), (18.0, 57.0))):
        shade_tree(x, y, ("TreeA", "TreeC", "TreeB")[k % 3], 0.5 + 0.05 * (k % 3), 47.0 * k)
    benches(m, 32.0, 26.6, 0.3, 4, gap=5.0)
    for x, y in ((-29.0, -4.5), (-15.0, -4.5), (8.0, 9.0), (-26.0, -34.0), (-26.0, -58.0)):
        college_lamp(m, x, y, 0.3)
    return 126.0, 126.0, 21.5


def zoo_booth(m, bx, by, F=0.35):
    """B1276 (townsfolk thread: the booths were solid boxes): a hollow 3.4 x 3 m timber ticket booth on the paving
    (floor F), a ticket window with a counter and a glass screen toward the street (-y), a door at the back into the
    zoo, a stool and a till inside. The clerk stands at (bx, by - 0.6), facing -y."""
    T, W, D, H = 0.12, 3.4, 3.0, 3.0
    y0, y1 = by - D / 2, by + D / 2
    m.box("t_wood", (bx, by, F + 0.02), (W, D, 0.04))                       # floorboards
    for e in (-1, 1):
        m.box("t_wood", (bx + e * (W / 2 - T / 2), by, F + H / 2), (T, D, H))          # side walls
    # front wall with the window (x -0.8..0.8, z 1.1..2.25 above the floor)
    m.box("t_wood", (bx, y0 + T / 2, F + 0.55), (W, T, 1.1))
    m.box("t_wood", (bx, y0 + T / 2, F + 2.25 + (H - 2.25) / 2), (W, T, H - 2.25))
    for e in (-1, 1):
        m.box("t_wood", (bx + e * (0.8 + (W / 2 - 0.8) / 2), y0 + T / 2, F + 1.675), (W / 2 - 0.8, T, 1.15))
    m.box("t_trim", (bx, y0 - 0.12, F + 1.1), (1.9, 0.36, 0.05))            # counter shelf outside
    m.box("t_trim", (bx, y0 + 0.3, F + 1.05), (1.9, 0.5, 0.05))             # counter inside
    m.box("t_pane", (bx, y0 + T / 2, F + 1.85), (1.6, 0.02, 0.8))           # glass screen over the slot
    for e in (-1, 1):
        m.box("t_trim", (bx + e * 0.82, y0 - 0.01, F + 1.68), (0.06, 0.06, 1.2))
    m.box("t_trim", (bx, y0 - 0.01, F + 2.28), (1.7, 0.06, 0.06))
    m.box("t_green", (bx, y0 - 0.03, F + 2.65), (2.2, 0.04, 0.42))
    text(m, "TICKETS", bx, y0 - 0.06, F + 2.65, 0.24, "g_gold", depth=0.01)
    # back wall with a door (x +0.6..+1.5, 2.1 high) into the zoo
    m.box("t_wood", (bx - 0.55, y1 - T / 2, F + H / 2), (W - 1.1 - 0.0, T, H))
    m.box("t_wood", (bx + 1.05, y1 - T / 2, F + 2.1 + (H - 2.1) / 2), (0.9, T, H - 2.1))
    m.box("t_wood", (bx + 1.6, y1 - T / 2, F + H / 2), (0.2, T, H))
    m.box("t_wood", (bx, by, F + H + 0.04), (W, D, 0.08))                   # ceiling
    m.box("t_roof_green", (bx, by, F + H + 0.3), (4.0, 3.6, 0.45))
    m.cyl("t_wood", (bx - 0.3, y0 + 0.75, F), 0.2, 0.7, sides=10)           # a stool
    m.box("g_black", (bx + 0.45, y0 + 0.35, F + 1.15), (0.35, 0.3, 0.15))   # the till
    m.box("t_white", (bx - 0.5, y0 + 0.35, F + 1.09), (0.3, 0.2, 0.03))     # a roll of tickets
    m.box("lamp_bulb", (bx, by, F + H - 0.03), (0.4, 0.4, 0.03))


def annulus(m, mat, x, y, r0, r1, z0, z1, n=48):
    """A round curb or path ring of one piece: inner radius r0, outer r1, from z0 up to z1 (B1545)."""
    slot = m.slot(mat)
    ring = []
    for k in range(n):
        c, s = math.cos(2 * math.pi * k / n), math.sin(2 * math.pi * k / n)
        ring.append([m.bm.verts.new((x + r * c, y + r * s, z)) for r, z in ((r0, z0), (r1, z0), (r1, z1), (r0, z1))])
    for k in range(n):
        a, b = ring[k], ring[(k + 1) % n]
        for i in range(4):
            j = (i + 1) % 4
            f = m.bm.faces.new((a[i], b[i], b[j], a[j]))
            f.material_index = slot
            f.normal_update()


def pole_fence(m, x0, y0, x1, y1, z, h=1.45, mats=("t_wood_old", "t_wood")):
    """A round-pole paddock fence from (x0, y0) to (x1, y1): capped posts and three rails (B1545)."""
    L = math.hypot(x1 - x0, y1 - y0)
    n = max(1, round(L / 3.0))
    turn = Matrix.Rotation(math.atan2(y1 - y0, x1 - x0), 4, 'Z') @ RY(90)
    for k in range(n + 1):
        px, py = x0 + (x1 - x0) * k / n, y0 + (y1 - y0) * k / n
        m.cyl(mats[0], (px, py, z - 0.05), 0.1, h + 0.05, sides=10, r1=0.09)
        m.cyl(mats[0], (px, py, z + h), 0.09, 0.05, sides=10, r1=0.03)
    for zz in (0.45, 0.85, 1.25):
        m.cyl(mats[1], (x0, y0, z + zz), 0.055, L, sides=8, rot=turn)


def glass_ring(m, x, y, r, z, n, gaps=(), h=1.15):
    """A round viewing rail: steel posts, clear panes between them and a wooden hand rail; gaps lists the sides left
    out (B1545)."""
    P = [(x + r * math.cos(2 * math.pi * k / n), y + r * math.sin(2 * math.pi * k / n)) for k in range(n + 1)]
    for k in range(n):
        (ax, ay), (bx, by) = P[k], P[k + 1]
        m.cyl("t_steel", (ax, ay, z), 0.03, h, sides=8)
        if k in gaps:
            continue
        yaw = math.atan2(by - ay, bx - ax)
        L = math.hypot(bx - ax, by - ay)
        m.box("t_pane", ((ax + bx) / 2, (ay + by) / 2, z + 0.08 + (h - 0.16) / 2), (L - 0.12, 0.016, h - 0.16), rot=(0, 0, yaw))
        m.box("t_wood", ((ax + bx) / 2, (ay + by) / 2, z + h + 0.02), (L + 0.03, 0.09, 0.05), rot=(0, 0, yaw))


def zoo_board(m, x, y, z, word, yaw=0.0, w=2.6):
    """An enclosure's name board on two posts under a small roof, facing -y turned by yaw (B1545)."""
    c, s = math.cos(yaw), math.sin(yaw)
    def at(u, v):
        return (x + u * c - v * s, y + u * s + v * c)
    for q in (-1, 1):
        m.cyl("t_wood_old", (*at(q * (w / 2 + 0.06), 0), z - 0.03), 0.07, 2.25, sides=10)
    m.box("t_green", (*at(0, 0), z + 1.6), (w, 0.08, 0.72), rot=(0, 0, yaw))
    for zz in (1.21, 1.99):
        m.box("t_wood", (*at(0, 0), z + zz), (w + 0.02, 0.12, 0.07), rot=(0, 0, yaw))
    for q in (-1, 1):
        m.box("t_wood_old", (*at(0, q * 0.13), z + 2.28), (w + 0.5, 0.32, 0.04), rot=(q * math.radians(-24), 0, yaw))
    text(m, word, *at(0, -0.06), z + 1.6, 0.38, "t_white", depth=0.03, yaw=yaw)


def zoo_shed(m, x, y, z, w, d, word=None):
    """An open-fronted timber shelter for the animals, its open side toward -y: corner posts, plank walls, a pitched
    roof on rafters, and straw on the floor (B1545)."""
    h = 2.9
    m.box("t_wood_old", (x, y + d / 2, z + h / 2), (w, 0.12, h))
    for s in (-1, 1):
        m.box("t_wood_old", (x + s * w / 2, y, z + h / 2), (0.12, d, h))
    for k in range(4):
        px = x - w / 2 + 0.1 + (w - 0.2) * k / 3
        m.cyl("t_wood", (px, y - d / 2, z), 0.12, h, sides=10)
    m.box("t_wood", (x, y - d / 2, z + h + 0.1), (w + 0.5, 0.2, 0.2))
    m.box("t_wood", (x, y + d / 2, z + h + 0.1), (w + 0.5, 0.2, 0.2))
    rise, run = 1.3, d / 2 + 0.6
    tilt = math.atan2(rise, run)
    for s in (-1, 1):
        m.box("t_roof_brown", (x, y + s * run / 2, z + h + 0.2 + rise / 2), (w + 1.2, math.hypot(run, rise) + 0.1, 0.1), rot=(-s * tilt, 0, 0))
        for k in range(5):
            px = x - w / 2 + w * k / 4
            m.beam("t_wood", (px, y + s * (run - 0.1), z + h + 0.17), (px, y, z + h + 0.1 + rise), 0.09)
        sl = m.slot("t_wood_old")                                      # the gable boards
        px = x + s * w / 2
        for flip in (False, True):
            q = [(px + (0.02 if flip else -0.02), y + yy, z + zz) for yy, zz in ((-d / 2, h + 0.15), (d / 2, h + 0.15), (0, h + 0.12 + rise * 0.93))]
            f = m.bm.faces.new([m.bm.verts.new(p) for p in (q[::-1] if flip else q)])
            f.material_index = sl
    m.box("t_hay", (x, y, z + 0.02), (w - 0.2, d - 0.2, 0.05))
    if word:
        text(m, word, x, y - d / 2 - 0.12, z + h + 0.1, 0.16, "t_white", depth=0.02)


def leaves(m, x, y, z, ln, tiers, turn=0.0, cuts=0, wide=0.13):
    """Arching leaves from one point (B1545): tiers of (count, rise in degrees, length share). Each is a long blade folded
    along its rib that droops toward the tip; cuts > 0 notches its edges into that many leaflets a side, like a palm's."""
    for k, (n, rise, share) in enumerate(tiers):
        slot = m.slot(("g_leaf", "t_moss")[k % 2])
        for i in range(n):
            yaw = math.radians(360.0 * i / n + 23.0 * k + turn + 9 * math.sin(i * 2.4 + k))
            L = ln * share * (1 + 0.1 * math.sin(i * 1.7 + k))
            steps = cuts * 2 if cuts else 6
            c, s_ = math.cos(yaw), math.sin(yaw)
            r, h, a, da = 0.0, 0.0, math.radians(rise), math.radians(82.0 if cuts else 62.0) / steps
            rib, pts = [], []
            for q in range(steps + 1):
                t = q / steps
                w = wide * L * (math.sin(math.pi * min(1.0, 0.12 + 0.88 * t)) ** 0.6 if cuts else math.sin(math.pi * (0.1 + 0.9 * t)) ** 0.8)
                if cuts and q % 2 == 0:
                    w *= 0.38                                          # the notch between two leaflets
                if q == steps:
                    w = 0.004
                rib.append((r, h))
                pts.append(w)
                r, h, a = r + math.cos(a) * L / steps, h + math.sin(a) * L / steps, a - da
            for flip in (False, True):
                rows = []
                for (rr_, hh), w in zip(rib, pts):
                    o = -0.004 if flip else 0.0
                    back = 0.05 * L if cuts else 0.0                    # leaflets sweep toward the tip
                    rows.append([m.bm.verts.new((x + c * (rr_ + b) - s_ * u, y + s_ * (rr_ + b) + c * u, z + hh + d + o))
                                 for u, d, b in ((-w, -0.45 * w, back), (0, 0, 0), (w, -0.45 * w, back))])
                for a_, b_ in zip(rows, rows[1:]):
                    for e in (0, 1):
                        q4 = (a_[e], b_[e], b_[e + 1], a_[e + 1])
                        f = m.bm.faces.new(q4[::-1] if flip else q4)
                        f.material_index = slot
                        f.normal_update()


def palm_tree(m, x, y, z, h, s=2.6, turn=0.0):
    """A tropical palm: a ringed, slightly leaning trunk and a crown of long drooping leaves (B1545)."""
    n = 9
    top = (x + math.sin(turn) * 0.09 * h, y + math.cos(turn) * 0.09 * h)
    def at(t):
        return Vector((x + (top[0] - x) * t * t, y + (top[1] - y) * t * t, z + h * t))
    rod_ = [(at(k / n), 0.0 if k in (0, n) else 0.17 - 0.06 * k / n, 0.0 if k in (0, n) else 0.17 - 0.06 * k / n) for k in range(n + 1)]
    rod_[0] = (at(0) - Vector((0, 0, 0.12)), 0, 0)
    rod_.insert(1, (at(0), 0.24, 0.24))
    sweep(m, "t_wood_old", rod_, 10)
    leaves(m, *top, z + h - 0.06, s, ((7, 8, 0.95), (7, 34, 1.0), (5, 62, 0.8)), turn=math.degrees(turn), cuts=7, wide=0.16)


@landmark("LM_Zoo", "City Zoo")
def zoo(m):
    """2 x 2 blocks: an arched gate, tree-lined paths and five enclosures with their animals (B1545): zebras on the
    savanna, bison on the prairie, king penguins on a rock in a moat, a flamingo lagoon and a macaw aviary you can walk
    through, round a fountain; and the Reptile House at the back."""
    quick_mesh(m)
    import random
    rr = random.Random(1545)
    G = 0.3                                                              # the ground
    m.box("t_lawn", (0, 0, 0.15), (126.0, 126.0, 0.3))
    # paths, each a hair over the last so that none flicker where they cross
    m.box("c_pave", (0, -38.0, 0.32), (8.0, 50.0, 0.06))                  # main walk from the gate
    m.box("c_pave", (0, -10.0, 0.322), (112.0, 7.0, 0.06))                # cross walk
    m.cyl("c_pave", (0, -10.0, 0.3), 11.0, 0.056, sides=40)               # plaza with a fountain
    m.box("c_pave", (0, 5.0, 0.324), (5.0, 24.0, 0.06))                   # up to the Reptile House
    m.box("c_pave", (0, 8.2, 0.326), (112.0, 3.0, 0.06))                  # along the two big yards
    m.box("c_pave", (-34, -16.0, 0.318), (5.0, 7.0, 0.06))                # to the penguins
    annulus(m, "c_pave", -34, -36, 14.4, 18.0, 0.25, 0.352)
    m.box("c_pave", (22.0, -51.6, 0.318), (40.0, 4.0, 0.06))              # to the aviary's steps
    annulus(m, "c_pave", 16, -24.5, 6.9, 9.0, 0.25, 0.348)
    m.box("c_pave", (16, -14.6, 0.316), (4.0, 3.6, 0.06))
    # the gate: two stone piers, an iron arch with a sign board, ticket booths
    for s in (-1, 1):
        m.box("t_stone", (s * 6.0, -62.0, 4.0), (2.6, 2.6, 8.0))
        m.box("t_trim", (s * 6.0, -62.0, 8.1), (3.0, 3.0, 0.25))
        m.cyl("t_trim", (s * 6.0, -62.0, 8.22), 2.0, 0.55, sides=4, r1=0.5, rot=Matrix.Rotation(math.pi / 4, 4, 'Z'))
        ball(m, "t_trim", s * 6.0, -62.0, 9.05, 0.45)
        m.box("t_brick", (s * 18.55, -62.0, 2.0), (11.7, 1.0, 4.0))     # perimeter wall (stops at the booth, B1276)
        m.box("t_brick", (s * 43.7, -62.0, 2.0), (38.6, 1.0, 4.0))
        m.box("t_trim", (s * 37.85, -62.0, 4.06), (50.3, 1.2, 0.16))
        zoo_booth(m, s * 11.0, -61.0)                                   # B1276: hollow ticket booths a clerk stands in
    pts = [Vector((math.cos(math.pi * k / 24) * 6.0, -62.0, 8.4 + math.sin(math.pi * k / 24) * 3.6)) for k in range(25)]
    for p, q in zip(pts, pts[1:]):
        m.beam("t_iron", p, q, 0.24)
        m.beam("t_iron", p + (Vector((0, -62.0, 8.4)) - p) * 0.1, q + (Vector((0, -62.0, 8.4)) - q) * 0.1, 0.1)
    for p in pts[1:-1:2]:
        m.beam("t_iron", p, p + (Vector((0, -62.0, 8.4)) - p) * 0.1, 0.08)
    m.box("t_iron", (0, -62.0, 8.5), (11.0, 0.16, 0.16))
    m.box("t_green", (0, -62.3, 9.9), (8.4, 0.12, 1.9))
    for zz in (8.95, 10.85):
        m.box("g_gold", (0, -62.34, zz), (8.6, 0.12, 0.1))
    for s in (-1, 1):
        m.box("g_gold", (s * 4.25, -62.34, 9.9), (0.1, 0.12, 1.9))
        m.beam("t_iron", (s * 3.4, -62.2, 10.8), (s * 3.4, -62.0, 11.0), 0.08)
        m.beam("t_iron", (s * 3.4, -62.2, 8.9), (s * 3.4, -62.0, 8.5), 0.08)
    text(m, "CITY ZOO", 0, -62.38, 9.9, 1.2, "g_gold")
    for k in range(1, 15):                                                # wall piers with stone caps and posters
        for sgn in (-1, 1):
            x = sgn * (10.5 + k * 3.6)
            if abs(x) > 61:
                continue
            m.box("t_brick", (x, -62.45, 2.2), (0.7, 0.3, 4.4))
            m.box("t_trim", (x, -62.45, 4.45), (0.9, 0.5, 0.14))
            if k % 3 == 1:
                m.box(("g_orange", "t_blue", "t_green")[(k // 3) % 3], (x + sgn * 1.8, -62.56, 2.2), (2.0, 0.05, 2.6))
                m.box("t_trim", (x + sgn * 1.8, -62.54, 2.2), (2.2, 0.04, 2.8))
    for s in (-1, 1):                                                      # side walls of the zoo
        m.box("t_brick", (s * 62.0, 0, 1.5), (1.0, 123.0, 3.0))
        m.box("t_trim", (s * 62.0, 0, 3.06), (1.2, 123.0, 0.14))
    m.box("t_brick", (0, 62.0, 1.5), (125.0, 1.0, 3.0))
    m.box("t_trim", (0, 62.0, 3.06), (125.2, 1.2, 0.14))
    # the plaza fountain: a stone basin, a turned pedestal and two bowls spilling over
    fy = -10.0
    m.cyl("t_stone", (0, fy, 0.3), 3.75, 0.5, sides=40)
    annulus(m, "t_stone", 0, fy, 3.6, 4.0, 0.3, 0.95)
    annulus(m, "t_trim", 0, fy, 3.52, 4.12, 0.95, 1.05)
    m.cyl("t_water", (0, fy, 0.8), 3.6, 0.06, sides=40)
    for r, z in ((1.7, 1.75), (0.95, 2.75)):
        smooth_lathe(m, "t_trim", [((0, fy, z - 0.4), 0.2), ((0, fy, z - 0.25), r * 0.55), ((0, fy, z), r), ((0, fy, z + 0.1), r), ((0, fy, z + 0.1), r - 0.08),
                                   ((0, fy, z + 0.02), r - 0.1), ((0, fy, z + 0.01), 0.1)], sides=28)
        m.cyl("t_water", (0, fy, z + 0.03), r - 0.09, 0.04, sides=28)
        for k in range(16):                                               # water falling off the lip
            a = 2 * math.pi * k / 16
            lo = 0.86 if r > 1 else 1.79
            m.beam("t_pane", (math.cos(a) * (r + 0.01), fy + math.sin(a) * (r + 0.01), z + 0.09), (math.cos(a) * (r + 0.22), fy + math.sin(a) * (r + 0.22), lo), 0.12, 0.02)
    smooth_lathe(m, "t_trim", [((0, fy, 0.8), 0.45), ((0, fy, 0.95), 0.42), ((0, fy, 1.05), 0.26), ((0, fy, 1.4), 0.2), ((0, fy, 1.9), 0.18), ((0, fy, 2.4), 0.15),
                               ((0, fy, 2.9), 0.12), ((0, fy, 3.1), 0.16), ((0, fy, 3.25), 0.08), ((0, fy, 3.35), 0.01)], sides=18)
    for k in range(4):                                                    # flower beds in the corners of the plaza
        a = math.pi / 4 + k * math.pi / 2
        bx, by = math.cos(a) * 7.6, fy + math.sin(a) * 7.6
        annulus(m, "t_stone", bx, by, 1.05, 1.3, 0.3, 0.72, n=20)
        flower_bed(m, bx, by, 0.62, 1.06, seed=40 + k)
        m.cyl("g_soil", (bx, by, 0.3), 1.06, 0.32, sides=18)
    # savanna (north-west, x -56..-8, y 10..50): dry grass, a waterhole with a muddy rim, rocks, a shelter
    def yard(cx, cy, w, d):
        for s in (-1, 1):
            pole_fence(m, cx - w / 2, cy + s * d / 2, cx + w / 2, cy + s * d / 2, G)
            pole_fence(m, cx + s * w / 2, cy - d / 2, cx + s * w / 2, cy + d / 2, G)
    def blob(mat, x, y, r, z, seed, n=26, sq=0.8):                        # an uneven patch of ground, never a perfect disc
        q = random.Random(seed)
        ph = [q.uniform(0, 6.28) for _ in range(3)]
        vs = []
        for k in range(n):
            a = 2 * math.pi * k / n
            rad = r * (1 + 0.13 * math.sin(2 * a + ph[0]) + 0.08 * math.sin(3 * a + ph[1]) + 0.04 * math.sin(7 * a + ph[2]))
            vs.append(m.bm.verts.new((x + rad * math.cos(a), y + rad * sq * math.sin(a), z)))
        f = m.bm.faces.new(vs)
        f.material_index = m.slot(mat)
        f.normal_update()
    def tufts(x0, x1, y0, y1, z, n, skip, mat="t_dunegrass", hh=0.45):    # clumps of long grass
        for _ in range(n):
            x, y = rr.uniform(x0, x1), rr.uniform(y0, y1)
            if any(math.hypot(x - sx, y - sy) < sr for sx, sy, sr in skip):
                continue
            for q in range(5):
                a = rr.uniform(0, 6.28)
                m.cyl(mat, (x + math.cos(a) * 0.05, y + math.sin(a) * 0.05, z), 0.022, hh * rr.uniform(0.7, 1.2), sides=3, r1=0.004,
                      rot=Matrix.Rotation(a, 4, 'Z') @ RY(rr.uniform(8, 32)), cap=False)
    yard(-32, 30, 48, 40)
    m.box("t_savanna", (-32, 30, 0.31), (47.6, 39.6, 0.06))
    for k, (x, y, r) in enumerate(((-46, 20, 5.0), (-24, 28, 6.0), (-40, 34, 8.4), (-15, 42, 4.2))):
        blob("t_street_dirt", x, y, r, 0.342 + 0.001 * k, k + 5)
    blob("g_soil", -40, 34, 6.7, 0.348, 21)
    blob("t_water", -40, 34, 5.9, 0.353, 21)
    for x, y, r in ((-47.2, 35.5, 1.0), (-46.0, 37.4, 0.7), (-33.0, 38.6, 0.8), (-17, 17.5, 1.5), (-15.2, 18.6, 1.1), (-18.6, 18.9, 0.8), (-52, 46, 1.4), (-50.2, 46.8, 0.9)):
        boulder(m, x, y, 0.28, r, h=r * 0.95)
    m.cyl("t_wood_old", (-28.5, 21.0, 0.52), 0.26, 4.6, sides=10, r1=0.17, rot=Matrix.Rotation(0.5, 4, 'Z') @ RY(90))            # a fallen trunk
    zoo_shed(m, -21, 46.0, 0.34, 9.0, 4.6)
    tufts(-55, -9, 11, 49, 0.33, 210, ((-40, 34, 8.2), (-21, 46, 6.0), (-24, 28, 4)))
    for x, y, yaw in ((-30.0, 17.5, 60), (-34.5, 25.0, 200), (-22.5, 24.0, 285), (-46.5, 26.0, 130), (-27.0, 35.5, 20)):
        animal("Zebra", x, y, 0.34, yaw)
    for x, y, kd, s in ((-50, 17, "TreeB", 0.62), (-13, 33, "TreeA", 0.7), (-51, 41, "TreeC", 0.75), (-31, 46, "TreeB", 0.6)):
        shade_tree(x, y, kd, s, rr.uniform(0, 360))
    zoo_board(m, -20.0, 9.0 - 0.0, 0.35, "ZEBRAS")
    # prairie (north-east, x 8..56, y 10..50): bison, a pond, a hay rack and their barn
    yard(32, 30, 48, 40)
    m.box("t_savanna", (32, 30, 0.31), (47.6, 39.6, 0.06))
    for k, (x, y, r) in enumerate(((45, 32, 6.5), (24, 20, 5.0), (20, 36, 8.0))):
        blob("t_street_dirt", x, y, r, 0.342 + 0.001 * k, k + 11)
    blob("g_soil", 20, 36, 6.3, 0.348, 31)
    blob("t_water", 20, 36, 5.5, 0.353, 31)
    for x, y, r in ((12.6, 38.0, 0.9), (14.0, 40.2, 0.7), (27.4, 32.0, 0.8), (52.5, 14.0, 1.3), (51.0, 15.3, 0.8)):
        boulder(m, x, y, 0.28, r, h=r * 0.95)
    bx, by, bw, bd, bh = 45.0, 43.0, 14.0, 9.0, 4.6                       # the barn: stone footing, board walls, big doors
    m.box("t_stone", (bx, by, 0.55), (bw + 0.3, bd + 0.3, 0.6))
    m.box("t_wood_old", (bx, by, 0.3 + bh / 2), (bw, bd, bh))
    for k in range(int(bw / 0.7) + 1):
        for s in (-1, 1):
            m.box("t_wood", (bx - bw / 2 + k * bw / int(bw / 0.7), by + s * (bd / 2 + 0.03), 0.85 + (bh - 0.55) / 2), (0.08, 0.06, bh - 0.55))
    m.prism("t_wood_old", [(by - bd / 2, 0.3 + bh), (by + bd / 2, 0.3 + bh), (by, 0.3 + bh + 2.6)], 'x', bx - bw / 2, bx + bw / 2)
    run, rise = bd / 2 + 0.7, 2.6 * (bd / 2 + 0.7) / (bd / 2)
    for s in (-1, 1):
        m.box("t_roof_brown", (bx, by + s * run / 2, 0.3 + bh + 2.72 - rise / 2), (bw + 1.4, math.hypot(run, rise) + 0.12, 0.14), rot=(-s * math.atan2(rise, run), 0, 0))
    for s in (-1, 1):                                                      # sliding doors with crossed braces, on a rail
        dx, dy = bx + s * 1.55, by - bd / 2 - 0.1
        m.box("t_wood", (dx, dy, 0.42 + 1.7), (3.0, 0.08, 3.4))
        for a, b in (((-1.4, 0.55), (1.4, 3.7)), ((1.4, 0.55), (-1.4, 3.7))):
            m.beam("t_trim", (dx + a[0], dy - 0.06, a[1]), (dx + b[0], dy - 0.06, b[1]), 0.14, 0.04)
        for zz in (0.5, 3.75):
            m.box("t_trim", (dx, dy - 0.06, zz), (3.0, 0.05, 0.16))
        for q in (-1, 1):
            m.box("t_trim", (dx + q * 1.43, dy - 0.06, 2.12), (0.14, 0.05, 3.4))
        m.box("t_trim", (bx + s * 5.2, by - bd / 2 - 0.07, 2.6), (1.3, 0.08, 1.2))                      # windows
        m.box("t_glass", (bx + s * 5.2, by - bd / 2 - 0.12, 2.6), (1.08, 0.04, 0.98))
        m.box("t_trim", (bx + s * 5.2, by - bd / 2 - 0.15, 2.6), (0.06, 0.03, 0.98))
    m.box("t_iron", (bx, by - bd / 2 - 0.12, 3.95), (9.4, 0.1, 0.1))
    hx, hy = 33.5, 25.5                                                    # hay rack and a water trough
    for s in (-1, 1):
        m.box("t_wood", (hx + s * 1.5, hy, 0.34 + 0.8), (0.12, 0.12, 1.6))
        m.beam("t_wood", (hx - 1.5, hy + s * 0.6, 1.75), (hx + 1.5, hy + s * 0.6, 1.75), 0.08)
        for k in range(9):
            m.beam("t_wood", (hx - 1.4 + k * 0.35, hy + s * 0.6, 1.75), (hx - 1.4 + k * 0.35, hy, 0.85), 0.045)
        m.beam("t_wood", (hx + s * 1.5, hy - 0.6, 1.75), (hx + s * 1.5, hy + 0.6, 1.75), 0.08)
    m.prism("t_hay", [(hy - 0.48, 1.7), (hy + 0.48, 1.7), (hy, 0.95)], 'x', hx - 1.4, hx + 1.4)
    for k in range(60):
        a = rr.uniform(0, 6.28)
        px, py = hx + rr.uniform(-1.4, 1.4), hy + rr.uniform(-0.45, 0.45)
        m.beam("t_hay", (px, py, 1.66), (px + math.cos(a) * 0.3, py + math.sin(a) * 0.2, 1.74 + rr.uniform(0, 0.16)), 0.025)
    m.box("t_wood_old", (37.5, 36.6, 0.62), (3.2, 0.9, 0.56))
    m.box("t_water", (37.5, 36.6, 0.9), (3.0, 0.7, 0.02))
    tufts(9, 55, 11, 49, 0.33, 210, ((20, 36, 7.8), (45, 43, 9.5), (33.5, 25.5, 2.5), (37.5, 36.6, 2)))
    for x, y, yaw in ((30.5, 17.5, 70), (39.0, 22.0, 250), (28.5, 29.0, 160), (47.5, 28.5, 20)):
        animal("Bison", x, y, 0.34, yaw)
    for x, y, kd, s in ((14, 16, "TreeA", 0.62), (51, 21, "TreeC", 0.72), (30, 45, "TreeB", 0.7)):
        shade_tree(x, y, kd, s, rr.uniform(0, 360))
    zoo_board(m, 20.0, 9.0, 0.35, "BISON")
    # king penguins (south-west): a rock island in a round moat with a glass rail
    px, py = -34, -36
    m.cyl("t_beachrock", (px, py, 0.27), 13.7, 0.06, sides=48)
    annulus(m, "t_stone", px, py, 13.55, 14.4, 0.25, 0.56)
    annulus(m, "t_trim", px, py, 13.5, 14.45, 0.56, 0.64)
    m.cyl("t_water", (px, py, 0.44), 13.6, 0.05, sides=48)
    m.cyl("t_beachrock", (px, py, 0.3), 9.9, 0.4, sides=30, r1=9.2)
    m.cyl("t_beachrock", (px, py, 0.7), 9.2, 0.35, sides=30, r1=7.9)
    m.cyl("t_gravel", (px, py, 1.03), 7.8, 0.05, sides=30)
    for x, y, r, h in ((0.3, 0.4, 2.3, 2.6), (1.9, -0.6, 1.5, 1.6), (-1.7, 0.9, 1.6, 1.9), (0.0, 2.2, 1.7, 1.5), (-0.8, -1.4, 1.1, 0.9), (2.4, 1.4, 1.0, 1.1), (-6.6, 3.0, 1.0, 0.8),
                       (6.4, 3.6, 1.2, 1.0), (5.9, -4.6, 0.9, 0.7), (-5.6, -5.1, 1.1, 0.8), (7.0, 0.2, 0.7, 0.5), (0.8, 7.0, 0.9, 0.7)):
        boulder(m, px + x, py + y, 1.02, r, h=h)
    for k in range(22):                                                   # rocks along the water's edge
        a = 2 * math.pi * k / 22 + rr.uniform(-0.1, 0.1)
        boulder(m, px + math.cos(a) * 9.4, py + math.sin(a) * 9.4, 0.4, rr.uniform(0.45, 0.85), h=rr.uniform(0.45, 0.75))
    glass_ring(m, px, py, 14.0, 0.64, 36, h=0.72)
    for a, r in ((95, 4.9), (60, 5.3), (20, 5.0), (-35, 5.1), (-80, 4.8), (-125, 4.6), (150, 5.0), (118, 5.8), (80, 6.4), (102, 6.5), (45, 6.3), (4, 6.2), (175, 5.6), (-60, 6.2)):
        a = math.radians(a)
        animal("PenguinWalk", px + math.cos(a) * r, py + math.sin(a) * r, 1.08, rr.uniform(0, 360), 0.9)
    for r in (11.0, 11.6, 12.2):
        animal("PenguinSwim", px, py, 0.43, 0, r)
    zoo_board(m, px, py + 18.4, 0.35, "PENGUINS", yaw=math.pi)
    # the flamingo lagoon by the plaza
    fx, fy2 = 16, -24.5
    m.cyl("g_soil", (fx, fy2, 0.29), 6.6, 0.05, sides=40)
    annulus(m, "t_stone", fx, fy2, 6.35, 6.9, 0.25, 0.7)
    m.cyl("t_water", (fx, fy2, 0.46), 6.4, 0.04, sides=40)
    m.cyl("t_beachrock", (fx + 2.2, fy2 - 1.6, 0.3), 2.2, 0.32, sides=16, r1=1.7)                       # a nesting island
    m.cyl("g_soil", (fx + 2.2, fy2 - 1.6, 0.6), 1.6, 0.05, sides=16)
    for x, y in ((2.7, -1.2), (1.7, -2.3)):
        m.cyl("g_soil", (fx + x, fy2 + y, 0.63), 0.32, 0.26, sides=12, r1=0.2)                          # their mud nests
    for k in range(9):
        a = 2.2 + k * 0.23
        leaves(m, fx + math.cos(a) * 5.9, fy2 + math.sin(a) * 5.9, 0.42, 1.1, ((7, 66, 1.0), (7, 80, 1.25)), turn=k * 31, wide=0.035)      # reeds
    for k, (x, y) in enumerate(((0, 0), (-1.5, 1.9), (0.9, 2.6), (-2.9, -0.8), (3.4, 1.5), (-0.4, -2.9), (1.4, 0.7), (-3.4, 1.7), (-1.9, -2.6))):
        animal("FlamingoFeed" if k % 3 == 1 else "Flamingo", fx + x, fy2 + y, 0.33, rr.uniform(0, 360))
    animal("Flamingo", fx + 2.0, fy2 - 1.2, 0.65, 40)
    for k in range(20):                                                   # low hoops round it
        a, b = 2 * math.pi * k / 20, 2 * math.pi * (k + 1) / 20
        A, B = [Vector((fx + math.cos(q) * 6.62, fy2 + math.sin(q) * 6.62, 0.7)) for q in (a, b)]
        m.cyl("t_iron", A, 0.03, 0.65, sides=8)
        for zz in (0.3, 0.62):
            m.beam("t_iron", A + Vector((0, 0, zz)), B + Vector((0, 0, zz)), 0.035)
    zoo_board(m, fx - 4.2, -14.6, 0.35, "FLAMINGOS", yaw=math.pi, w=3.2)
    # the macaw aviary (south-east): a mesh dome to walk through, a round path under palms, perches and a pool
    ax, ay, R = 34, -36, 13.0
    m.cyl("t_stone", (ax, ay, 0.3), R + 0.25, 0.5, sides=48)
    m.cyl("t_lawn", (ax, ay, 0.8), R - 0.4, 0.04, sides=48)
    annulus(m, "c_pave", ax, ay, 7.4, 9.8, 0.8, 0.87)
    m.box("c_pave", (37, -47.2, 0.835), (3.0, 3.6, 0.06))
    def dome(a, t, r=R):
        return Vector((ax + math.cos(a) * r * math.cos(t), ay + math.sin(a) * r * math.cos(t), 0.8 + 12 * math.sin(t)))
    for k in range(48):                                                   # main ribs, then the finer mesh between them
        a = 2 * math.pi * k / 48
        big = k % 4 == 0
        door = k in (37, 38, 39)                                          # the way in, over the steps
        n = 10
        for q in range(n - (0 if big else 1)):
            t0, t1 = math.pi / 2 * q / n, math.pi / 2 * (q + 1) / n
            if door and q < 2:
                continue
            m.beam("t_iron", dome(a, t0), dome(a, t1), 0.14 if big else 0.035)
    for q in range(1, 10):
        t = math.pi / 2 * q / 10
        for k in range(48):
            if q == 1 and 36 <= k < 40:
                continue
            m.beam("t_iron", dome(2 * math.pi * k / 48, t), dome(2 * math.pi * (k + 1) / 48, t), 0.07 if q % 3 == 2 else 0.035)
    d0, d1 = dome(2 * math.pi * 36 / 48, math.pi / 10), dome(2 * math.pi * 40 / 48, math.pi / 10)
    m.beam("t_iron", dome(2 * math.pi * 36 / 48, math.pi / 5), dome(2 * math.pi * 40 / 48, math.pi / 5), 0.12)
    m.cyl("t_iron", (ax, ay, 12.7), 0.5, 0.25, sides=16, r1=0.2)
    for k in range(3):
        m.box("t_stone", (37, -48.55 - 0.35 * (2 - k), 0.3 + 0.0835 * (k + 1)), (3.6, 0.36, 0.167 * (k + 1)))
    m.cyl("t_beachrock", (ax, ay, 0.84), 3.3, 0.35, sides=22, r1=3.0)                                  # a pool under a rock
    annulus(m, "t_beachrock", ax, ay, 2.6, 3.05, 1.15, 1.3, n=22)
    m.cyl("t_water", (ax, ay, 1.19), 2.62, 0.05, sides=22)
    for x, y, r, h in ((0.2, 0.9, 1.0, 1.7), (-0.8, 0.6, 0.7, 1.1), (1.0, 0.4, 0.7, 0.9)):
        boulder(m, ax + x, ay + y, 1.18, r, h=h)
    for k, (deg, r, h) in enumerate(((20, 5.4, 5.6), (95, 5.6, 6.6), (160, 5.3, 5.2), (235, 5.5, 6.0), (60, 11.3, 4.4), (130, 11.2, 4.8), (195, 11.3, 4.2), (250, 11.2, 4.6), (345, 11.2, 4.5))):
        a = math.radians(deg)
        palm_tree(m, ax + math.cos(a) * r, ay + math.sin(a) * r, 0.82, h, s=2.9 if r < 8 else 2.3, turn=a + 2.0)
    for k in range(34):                                                   # broad-leaved plants under them
        a, r = 2 * math.pi * k / 34 + rr.uniform(-0.08, 0.08), (11.4 if k % 2 else 5.0) + rr.uniform(-0.6, 0.6)
        if r > 8 and abs(math.degrees(a) - 283) < 14:
            continue
        leaves(m, ax + math.cos(a) * r, ay + math.sin(a) * r, 0.8, rr.uniform(0.7, 1.15), ((7, 40, 1.0), (5, 66, 1.05)), turn=k * 47)
    for k, (deg, colors) in enumerate(((300, "Red Blue"), (40, "Blue Red"), (120, "Red Red"), (205, "Blue Blue"))):                # perches: a branch across two posts
        a = math.radians(deg)
        c = Vector((ax + math.cos(a) * 6.4, ay + math.sin(a) * 6.4, 0))
        along = Vector((-math.sin(a), math.cos(a), 0))
        for s in (-1, 1):
            p = c + along * (s * 1.15)
            m.cyl("t_wood_old", (p.x, p.y, 0.82), 0.07, 1.75, sides=9, r1=0.05)
        m.beam("t_wood_old", c - along * 1.5 + Vector((0, 0, 2.52)), c + along * 1.5 + Vector((0, 0, 2.52)), 0.075)
        for s, col in zip((-1, 1), colors.split()):
            p = c + along * (s * 0.5)
            animal("Macaw" + col, p.x, p.y, 2.56, math.degrees(a) + 90 + rr.uniform(-25, 25))
        m.cyl("t_steel", (c.x, c.y, 2.56), 0.16, 0.06, sides=12)                                           # a seed bowl between them
    for k, (col, r, h) in enumerate((("Red", 8.3, 5.6), ("Blue", 6.8, 7.2), ("Red", 4.6, 8.8))):
        animal("Macaw" + col + "Fly", ax, ay, h, 0, r)
    zoo_board(m, 32.2, -50.4, 0.35, "MACAWS")
    # trees over the lawns and along the walls
    for k, (x, y, kd, s) in enumerate([(sx * x, 1.2, ("TreeA", "TreeC", "TreeB")[k % 3], 0.52) for sx in (-1, 1) for k, x in enumerate((13, 25, 37, 49))]
                                      + [(sx * 59, y, ("TreeC", "TreeA", "TreeB")[k % 3], 0.55) for sx in (-1, 1) for k, y in enumerate((-55, -38, -21, -4))]
                                      + [(x, 56, ("TreeB", "TreeA", "TreeC")[k % 3], 0.78) for k, x in enumerate((-52, -38, -24, -10, 10, 24, 38, 52))]
                                      + [(-12, -52, "TreeA", 0.6), (-9.5, -33, "TreeC", 0.55), (8.8, -38, "TreeB", 0.5), (14, -43, "TreeA", 0.6), (55, -20, "TreeB", 0.62)]):
        shade_tree(x, y, kd, s, rr.uniform(0, 360))
        annulus(m, "t_stone", x, y, 0.95, 1.15, 0.28, 0.42, n=16)
        m.cyl("g_soil", (x, y, 0.28), 0.96, 0.08, sides=16)
    # lamps, benches and bins along the walks
    for x, y in [(s * 4.6, yy) for s in (-1, 1) for yy in (-55, -44, -33, -22)] + [(s * x, yy) for s in (-1, 1) for x in (20, 40) for yy in (-14.2,)] + [(s * 32, 6.2) for s in (-1, 1)]:
        college_lamp(m, x, y, 0.3)
    for x in (-50, -44, -24, 26, 32, 46):
        slab_bench(m, x, -14.4, 0.3, 2.0, fy=1)
        for q in range(3):
            m.box("t_wood", (x, -14.68, 0.92 + q * 0.13), (2.0, 0.035, 0.1))
        for s in (-1, 1):
            m.box("t_iron", (x + s * 0.8, -14.72, 0.75), (0.05, 0.04, 0.9))
    for s in (-1, 1):
        for y in (-49.5, -27.5):
            slab_bench(m, s * 5.0, y, 0.3, 2.0, axis='y', fx=-s)
        for x, y in ((s * 6.0, -14.6), (s * 5.0, -47.5)):
            m.cyl("t_green", (x, y, 0.3), 0.27, 0.8, sides=16)
            m.cyl("t_iron", (x, y, 1.1), 0.29, 0.08, sides=16, r1=0.2)
            m.cyl("c_dark", (x, y, 1.18), 0.13, 0.005, sides=12)
    # the Reptile House between the savanna and the elephants (B760): terrariums down both walls, a turtle pool, a
    # big snake tank in the middle, and the nocturnal room at the back
    rx0, rx1, ry0, ry1 = hall(m, "LM_Zoo", 12.0, 18.0, 0.3, 4.2, [(0.0, 2.2, 2.8)], outer="t_brick", inner="t_wall_sage",
                              floor="c_pave", ceil="t_ceiling", T=0.3, cy=25.0, top=0.3, base="g_soil",
                              lamps=[(0, 20.0, 3.4), (0, 28.0, 3.4), (0, 32.0, 2.6)])
    m.prism("t_roof_green", [(-6.4, 4.8), (6.4, 4.8), (0, 7.0)], 'y', 15.8, 34.2)
    m.box("t_green", (0, 15.9, 3.9), (6.0, 0.1, 0.9))
    text(m, "REPTILES", 0, 15.84, 3.9, 0.5, "t_white", depth=0.04)
    for sx in (-1, 1):
        for k in range(3):
            tx = sx * (rx1 - 0.65)
            tank(m, tx, ry0 + 2.2 + k * 3.6, 0.3, w=3.0, d=1.0, h=1.6, axis='y', seed=60 + k + sx * 7, water="t_dunegrass", creature="lizard")
    m.box("t_glass", (0, 23.5, 1.3), (3.0, 1.4, 2.0))                      # snake tank in the middle
    m.box("g_soil", (0, 23.5, 0.5), (3.0, 1.4, 0.4))
    m.beam("t_wood_old", (-1.2, 23.3, 0.8), (1.0, 23.8, 1.9), 0.12)
    for k in range(6):
        m.box("g_leaf" if k % 2 else "g_tan", (-1.0 + k * 0.4, 23.5 + 0.2 * math.sin(k), 0.75 + 0.05 * k), (0.4, 0.12, 0.1))
    m.cyl("c_concrete", (0, 19.5, 0.3), 1.6, 0.6, sides=20)                # turtle pool
    m.cyl("t_water", (0, 19.5, 0.85), 1.45, 0.06, sides=20)
    for k in range(3):
        m.cyl("g_soil", (math.cos(k * 2) * 0.8, 19.5 + math.sin(k * 2) * 0.8, 0.9), 0.22, 0.08, sides=8, r1=0.12)
    wall_x(m, "t_wall_sage", 29.5, rx0, rx1, 0.3, 4.5, 0.2, [(0.0, 1.8, 2.4)])   # the dark nocturnal room
    m.box("g_black", (0, 31.9, 4.2), (rx1 - rx0, 4.6, 0.1))
    tank(m, 0, ry1 - 0.6, 0.3, w=6.0, d=1.0, h=1.8, axis='x', seed=77, water="g_black")
    # realism pass: lizards on branches and heat lamps in the terrariums, name cards under each, vines from the
    # beams, a rock wall round the turtle pool, a step stool for children and a bench
    import random as _r
    rz = _r.Random(81)
    for sx in (-1, 1):
        for k in range(3):
            tx, ty = sx * (rx1 - 0.65), ry0 + 2.2 + k * 3.6
            m.beam("t_wood_old", (tx, ty - 1.2, 0.9), (tx, ty + 1.0, 1.6), 0.06)
            lz = 0.95 + 0.6 * rz.random()
            m.box(rz.choice(("t_green", "g_orange", "g_leaf", "g_tan")), (tx - sx * 0.05, ty + rz.uniform(-0.6, 0.6), lz), (0.1, 0.4, 0.08))
            m.box("lamp_bulb", (tx, ty + 1.0, 2.0), (0.2, 0.2, 0.05))
            m.box("t_white", (sx * (rx1 - 1.2), ty, 0.85), (0.02, 0.6, 0.3), rot=(0, sx * math.radians(25), 0))
    for k in range(8):
        vx = rx0 + 1.0 + k * 1.4
        m.beam("g_leaf", (vx, 21.0 + (k % 3), 4.4), (vx + 0.2, 21.0 + (k % 3), 3.0 + 0.3 * (k % 2)), 0.06, 0.02)
    for k in range(10):
        a_ = k * 0.63
        m.box("t_beachrock", (math.cos(a_) * 1.7, 19.5 + math.sin(a_) * 1.7, 0.55), (0.45, 0.4, 0.5), rot=(0, 0, a_))
    for sx in (-1, 1):                                                    # children's steps by the middle tanks
        m.box("t_wood", (sx * (rx1 - 1.5), ry0 + 2.2 + 3.6, 0.42), (0.4, 0.8, 0.24))
    m.box("t_wood", (rx0 + 1.6, 27.0, 0.75), (0.5, 2.4, 0.08))
    # second pass: a jungle mural band round the upper walls (deep green with leaf shapes and a painted sky line),
    # a rock-work dado under the tanks and warm heat-lamp glow strips over them
    for sx in (-1, 1):
        xw = sx * (rx1 - 0.03)
        m.box("t_wall_sage", (xw, (ry0 + 29.4) / 2, 0.3 + 3.35), (0.02, 29.4 - ry0 - 0.2, 1.3))
        m.box("t_wall_blue", (xw - sx * 0.005, (ry0 + 29.4) / 2, 0.3 + 4.05), (0.02, 29.4 - ry0 - 0.2, 0.15))
        for q in range(int((29.4 - ry0) / 0.9)):
            ly = ry0 + 0.5 + q * 0.9
            m.box(("g_leaf", "t_green", "g_leaf")[q % 3], (xw - sx * 0.015, ly, 0.3 + 3.2 + (q * 37 % 5) * 0.1),
                  (0.01, 0.7, 0.25), rot=(math.radians(25 if q % 2 else -25), 0, 0))
        m.box("t_beachrock", (xw - sx * 0.02, (ry0 + 29.4) / 2, 0.3 + 0.35), (0.06, 29.4 - ry0 - 0.2, 0.7))
        m.box("lamp_glass", (sx * (rx1 - 0.35), (ry0 + 29.4) / 2, 0.3 + 2.6), (0.08, 29.4 - ry0 - 1.0, 0.04))
    # the keepers' house behind the Reptile House: board walls, a door, two windows and a porch lamp
    kx, ky = 0.0, 43.5
    m.box("t_stone", (kx, ky, 0.5), (11.2, 6.2, 0.5))
    m.box("t_wood", (kx, ky, 2.1), (11.0, 6.0, 3.6))
    m.prism("t_wood", [(ky - 3.0, 3.9), (ky + 3.0, 3.9), (ky, 5.6)], 'x', kx - 5.5, kx + 5.5)
    for s in (-1, 1):
        m.box("t_roof_red", (kx, ky + s * 1.8, 4.72), (12.0, math.hypot(3.6, 2.04) + 0.1, 0.12), rot=(-s * math.atan2(2.04, 3.6), 0, 0))
        m.box("t_trim", (kx + s * 3.2, ky - 3.04, 2.2), (1.5, 0.08, 1.3))
        m.box("t_glass", (kx + s * 3.2, ky - 3.09, 2.2), (1.26, 0.04, 1.06))
        m.box("t_trim", (kx + s * 3.2, ky - 3.12, 2.2), (0.06, 0.03, 1.06))
    m.box("t_trim", (kx, ky - 3.04, 1.8), (1.4, 0.08, 2.4))
    m.box("t_green", (kx, ky - 3.09, 1.75), (1.1, 0.06, 2.1))
    m.cyl("g_gold", (kx + 0.4, ky - 3.16, 1.7), 0.04, 0.04, sides=10)
    m.box("t_stone", (kx, ky - 3.4, 0.45), (2.0, 0.8, 0.3))
    text(m, "KEEPERS", kx, ky - 3.08, 3.4, 0.3, "t_white", depth=0.03)
    return 126.0, 126.0, 13.0


# ------------------------------------------------------------------ second set
@landmark("LM_GlassTower", "Harbor Point Tower")
def glass_tower(m):
    w, H = 28.0, 118.0
    dr = [(0.0, 2.6, 3.2), (-9.3, 2.0, 3.0), (9.3, 2.0, 3.0)]
    tower_lobby(m, "LM_GlassTower", w + 4, w + 4, 7.0, dr, outer="t_ashlar", inner="t_wall_sage", floor="t_floor_check",
                seed=2, left="cafe", right="mail", lift_n=3, frame="t_iron")
    wall_x(m, "t_glass", -(w + 4) / 2 - 0.05, -w / 2, w / 2, 0.5, 6.1, 0.1, [(x, dw + 0.3, dh + 0.2) for x, dw, dh in dr])
    tower_base(m, w + 4, w + 4, 7.0, dr, sign="HARBOR POINT", grounds=11.6)
    # a glass shaft with chamfered corners and a slanted crown
    cut = 4.0
    pts = [(-w / 2 + cut, -w / 2), (w / 2 - cut, -w / 2), (w / 2, -w / 2 + cut), (w / 2, w / 2 - cut),
           (w / 2 - cut, w / 2), (-w / 2 + cut, w / 2), (-w / 2, w / 2 - cut), (-w / 2, -w / 2 + cut)]
    def ring(z):
        return [m.bm.verts.new((x, y, z)) for x, y in pts]
    lo, hi = ring(7.0), ring(H)
    faces = []
    for i in range(8):
        j = (i + 1) % 8
        faces.append(m.bm.faces.new([lo[i], lo[j], hi[j], hi[i]]))
    m._tag(faces, "c_fac_glass")
    for k in range(int((H - 7) / 3.4)):                                   # floor lines
        z = 7.0 + (k + 1) * 3.4
        for i in range(8):
            a_, b_ = pts[i], pts[(i + 1) % 8]
            m.beam("t_iron", (a_[0], a_[1], z), (b_[0], b_[1], z), 0.12)
    for x, y in pts:                                                      # corner mullions
        m.beam("t_white", (x, y, 7.0), (x, y, H + 8.0 * (0.5 + y / w)), 0.35)
    # slanted glass crown rising toward the back
    top = [m.bm.verts.new((x, y, H + 8.0 * (0.5 + y / w))) for x, y in pts]
    hi2 = ring(H)
    faces = []
    for i in range(8):
        j = (i + 1) % 8
        faces.append(m.bm.faces.new([hi2[i], hi2[j], top[j], top[i]]))
    faces.append(m.bm.faces.new(top[::-1]))
    m._tag(faces, "t_glass")
    m.cyl("t_iron", (0, 6, H + 8.0), 0.3, 12.0, sides=6, r1=0.05)
    return w + 4, w + 4, H + 20


@landmark("LM_ApartmentTowers", "Riverside Apartments")
def apartment_towers(m):
    for k, (x, H) in enumerate(((-12.0, 64.0), (12.0, 76.0))):
        w, d = 18.0, 22.0
        fac = "c_fac_brick" if k == 0 else "c_fac_tile"
        # the lobby you walk into (B760): mail boxes, two lifts, a stair, a bench and plants, and a laundry room
        ax0, ax1, ay0, ay1 = hall(m, "LM_ApartmentTowers", w, d, 0.0, 4.4, [(0.0, 2.2, 2.6)], outer="t_ashlar",
                                  inner=("t_wall_butter", "t_wall_blue")[k], floor="t_floor_check", ceil="t_ceiling",
                                  T=0.4, cx=x, top=0.4, door_frame="t_iron",
                                  lamps=[(x, -5.0, 3.6), (x + 4.5, 6.0, 3.4)])
        m.box(fac, (x, 0, 4.8 + (H - 4.8) / 2), (w, d, H - 4.8))
        m.box("t_ashlar", (x, 0, 4.6), (w + 0.5, d + 0.5, 0.56))
        m.box("t_ashlar", (x, 0, 4.22), (w + 0.2, d + 0.2, 0.14))
        for e in (-1, 1):                                                 # a front window each side of the door, and down the sides
            windows(m, 'y', -d / 2, x + e * 5.4 - 2.6, x + e * 5.4 + 2.6, 1.0, 3.9, 2, 1, 1.9, 2.0)
            windows(m, 'x', x + e * w / 2, -d / 2 + 0.8, d / 2 - 0.8, 1.0, 3.9, 6, 1, 1.9, 2.0, out=e)
            m.box("t_ashlar", (x + e * (w / 2 + 0.06), 0, 0.32), (0.24, d + 0.2, 0.64))
            m.box("t_ashlar", (x + e * 5.2, -d / 2 - 0.06, 0.32), (7.6, 0.24, 0.64))
            wall_lantern(m, x + e * 1.75, -d / 2, 2.5)
        m.box("t_ashlar", (x, d / 2 + 0.06, 0.32), (w + 0.2, 0.24, 0.64))
        for i in range(10):                                               # brass mail boxes on the left wall
            for j in range(5):
                m.box("g_gold", (ax0 + 0.03, -8.0 + i * 0.42, 0.8 + j * 0.34), (0.03, 0.36, 0.28))
        lifts(m, x - 2.0, 3.0, 0.0, n=2, gap=2.2, face=-1, frame="t_iron")
        m.box("t_plaster", (x - 2.0, 4.6, 2.2), (5.0, 3.2, 4.4))            # lift shaft
        m.box("t_iron", (ax1 - 0.03, -2.0, 1.1), (0.04, 1.0, 2.2))           # the stair door
        m.box("t_green", (ax1 - 0.06, -2.0, 2.5), (0.02, 0.6, 0.2))
        benches(m, x - 2.0, -6.5, 0.0, 1, w=2.0)                          # a slatted bench (was a floating board)
        plant(m, ax0 + 0.8, ay0 + 0.9, 0.0, 1.1)
        plant(m, x + 3.0, ay0 + 0.9, 0.0, 1.0)
        wall_x(m, ("t_wall_butter", "t_wall_blue")[k], 6.5, x + 2.0, ax1, 0.0, 4.4, 0.2, [(x + 5.0, 1.4, 2.4)])
        wall_y(m, ("t_wall_butter", "t_wall_blue")[k], x + 2.0, 6.5, ay1, 0.0, 4.4, 0.2)
        for q in range(4):                                                # the laundry room: washers and dryers
            m.box("t_white", (ax1 - 0.4, 7.4 + q * 0.8, 0.45), (0.7, 0.7, 0.9))
            m.cyl("g_black", (ax1 - 0.76, 7.4 + q * 0.8, 0.5), 0.22, 0.02, sides=12, rot=RY(-90))
        m.box("t_wood", (x - 2.0, ay1 - 0.5, 0.9), (3.0, 0.7, 0.06))
        # realism pass: a notice board, a rug and doormat, parcels by the mail boxes, a laundry basket and folding
        # table, a bike rack, a painting and a pendant over the bench
        m.box("t_wood", (ax0 + 0.05, 2.0, 1.6), (0.06, 1.6, 1.0))
        m.box("t_canvas", (ax0 + 0.09, 2.0, 1.6), (0.02, 1.45, 0.85))
        for q in range(5):
            m.box(("t_white", "g_gold", "t_plaster_rose", "t_blue", "t_white")[q], (ax0 + 0.11, 1.5 + (q % 3) * 0.45, 1.4 + (q // 3) * 0.35), (0.01, 0.3, 0.25))
        rug(m, x - 1.0, -4.5, 0.0, 2.0, 4.0, ("t_red", "t_green")[k], "g_gold")
        m.box("g_black", (x, ay0 + 0.9, 0.012), (2.6, 1.2, 0.02))
        for q in range(3):
            m.box("g_tan", (ax0 + 0.5, -8.6 + q * 0.6, 0.2 + 0.1 * (q % 2)), (0.5, 0.45, 0.4 + 0.2 * (q % 2)))
        m.cyl("t_white", (ax1 - 1.6, 9.0, 0.0), 0.3, 0.5, sides=10, r1=0.35)
        m.box("t_white", (ax1 - 1.8, 10.8, 0.9), (0.6, 1.2, 0.05))
        for q in range(3):                                                # bikes against the stair wall
            by_ = -5.6 + q * 0.7
            for wx in (ax1 - 0.45, ax1 - 1.45):
                m.cyl("g_black", (wx, by_ - 0.02, 0.35), 0.33, 0.04, sides=14, rot=RXq(90))
            m.beam(("t_red", "t_blue", "t_green")[q], (ax1 - 0.45, by_, 0.35), (ax1 - 1.0, by_, 0.8), 0.03)
            m.beam(("t_red", "t_blue", "t_green")[q], (ax1 - 1.45, by_, 0.35), (ax1 - 1.0, by_, 0.8), 0.03)
        painting(m, ax1, 1.0, 2.4, 1.2, 0.8, axis='y', sgn=-1, seed=700 + k * 3)
        pendant(m, x - 2.0, -6.5, 4.4, drop=0.8, shade="g_gold")
        for f in range(2, int(H / 3.4)):                                  # balconies on the front, every floor
            z = f * 3.4 - 0.1
            for b in (-1, 1):
                m.box("t_trim", (x + b * 4.5, -d / 2 - 0.8, z), (4.1, 1.64, 0.2))
                # B1559: clear glass under a steel rail (solid iron sheets read as black boxes hung on the wall)
                m.box("t_pane", (x + b * 4.5, -d / 2 - 1.56, z + 0.56), (3.9, 0.03, 0.8))
                m.box("t_steel", (x + b * 4.5, -d / 2 - 1.56, z + 1.0), (4.06, 0.08, 0.07))
                for e in (-1, 1):
                    m.box("t_pane", (x + b * 4.5 + e * 1.98, -d / 2 - 0.8, z + 0.56), (0.03, 1.5, 0.8))
                    m.box("t_steel", (x + b * 4.5 + e * 1.98, -d / 2 - 0.8, z + 1.0), (0.08, 1.6, 0.07))
                    m.box("t_steel", (x + b * 4.5 + e * 1.98, -d / 2 - 1.56, z + 0.55), (0.07, 0.07, 0.9))
        m.box("c_concrete", (x, 0, H + 0.4), (w + 0.4, d + 0.4, 0.8))
        rooftop(m, w, d, H + 0.8, 5 + k, cx=x)          # on its own tower, not in the air between them (B1551)
        m.cyl("t_wood_old", (x - 4, 5, H + 4.0), 1.8, 3.0, sides=14)       # water tank on legs
        m.cyl("t_roof_slate", (x - 4, 5, H + 7.0), 1.95, 1.2, sides=14, r1=0.05)
        for sx in (-1, 1):
            for sy in (-1, 1):
                m.beam("t_iron", (x - 4 + sx * 1.2, 5 + sy * 1.2, H + 0.8), (x - 4 + sx * 1.2, 5 + sy * 1.2, H + 4.0), 0.14)
        m.prism("t_green", [(x - 1.5, 3.05), (x + 1.5, 3.05), (x + 1.2, 3.5), (x + 0.65, 3.74), (x, 3.82), (x - 0.65, 3.74), (x - 1.2, 3.5)], 'y', -d / 2 - 4.0, -d / 2 - 0.05)   # an arched canvas canopy on brass posts
        for e in (-1, 1):
            m.cyl("t_goldleaf", (x + e * 1.38, -d / 2 - 3.85, 0.08), 0.045, 3.0, sides=12)
            m.box("t_trim", (x + e * 1.5, -d / 2 - 2.02, 3.0), (0.04, 3.96, 0.16))
        m.box("t_trim", (x, -d / 2 - 4.02, 3.0), (3.04, 0.04, 0.16))
        m.box("lamp_panel", (x, -d / 2 - 2.0, 3.02), (0.5, 1.6, 0.05))
        night_lamp(x, -d / 2 - 2.0, 0.08, 2.9, halo=False)
        # second pass: stone slabs over the checkerboard, a wood wainscot and rail on the side walls, a plaster
        # cornice and a sofa by the window
        tile_floor(m, ax0, ax1, ay0, ay1, 0.02, step=(1.0, 1.3)[k], mat=("t_plaster", "t_white")[k])
        for sx_, xw in ((1, ax0 + 0.03), (-1, ax1 - 0.03)):
            m.box("t_wood", (xw, (ay0 + ay1) / 2, 0.55), (0.04, ay1 - ay0 - 0.2, 1.1))
            m.box("t_trim", (xw + sx_ * 0.03, (ay0 + ay1) / 2, 1.12), (0.05, ay1 - ay0 - 0.2, 0.05))
            m.box("t_trim", (xw + sx_ * 0.08, (ay0 + ay1) / 2, 4.4 - 0.12), (0.14, ay1 - ay0 - 0.1, 0.24))
        m.box("t_trim", (x, ay0 + 0.1, 4.4 - 0.12), (ax1 - ax0 - 0.1, 0.14, 0.24))
        sofa(m, ax0 + 0.9, -1.5, 0.0, rot=math.pi / 2, w=2.0, mat=("g_leather", "t_blue")[k])
    forecourt(m, 46.0, -12.0, benches=0, planters=0)
    for x in (-21.0, -3.4, 3.4, 21.0):                                    # B1559: planters and benches clear of both front doors
        m.box("t_ashlar", (x, -18.5, 0.4), (1.6, 1.6, 0.66))
        bush(m, x, -18.5, 0.7, 0.85)
    for x in (-17.6, -6.4, 6.4, 17.6):
        benches(m, x, -18.6, 0.08, 1)
    return 46.0, 34.0, 84.0


def tower_shaft(m, w, d, z0, z1, floor=3.4, bays=(8, 5), wall="t_ashlar", trim="t_trim", spandrel="t_blue"):
    """The upper floors of a city tower (B1601): stone piers from street to crown with recessed windows and a
    panel under each, belt courses every eight floors, and a stepped crown. Built from strips that run the whole
    height or width, so a 20-storey tower stays light."""
    m.box(spandrel, (0, 0, (z0 + z1) / 2), (w - 1.1, d - 1.1, z1 - z0))
    for sx in (-1, 1):                                                     # one stone at each corner, not two crossing
        for sy in (-1, 1):
            m.box(wall, (sx * (w / 2 - 0.6), sy * (d / 2 - 0.6), (z0 + z1) / 2), (1.2, 1.2, z1 - z0))
    n = int(round((z1 - z0) / floor))
    fl = (z1 - z0) / n
    for ax, L, D_, nb in (('x', w, d, bays[0]), ('y', d, w, bays[1])):
        st = (L - 1.2) / nb
        for s in (-1, 1):
            def b(mat, u, v, z, su, sv, sz):
                m.box(mat, (u, s * (D_ / 2 + v), z) if ax == 'x' else (s * (D_ / 2 + v), u, z), (su, sv, sz) if ax == 'x' else (sv, su, sz))
            for k in range(nb + 1):                                        # piers, with a raised rib up the middle
                u = -L / 2 + 0.6 + k * st
                if 0 < k < nb:
                    b(wall, u, -0.25, (z0 + z1) / 2, 1.2, 0.5, z1 - z0)
                b(trim, u, 0.05, (z0 + z1) / 2, 0.36, 0.14, z1 - z0)
            for k in range(nb):                                            # one mullion up each window bay
                b("t_steel", -L / 2 + 0.6 + (k + 0.5) * st, -0.4, (z0 + z1) / 2, 0.09, 0.1, z1 - z0)
            for f in range(n):                                             # a panel and a sill across each floor
                z = z0 + f * fl
                for k in range(nb):
                    b("t_glass", -L / 2 + 0.6 + (k + 0.5) * st, -0.5, z + 1.0 + (fl - 1.0) / 2, st - 1.1, 0.12, fl - 1.0)
                b(spandrel, 0, -0.38, z + 0.5, L - 1.0, 0.16, 1.0)
                b(trim, 0, -0.32, z + 1.05, L - 1.0, 0.24, 0.12)
                b("t_steel", 0, -0.41, z + 1.05 + (fl - 1.05) * 0.68, L - 1.0, 0.08, 0.07)
    for f in range(8, n - 2, 8):
        m.box(trim, (0, 0, z0 + f * fl + 0.1), (w + 0.5, d + 0.5, 0.45))
    for z, o, t in ((z0 + 0.2, 0.6, 0.4), (z1 - 0.1, 0.8, 0.5), (z1 + 0.35, 1.4, 0.4)):
        m.box(trim, (0, 0, z), (w + o, d + o, t))


@landmark("LM_HotelTower", "Crown Hotel")
def hotel_tower(m):
    w, d, H = 34.0, 20.0, 72.0
    dr = [(0.0, 3.4, 3.4), (-7.2, 2.0, 3.0), (7.2, 2.0, 3.0)]
    tower_lobby(m, "LM_HotelTower", w + 10, d + 8, 8.0, dr, outer="t_ashlar", inner="t_wall_butter", floor="t_floor_check",
                seed=3, left="restaurant", right="bar", lift_n=3, frame="g_gold")
    wall_x(m, "t_glass", -(d + 8) / 2 - 0.05, -(w + 6) / 2, (w + 6) / 2, 0.4, 6.8, 0.1, [(x, dw + 0.3, dh + 0.2) for x, dw, dh in dr])
    tower_shaft(m, w, d, 8.0, H, bays=(9, 5), wall="t_plaster", spandrel="t_ashlar")     # B1601: was a flat gray slab
    m.box("t_plaster", (0, 0, H + 2.0), (w + 1, d + 1, 4.0))               # crown storey
    for k in range(9):
        m.box("t_glass", (-w / 2 + 2 + k * (w - 4) / 8, -d / 2 - 0.52, H + 2.0), (2.2, 0.06, 2.6))
    text(m, "CROWN HOTEL", 0, -d / 2 - 0.3, H + 5.3, 2.2, "t_red", depth=0.3)     # roof-edge letters on a frame
    m.box("t_iron", (0, -d / 2 - 0.1, H + 4.15), (24.0, 0.15, 0.15))
    for k in range(9):
        m.beam("t_iron", (-11.5 + k * 2.9, -d / 2 - 0.1, H + 4.0), (-11.5 + k * 2.9, -d / 2 + 1.6, H + 6.2), 0.08)
    tower_base(m, w + 10, d + 8, 8.0, dr, metal="t_goldleaf")
    yc = -(d + 8) / 2                                                     # the drive-up canopy: a white coffered roof edged in gilt on stone-footed columns
    m.box("t_trim", (0, yc - 5.0, 6.0), (16.4, 10.0, 0.36))
    m.box("t_trim", (0, yc - 5.0, 6.5), (16.0, 9.6, 0.7))
    for z in (6.22, 6.9):
        m.box("t_goldleaf", (0, yc - 5.05, z), (16.6, 10.1, 0.1))
    m.box("t_wood_old", (0, yc - 9.86, 6.55), (9.6, 0.14, 0.56))
    text(m, "CROWN HOTEL", 0, yc - 9.96, 6.55, 0.4, "g_gold", depth=0.03)
    for i_ in range(4):
        for j_ in range(3):
            x, y = -6.0 + i_ * 4.0, yc - 1.8 - j_ * 3.2
            m.box("t_goldleaf", (x, y, 5.81), (1.5, 1.5, 0.05))
            m.box("lamp_panel", (x, y, 5.77), (1.2, 1.2, 0.05))
    for x in (-4.0, 4.0):
        for y in (yc - 2.5, yc - 7.0):
            night_lamp(x, y, 0.05, 5.4, halo=False)
    for x in (-7.5, 7.5):
        for y in (yc - 1.0, yc - 9.0):
            m.box("t_ashlar", (x, y, 0.4), (0.95, 0.95, 0.8))
            m.cyl("t_trim", (x, y, 0.8), 0.3, 4.75, sides=24, r1=0.26)
            for z, r_ in ((0.8, 0.36), (5.5, 0.34)):
                m.cyl("t_goldleaf", (x, y, z), r_, 0.12, sides=24)
            m.box("t_trim", (x, y, 5.73), (0.85, 0.85, 0.2))
    m.box("c_pave", (0, yc - 6.9, 0.02), (52.0, 13.8, 0.04))
    for e in (-1, 1):                                                     # brass rope posts along the carpet
        for k in range(5):
            y = yc - 1.0 - k * 2.0
            m.cyl("t_goldleaf", (e * 1.5, y, 0.04), 0.16, 0.05, sides=16)
            m.cyl("t_goldleaf", (e * 1.5, y, 0.06), 0.03, 0.95, sides=10)
            ball(m, "t_goldleaf", e * 1.5, y, 1.04, 0.07, sides=10)
            if k < 4:
                pts = [(e * 1.5, y - 2.0 * q / 8, 0.92 - 0.22 * math.sin(math.pi * q / 8)) for q in range(9)]
                for p_, q_ in zip(pts, pts[1:]):
                    rod(m, "t_red", p_, q_, 0.028, sides=6)
        lawn(m, e * 17.5, yc - 7.0, 14.0, 8.0, [(4.2 * e, 0.6, "TreeA", 0.56)])
        flower_round(m, e * 15.0, yc - 7.0, 0.14, 2.0, seed=2 + e)
        benches(m, e * 13.5, yc - 12.4, 0.04, 1)
        college_lamp(m, e * 10.0, yc - 12.6, 0.04)
        college_lamp(m, e * 24.0, yc - 12.6, 0.04)
    for x in (-3, 3):                                                     # doorman's red carpet and planters
        m.box("t_stone", (x * 3.6, -(d + 8) / 2 - 10.5, 0.45), (1.2, 1.2, 0.9))
        bush(m, x * 3.6, -(d + 8) / 2 - 10.5, 0.85, 0.7)
    m.box("t_red", (0, -(d + 8) / 2 - 5.0, 0.05), (2.4, 10.0, 0.05))
    rooftop(m, w, d, H + 4.0, 9)
    m.cyl("t_iron", (0, 0, H + 4.0), 0.12, 10.0, sides=6)
    m.box("t_blue", (0.9, 0, H + 12.6), (1.8, 0.04, 1.2))
    return w + 10, d + 22, H + 14


def cinema_outside(m, w, d, h):
    """The Majestic from the street (B1601): a cream picture palace with a stepped, fluted tower behind the blade sign,
    ribbon windows, blue and gilt bands, bulbs under the marquee, film posters in lit cases and a glazed ticket booth.
    It was a blank gray sheet on a brick box, with a dark cube for a booth."""
    fy = -d / 2
    m.box("t_ashlar", (0, fy - 0.4, 9.0), (w + 0.4, 0.8, 10.0))
    for s in (-1, 1):                                                     # shoulders stepping up to the middle tower
        m.box("t_ashlar", (s * 8.0, fy + 0.15, 14.95), (6.0, 1.8, 1.9))
        m.box("t_trim", (s * 8.0, fy + 0.1, 16.0), (6.3, 2.1, 0.25))
        m.box("t_ashlar", (s * 4.4, fy + 0.1, 15.95), (2.4, 2.0, 3.9))
        m.box("t_trim", (s * 4.4, fy + 0.1, 18.0), (2.7, 2.3, 0.25))
        m.box("t_trim", (s * (w / 2 - 1.0), fy - 0.1, 14.15), (2.6, 1.6, 0.3))
        for k in range(3):                                                # tall windows between fluted piers
            x = s * (5.6 + k * 2.7)
            m.box("t_glass", (x, fy - 0.82, 9.6), (1.5, 0.08, 5.6))
            for u in (-0.75, -0.25, 0.25, 0.75):
                m.box("t_steel", (x + u, fy - 0.88, 9.6), (0.06, 0.06, 5.6))
            for q in range(8):
                m.box("t_steel", (x, fy - 0.88, 6.8 + q * 0.8), (1.56, 0.06, 0.06))
            m.box("t_trim", (x, fy - 0.92, 6.65), (1.9, 0.3, 0.2))
            m.box("t_blue", (x, fy - 0.85, 12.85), (1.5, 0.1, 0.7))
            for q in (-0.45, 0.0, 0.45):                                   # a gilt fan over each window
                m.box("g_gold", (x + q, fy - 0.92, 12.85), (0.08, 0.05, 0.6), rot=(0, q * 0.9, 0))
        for k in range(4):
            x = s * (4.25 + k * 2.7)
            m.box("t_ashlar", (x, fy - 0.95, 9.4), (0.8, 0.34, 8.6))
            for e in (-0.22, 0.0, 0.22):
                m.box("t_trim", (x + e, fy - 1.14, 9.4), (0.1, 0.07, 7.8))
            m.box("g_gold", (x, fy - 1.0, 13.75), (0.95, 0.5, 0.16))
    m.box("t_ashlar", (0, fy - 0.3, 14.0), (6.6, 1.8, 12.4))                # the tower
    for z, ww in ((20.3, 5.4), (20.9, 4.0)):
        m.box("t_ashlar", (0, fy - 0.3, z), (ww, 1.6, 0.6))
        m.box("g_gold", (0, fy - 0.3, z + 0.33), (ww + 0.2, 1.8, 0.08))
    for s in (-1, 1):
        for q in range(3):
            m.box("t_blue", (s * (1.75 + q * 0.6), fy - 1.24, 14.6 - q * 0.7), (0.24, 0.12, 9.6 - q * 1.4))
            m.box("g_gold", (s * (1.75 + q * 0.6), fy - 1.26, 19.45 - q * 1.4), (0.34, 0.16, 0.12))
    m.box("t_red", (0, fy - 2.0, 15.0), (1.0, 3.0, 12.0))                  # the blade sign, edged in gilt and bulbs
    m.box("t_red", (0, fy - 3.52, 15.0), (2.2, 0.1, 12.0))
    for s in (-1, 1):
        m.box("g_gold", (s * 1.13, fy - 3.54, 15.0), (0.1, 0.16, 12.1))
        for q in range(24):
            m.box("lamp_bulb", (s * 1.13, fy - 3.64, 9.25 + q * 0.5), (0.12, 0.05, 0.12))
    text(m, "MAJESTIC", 0, fy - 3.57, 15.0, 1.05, "lamp_bulb", vertical=True)
    m.cyl("g_gold", (0, fy - 2.0, 21.0), 1.0, 1.6, sides=16, r1=0.1)
    # the marquee: gilt bands, bulbs round three sides, and a field of lamps underneath
    m.box("t_white", (0, fy - 3.0, 5.0), (20.0, 6.0, 1.6))
    for z in (4.16, 5.84):
        m.box("g_gold", (0, fy - 3.03, z), (20.2, 6.14, 0.1))
    for k in range(40):
        for z in (5.6, 4.4):
            m.box("lamp_bulb", (-9.8 + k * 0.5, fy - 6.03, z), (0.14, 0.05, 0.14))
    for s in (-1, 1):
        for k in range(11):
            for z in (5.6, 4.4):
                m.box("lamp_bulb", (s * 10.03, fy - 0.6 - k * 0.5, z), (0.05, 0.14, 0.14))
        m.box("t_red", (s * 10.02, fy - 3.2, 5.0), (0.06, 4.6, 0.8))
    for i in range(12):
        for j in range(4):
            m.box("lamp_bulb", (-9.35 + i * 1.7, fy - 0.9 - j * 1.4, 4.09), (0.22, 0.22, 0.06))
    m.box("g_black", (0, fy - 6.05, 5.0), (18.0, 0.04, 0.9))
    text(m, "NOW SHOWING", 0, fy - 6.07, 5.0, 0.56, "t_white", depth=0.04)
    for i, x in enumerate((-11.35, -8.65, 8.65, 11.35)):                   # film posters under a lamp each
        m.box("t_ashlar", (x, fy - 0.1, 2.5), (2.2, 0.3, 3.3))
        m.box("g_gold", (x, fy - 0.29, 2.4), (1.7, 0.1, 2.5))
        painting(m, x, fy - 0.33, 2.4, 1.4, 2.1, axis='x', sgn=-1, seed=(712, 716, 721, 725)[i])
        m.box("lamp_bulb", (x, fy - 0.42, 3.78), (1.2, 0.14, 0.08))
        m.box("g_gold", (x, fy - 0.36, 3.88), (1.4, 0.34, 0.1))
    # the ticket booth: a tiled foot, brass and clear glass, a lit gilt roof, a counter with a till inside
    bx, by = -10.0, fy - 3.0
    m.cyl("t_red", (bx, by, 0.0), 1.2, 1.0, sides=8, rot=Matrix.Rotation(math.pi / 8, 4, 'Z'))
    m.cyl("g_gold", (bx, by, 1.0), 1.27, 0.08, sides=8, rot=Matrix.Rotation(math.pi / 8, 4, 'Z'))
    m.cyl("t_wood_old", (bx, by, 1.08), 1.1, 0.04, sides=8, rot=Matrix.Rotation(math.pi / 8, 4, 'Z'))
    for k in range(8):
        a, b = math.pi / 8 + k * math.pi / 4, math.pi / 8 + (k + 1) * math.pi / 4
        p, q = (bx + 1.14 * math.cos(a), by + 1.14 * math.sin(a)), (bx + 1.14 * math.cos(b), by + 1.14 * math.sin(b))
        m.beam("g_gold", (*p, 1.05), (*p, 2.55), 0.07)
        mx, my, th = (p[0] + q[0]) / 2, (p[1] + q[1]) / 2, math.atan2(q[1] - p[1], q[0] - p[0])
        m.box("t_pane", (mx, my, 1.8), (math.hypot(q[0] - p[0], q[1] - p[1]), 0.03, 1.5), rot=(0, 0, th))
    for z, r_, hh, mt in ((2.5, 1.4, 0.4, "t_red"), (2.9, 1.48, 0.08, "g_gold"), (2.98, 1.2, 0.16, "t_red"), (3.14, 0.8, 0.2, "g_gold")):
        m.cyl(mt, (bx, by, z), r_, hh, sides=8, rot=Matrix.Rotation(math.pi / 8, 4, 'Z'))
    m.cyl("lamp_bulb", (bx, by, 2.47), 0.5, 0.03, sides=16)
    text(m, "TICKETS", bx, by - 1.31, 2.7, 0.22, "t_white", depth=0.03)
    m.box("t_steel", (bx + 0.25, by + 0.1, 1.27), (0.36, 0.34, 0.3))        # the till and a roll of tickets
    m.box("t_white", (bx + 0.25, by + 0.02, 1.47), (0.26, 0.05, 0.14), rot=(-0.3, 0, 0))
    m.cyl("t_red", (bx - 0.35, by, 1.12), 0.13, 0.12, sides=16)
    # the brick sides and back: piers with stone caps, a stone foot and band, blind windows, a lit way out each side
    y0_, n = fy + 0.6, 6
    st = (d - 1.2) / n
    for s in (-1, 1):
        m.box("t_stone", (s * (w / 2 + 0.06), 0.4, 0.45), (0.22, d - 0.9, 0.9))
        m.box("t_trim", (s * (w / 2 + 0.05), 0.4, 10.2), (0.24, d - 0.9, 0.35))
        for k in range(n + 1):
            y = y0_ + k * st
            m.box("t_brick", (s * (w / 2 + 0.15), y, h / 2), (0.4, 1.0, h))
            m.box("t_trim", (s * (w / 2 + 0.17), y, h - 0.3), (0.55, 1.2, 0.3))
        for k in range(n):
            y = y0_ + (k + 0.5) * st
            if k == 3:                                                    # the way out: steel doors, a hood and a lamp
                m.box("t_trim", (s * (w / 2 + 0.05), y, 1.4), (0.2, 2.6, 2.8))
                for e in (-0.58, 0.58):
                    m.box("t_green", (s * (w / 2 + 0.14), y + e, 1.3), (0.08, 1.12, 2.5))
                    m.box("t_steel", (s * (w / 2 + 0.2), y + e, 1.1), (0.06, 0.8, 0.06))
                m.box("t_trim", (s * (w / 2 + 0.6), y, 3.0), (1.3, 3.0, 0.14))
                m.box("lamp_bulb", (s * (w / 2 + 0.5), y, 2.9), (0.3, 0.7, 0.06))
            else:
                m.box("t_trim", (s * (w / 2 + 0.03), y, 5.6), (0.12, 3.4, 5.6))
                m.box("t_brick", (s * (w / 2 + 0.08), y, 5.6), (0.08, 3.0, 5.2))
                m.box("t_trim", (s * (w / 2 + 0.12), y, 2.75), (0.3, 3.7, 0.2))
    forecourt(m, w, fy - 2.0, lamps=True, benches=0, planters=4)       # up to the sidewalk, not out into the street (B1586)
    rooftop(m, w, d, h + 0.6, 11)


def stables_outside(m, w, d, HH, doors):
    """The arena stables from outside (B1601): a stone foot, white corner boards and battens, sash windows with boxes of
    flowers, big doors slid open on a rail, lanterns, hay, a trough, a loft door in each gable and two louvered
    cupolas with weathervanes. It was a bare red shed."""
    fy, by_ = -d / 2, d / 2
    for y, gaps in ((fy - 0.06, [(x, dw + 0.4) for x, dw, _ in doors]), (by_ + 0.06, [(-7.0, 3.6)])):
        xa = -w / 2 - 0.06
        for gx, gw in gaps + [(w / 2 + 0.06, 0.0)]:                        # the stone foot, open at each door
            m.box("t_stone", ((xa + gx - gw / 2) / 2, y, 0.275), (gx - gw / 2 - xa, 0.16, 0.55))
            xa = gx + gw / 2
    for s in (-1, 1):
        m.box("t_stone", (s * (w / 2 + 0.06), 0, 0.275), (0.16, d, 0.55))
        for y in (fy, by_):
            m.box("t_white", (s * (w / 2 + 0.02), y, HH / 2 + 0.27), (0.28, 0.28, HH - 0.55))
    m.box("t_white", (0, by_ + 0.05, HH - 0.4), (w + 0.1, 0.1, 0.3))

    def window(x, y, ax, sg, ww=1.5, hh=1.3, z=2.35, box=True):
        def b(mat, u, v, zz, su, sv, sz, rot=(0, 0, 0)):
            m.box(mat, (x + u, y + sg * v, zz) if ax == 'x' else (x + sg * v, y + u, zz), (su, sv, sz) if ax == 'x' else (sv, su, sz), rot=rot)
        b("t_glass", 0, 0.03, z, ww, 0.08, hh)
        for u in (-ww / 2, 0, ww / 2):
            b("t_white", u, 0.08, z, 0.09 if u else 0.05, 0.08, hh + 0.09)
        for zz in (-hh / 2, 0, hh / 2):
            b("t_white", 0, 0.084, z + zz, ww + 0.09, 0.08, 0.09 if zz else 0.05)
        b("t_white", 0, 0.12, z + hh / 2 + 0.12, ww + 0.4, 0.2, 0.14)
        for s in (-1, 1):                                                  # board shutters
            b("t_green", s * (ww / 2 + 0.32), 0.06, z, 0.5, 0.06, hh + 0.05)
            for zz in (-0.45, 0.45):
                b("t_white", s * (ww / 2 + 0.32), 0.1, z + zz, 0.5, 0.03, 0.09)
        if box:
            b("t_wood_old", 0, 0.2, z - hh / 2 - 0.2, ww, 0.28, 0.24)
            for q in range(9):
                u = -ww / 2 + 0.12 + q * (ww - 0.24) / 8
                px, py = (x + u, y + sg * 0.2) if ax == 'x' else (x + sg * 0.2, y + u)
                m.cyl("g_leaf", (px, py, z - hh / 2 - 0.09), 0.09, 0.16, sides=7, r1=0.05)
                m.cyl(("t_red", "t_white", "g_orange")[q % 3], (px, py, z - hh / 2 + 0.06), 0.03, 0.07, sides=8, r1=0.065)
        else:
            b("t_white", 0, 0.12, z - hh / 2 - 0.08, ww + 0.3, 0.2, 0.1)

    for x in (-13.0, -1.0, 2.0, 5.0, 12.4):
        window(x, fy, 'x', -1)
    for x in (-13.0, -1.0, 2.6, 6.2, 9.8, 13.0):
        window(x, by_, 'x', 1, box=False)
    for y in (-5.0, 0.0, 5.0):
        window(-w / 2, y, 'y', -1, box=False)

    def leaf(x, y, sg, ww=1.85, hh=3.45):                                  # a braced door leaf hanging on the rail
        v = y + sg * 0.2
        m.box("t_siding_red", (x, v, hh / 2 + 0.12), (ww, 0.07, hh))
        for u in (-ww / 2 + 0.08, ww / 2 - 0.08):
            m.box("t_white", (x + u, v + sg * 0.05, hh / 2 + 0.12), (0.16, 0.04, hh))
        for zz in (0.2, hh / 2 + 0.12, hh + 0.04):
            m.box("t_white", (x, v + sg * 0.054, zz), (ww, 0.04, 0.16))
        ph = (hh - 0.16) / 2
        for zz in (0.2 + ph / 2, 0.2 + ph * 1.5):
            for e in (-1, 1):
                m.beam("t_white", (x - e * (ww / 2 - 0.1), v + sg * 0.045, zz - ph / 2), (x + e * (ww / 2 - 0.1), v + sg * 0.045, zz + ph / 2), 0.045, 0.12)
        for u in (-ww * 0.3, ww * 0.3):
            m.box("t_iron", (x + u, v, hh + 0.22), (0.08, 0.05, 0.3))
    for y, sg in ((fy, -1), (by_, 1)):
        for s in (-1, 1):
            leaf(-7.0 + s * 2.75, y, sg)
        m.box("t_iron", (-7.0, y + sg * 0.2, 3.95), (7.6, 0.05, 0.09))
        for k in range(5):
            m.box("t_iron", (-10.6 + k * 1.8, y + sg * 0.1, 3.95), (0.08, 0.24, 0.08))

    def lantern(x, y, sg, z=2.6):
        m.beam("t_iron", (x, y, z + 0.5), (x, y + sg * 0.42, z + 0.5), 0.04)
        m.beam("t_iron", (x, y, z + 0.15), (x, y + sg * 0.3, z + 0.48), 0.03)
        m.cyl("t_iron", (x, y + sg * 0.4, z + 0.3), 0.15, 0.16, sides=8, r1=0.03)
        m.cyl("lamp_bulb", (x, y + sg * 0.4, z + 0.06), 0.08, 0.24, sides=10)
        m.cyl("t_iron", (x, y + sg * 0.4, z), 0.13, 0.06, sides=8)
        for q in range(4):
            a = q * math.pi / 2 + math.pi / 4
            m.box("t_iron", (x + 0.11 * math.cos(a), y + sg * 0.4 + 0.11 * math.sin(a), z + 0.18), (0.02, 0.02, 0.28))
    for x in (-11.2, 7.1, 9.9):
        lantern(x, fy, -1)
    for x in (-11.2, -2.6):
        lantern(x, by_, 1)
    # gables: red boards to the ridge, white rakes, a braced loft door under a hoist beam
    for s in (-1, 1):
        gx = s * (w / 2 + 0.36)
        m.prism("t_siding_red", [(-d / 2 - 0.2, HH + 0.32), (d / 2 + 0.2, HH + 0.32), (0, HH + 3.38)], 'x', gx, gx + s * 0.12)
        for e in (-1, 1):
            m.beam("t_white", (gx + s * 0.14, e * (d / 2 + 0.4), HH + 0.3), (gx + s * 0.14, 0, HH + 3.5), 0.12, 0.26)
        m.box("t_white", (gx + s * 0.13, 0, HH + 0.36), (0.12, d + 0.6, 0.2))
        lz = HH + 1.35
        m.box("t_white", (gx + s * 0.13, 0, lz), (0.08, 1.7, 1.7))
        m.box("t_siding_red", (gx + s * 0.18, 0, lz), (0.06, 1.44, 1.44))
        for e in (-1, 1):
            m.beam("t_white", (gx + s * 0.22, -e * 0.68, lz - 0.68), (gx + s * 0.22, e * 0.68, lz + 0.68), 0.04, 0.12)
        m.beam("t_wood_old", (gx, 0, HH + 2.65), (gx + s * 1.1, 0, HH + 2.65), 0.16)
        m.beam("t_iron", (gx + s * 0.95, 0, HH + 2.6), (gx + s * 0.95, 0, HH + 2.1), 0.03)
    # the ridge and two cupolas, each with a weathervane
    rz = HH + 3.5
    m.box("t_trim", (0, 0, rz), (w + 1.0, 0.36, 0.1))
    for cx in (-7.0, 7.0):
        m.box("t_white", (cx, 0, rz + 0.45), (1.7, 1.7, 1.5))
        for s in (-1, 1):
            for q in range(6):
                m.box("t_green", (cx + s * 0.87, 0, rz + 0.35 + q * 0.14), (0.06, 1.1, 0.08), rot=(0, s * 0.5, 0))
                m.box("t_green", (cx, s * 0.87, rz + 0.35 + q * 0.14), (1.1, 0.06, 0.08), rot=(-s * 0.5, 0, 0))
        m.box("t_white", (cx, 0, rz + 1.25), (2.1, 2.1, 0.14))
        m.cyl("t_roof_green", (cx, 0, rz + 1.32), 1.45, 1.05, sides=4, r1=0.05, rot=Matrix.Rotation(math.pi / 4, 4, 'Z'))
        m.beam("t_iron", (cx, 0, rz + 2.3), (cx, 0, rz + 3.5), 0.04)
        m.beam("t_iron", (cx - 0.7, 0, rz + 3.1), (cx + 0.7, 0, rz + 3.1), 0.035)
        m.cyl("t_iron", (cx + 0.7, 0, rz + 3.1), 0.1, 0.24, sides=8, r1=0.0, rot=RY(90))
        m.box("t_iron", (cx - 0.72, 0, rz + 3.1), (0.3, 0.02, 0.24))
        m.cyl("g_gold", (cx, 0, rz + 3.45), 0.1, 0.16, sides=12)
    # beside the doors: straw bales, a trough on stone feet, flower barrels, and a gilt horseshoe on the board
    for k, (x, z, r_) in enumerate(((-13.4, 0.23, 0.05), (-12.2, 0.23, -0.04), (-12.8, 0.68, 0.1))):
        m.box("t_hay", (x, fy - 0.75, z), (1.05, 0.55, 0.45), rot=(0, 0, r_))
        for e in (-0.27, 0.27):
            m.box("g_tan", (x + e * math.cos(r_), fy - 0.75 + e * math.sin(r_), z), (0.025, 0.565, 0.465), rot=(0, 0, r_))
    tx, ty = 0.5, fy - 0.75
    for s in (-1, 1):
        m.box("t_stone", (tx + s * 0.75, ty, 0.12), (0.25, 0.6, 0.24))
        m.box("t_steel", (tx + s * 1.1, ty, 0.5), (0.05, 0.62, 0.52))
        m.box("t_steel", (tx, ty + s * 0.3, 0.5), (2.2, 0.05, 0.52))
    m.box("t_steel", (tx, ty, 0.27), (2.2, 0.6, 0.06))
    m.box("t_water", (tx, ty, 0.66), (2.14, 0.55, 0.02))
    for x in (6.6, 10.4):
        for z, r0, r1 in ((0.0, 0.3, 0.36), (0.32, 0.36, 0.3)):
            m.cyl("t_wood_old", (x, fy - 0.6, z), r0, 0.32, sides=16, r1=r1)
        for z in (0.12, 0.5):
            m.cyl("t_iron", (x, fy - 0.6, z), 0.36, 0.05, sides=16)
        m.cyl("g_leaf", (x, fy - 0.6, 0.62), 0.32, 0.3, sides=12, r1=0.16)
        for q in range(12):
            a, r_ = q * 2.4, 0.08 + 0.018 * q
            m.cyl(("t_red", "t_white", "g_orange")[q % 3], (x + r_ * math.cos(a), fy - 0.6 + r_ * math.sin(a), 0.92 - r_ * 0.7), 0.03, 0.08, sides=8, r1=0.07)


@landmark("LM_Cinema", "Majestic Cinema")
def cinema(m):
    w, d, h = 26.0, 40.0, 14.0
    LD, LH, T = 12.0, 4.6, 0.4                         # the lobby: depth behind the front, height, wall thickness
    y0 = -d / 2                                        # the front wall line
    doors = [(-4.5 + k * 3, 2.2, 2.9) for k in range(4)]
    m.box("t_brick", (0, (y0 + LD + d / 2) / 2, h / 2), (w, d - LD, h))     # the auditorium block
    for sx in (-1, 1):                                                    # lobby side walls
        m.box("t_brick", (sx * (w / 2 - T / 2), y0 + LD / 2, h / 2), (T, LD, h))
    front_band(m, "t_brick", w - 2 * T, y0 + T / 2, 0.0, h, T, doors)
    m.box("t_brick", (0, y0 + LD / 2, (LH + h) / 2 + 0.2), (w - 2 * T, LD - T, h - LH - 0.4))   # above the lobby
    m.box("c_concrete", (0, 0, h + 0.3), (w + 0.6, d + 0.6, 0.6))
    cinema_outside(m, w, d, h)                                             # B1601
    for x, dw, dh in doors:                                               # gold door frames, glass transoms over them
        m.box("g_gold", (x, y0 - 0.06, dh + 0.1), (dw + 0.3, 0.16, 0.2))
        for sx in (-1, 1):
            m.box("g_gold", (x + sx * (dw / 2 + 0.08), y0 - 0.06, dh / 2), (0.16, 0.14, dh))
        m.box("t_pane", (x, y0 - 0.02, dh + 0.55), (dw, 0.05, 0.7))          # clear (t_glass reads black)
        for sx in (-1, 1):                                                 # glass leaves standing open inward
            lx = x + sx * (dw / 2 - 0.03)
            m.box("t_pane", (lx, y0 + T + 0.55, dh / 2), (0.04, 1.0, dh - 0.1))
            m.box("g_gold", (lx, y0 + T + 0.55, 0.06), (0.06, 1.05, 0.12))
            m.box("g_gold", (lx, y0 + T + 0.55, dh - 0.06), (0.06, 1.05, 0.12))
            m.box("g_gold", (lx, y0 + T + 1.02, dh / 2), (0.06, 0.08, dh))
    # ---- the lobby inside (B674 landmark interiors): red carpet, a candy counter, posters, the doors to the screen
    iw = w - 2 * T
    ly0, ly1 = y0 + T, y0 + LD
    lc = (ly0 + ly1) / 2
    m.box("t_carpet_cinema", (0, lc, 0.03), (iw, LD - T, 0.04))   # B1398: a woven gold-and-navy deco carpet, not flat red
    # a picture-palace carpet (B760 realism): a dark border with a gold pinstripe, and small gold and blue lozenges
    # set on a diagonal grid, instead of a plain red slab with stripes
    cl = LD - T
    for sx in (-1, 1):
        m.box("g_black", (sx * (iw / 2 - 0.25), lc, 0.052), (0.5, cl, 0.004))
        m.box("g_gold", (sx * (iw / 2 - 0.58), lc, 0.053), (0.05, cl - 1.1, 0.004))
    for sy, yy in ((-1, ly0), (1, ly1)):
        m.box("g_black", (0, yy - sy * 0.25, 0.052), (iw - 1.0, 0.5, 0.004))
        m.box("g_gold", (0, yy - sy * 0.58, 0.053), (iw - 1.1, 0.05, 0.004))
    m.box("t_plaster_rose", (0, lc, LH + 0.05), (iw, LD - T, 0.1))       # ceiling
    for sx in (-1, 1):
        m.box("t_plaster_rose", (sx * (iw / 2 - 0.02), lc, LH / 2), (0.03, LD - T, LH))
        m.box("t_wood_old", (sx * (iw / 2 - 0.05), lc, 0.5), (0.06, LD - T, 1.0))
        for k in range(3):                                                # lit poster cases on the side walls
            y = ly0 + 2.0 + k * 3.2
            m.box("g_gold", (sx * (iw / 2 - 0.08), y, 2.0), (0.08, 1.4, 2.0))
            m.box(("t_blue", "t_green", "g_orange", "t_red")[(k + (sx > 0)) % 4], (sx * (iw / 2 - 0.13), y, 2.0), (0.02, 1.15, 1.75))
            m.box("lamp_bulb", (sx * (iw / 2 - 0.15), y, 3.12), (0.06, 0.8, 0.06))
    front_band(m, "t_plaster_rose", iw, ly1 - 0.02, 0.0, LH, 0.03, [])
    for x in (-6.0, 6.0):                                                 # padded doors to the auditorium
        m.box("g_gold", (x, ly1 - 0.06, 1.35), (2.7, 0.08, 2.7))
        for sx in (-1, 1):
            m.box("t_red", (x + sx * 0.62, ly1 - 0.1, 1.3), (1.18, 0.06, 2.5))
            m.cyl("g_gold", (x + sx * 0.12, ly1 - 0.14, 1.2), 0.04, 0.5, sides=6)
            lx = x + sx * 0.62                                     # B1273: buttoned leather with a brass stud border
            for r in range(8):
                for c in range(3):
                    bu = -0.36 + c * 0.36 + (0.18 if r % 2 else 0.0)
                    if abs(bu) < 0.45:
                        m.cyl("t_red", (lx + bu, ly1 - 0.13, 0.35 + r * 0.28), 0.022, 0.02, sides=6, rot=RXq(90))
                        m.cyl("g_black", (lx + bu, ly1 - 0.135, 0.35 + r * 0.28), 0.01, 0.02, sides=6, rot=RXq(90))
            for r in range(9):
                for u in (-0.53, 0.53):
                    m.cyl("g_gold", (lx + u, ly1 - 0.135, 0.15 + r * 0.29), 0.016, 0.02, sides=6, rot=RXq(90))
            for q in range(6):
                for zz in (0.1, 2.5):
                    m.cyl("g_gold", (lx - 0.45 + q * 0.18, ly1 - 0.135, zz), 0.016, 0.02, sides=6, rot=RXq(90))
            m.cyl("g_gold", (lx, ly1 - 0.14, 1.95), 0.17, 0.03, sides=16, rot=RXq(90))   # a porthole
            m.cyl("t_pane", (lx, ly1 - 0.16, 1.95), 0.13, 0.03, sides=16, rot=RXq(90))
        m.box("t_white", (x, ly1 - 0.08, 2.95), (1.4, 0.03, 0.3))
        text(m, "SCREEN  " + ("A" if x < 0 else "B"), x, ly1 - 0.12, 2.95, 0.18, "g_black", depth=0.02)
    # the candy counter between the screen doors: a glass case of sweets and the popcorn machine
    cy = ly1 - 2.2
    m.box("t_red", (0, cy, 0.5), (5.0, 0.8, 1.0))
    m.box("g_gold", (0, cy - 0.41, 0.5), (5.0, 0.02, 0.06))
    m.box("t_pane", (0, cy, 1.25), (4.8, 0.7, 0.5))
    # B1293: candy stood up in trays on two glass tiers, with jars of sweets on the top tier (it was twelve flat
    # coloured slabs in Unity run 51719169505)
    import random as _rc
    rc = _rc.Random(1293)
    cols = ("t_red", "g_orange", "t_blue", "t_green", "t_white", "g_gold", "t_red", "g_cream")
    m.box("t_pane", (-0.4, cy, 1.26), (3.9, 0.62, 0.012))                    # glass shelf
    for tier, (tz, ty, ok) in enumerate(((1.03, cy - 0.12, 10), (1.27, cy + 0.1, 8))):
        for k in range(ok):
            tx = -2.1 + 0.15 + k * (3.6 / ok) + (0 if tier == 0 else 0.1)
            if tier == 0 or k % 3 != 1:
                m.box("g_black", (tx, ty, tz + 0.012), (3.6 / ok - 0.04, 0.3, 0.02))    # a tray
                col = cols[rc.randrange(len(cols))]
                for q in range(4):
                    for r in range(2):
                        m.box(col, (tx - 0.1 + q * 0.065, ty - 0.07 + r * 0.14, tz + 0.08), (0.055, 0.025, 0.11),
                              rot=(rc.uniform(-0.12, 0.0), 0, rc.uniform(-0.05, 0.05)))
                        m.box("t_white", (tx - 0.1 + q * 0.065, ty - 0.07 + r * 0.14 - 0.014, tz + 0.09),
                              (0.04, 0.004, 0.035))                                    # the label
            else:                                                                     # a jar of sweets
                m.cyl("t_steel", (tx, ty, tz + 0.01), 0.09, 0.02, sides=14)
                for q in range(14):
                    a_, rr = rc.uniform(0, 6.28), rc.uniform(0, 0.065)
                    m.box(cols[q % len(cols)], (tx + math.cos(a_) * rr, ty + math.sin(a_) * rr, tz + 0.04 + rc.uniform(0, 0.1)),
                          (0.03, 0.03, 0.03), rot=(rc.uniform(0, 3), rc.uniform(0, 3), 0))
                m.cyl("t_pane", (tx, ty, tz + 0.02), 0.085, 0.18, sides=14)
                m.cyl("g_gold", (tx, ty, tz + 0.2), 0.06, 0.03, sides=14)
    m.box("t_red", (-1.9, cy, 1.85), (0.7, 0.55, 0.15))
    m.box("t_pane", (-1.9, cy, 2.25), (0.66, 0.52, 0.7))
    # B1291: popcorn kernels heaped in the case under a steel kettle and a warm lamp (it was one white lump in
    # Unity run 51714804560)
    import random as _rp
    rp = _rp.Random(1291)
    for q in range(70):
        u, v = rp.uniform(-1, 1), rp.uniform(-1, 1)
        if u * u + v * v > 1:
            continue
        hz = 0.2 * (1 - (u * u + v * v)) * rp.uniform(0.6, 1.0)
        m.box(rp.choice(("t_white", "g_cream", "g_cream")), (-1.9 + u * 0.29, cy + v * 0.22, 1.96 + hz),
              (0.05, 0.045, 0.045), rot=(rp.uniform(0, 3), rp.uniform(0, 3), rp.uniform(0, 3)))
    m.box("g_cream", (-1.9, cy, 1.95), (0.62, 0.48, 0.04))
    m.cyl("t_steel", (-1.9, cy, 2.38), 0.13, 0.12, sides=14, r1=0.11)                   # kettle
    rod(m, "t_steel", (-1.9, cy, 2.5), (-1.9, cy, 2.6), 0.015, 0.015, sides=6)
    m.box("lamp_bulb", (-1.9, cy, 2.585), (0.4, 0.06, 0.02))                             # warm lamp under the roof
    m.box("t_red", (-1.9, cy, 2.65), (0.72, 0.58, 0.1))
    # counter detail: a dark recessed kick, a polished wood top under the case, four raised front panels with
    # brass edging, brass corner posts on the popcorn machine, and soft floor shade
    m.box("g_black", (0, cy - 0.36, 0.06), (5.02, 0.1, 0.12))
    m.box("t_wood", (0, cy - 0.02, 1.01), (5.12, 0.88, 0.04))
    for k in range(4):
        px_ = -1.875 + k * 1.25
        m.box("t_red", (px_, cy - 0.42, 0.55), (1.05, 0.03, 0.6))
        for q in (-1, 1):
            m.box("g_gold", (px_ + q * 0.53, cy - 0.44, 0.55), (0.03, 0.02, 0.64))
            m.box("g_gold", (px_, cy - 0.44, 0.55 + q * 0.31), (1.09, 0.02, 0.03))
    for qx in (-1, 1):
        for qy in (-1, 1):
            m.box("g_gold", (-1.9 + qx * 0.33, cy + qy * 0.26, 2.25), (0.03, 0.03, 0.72))
    shade(m, 0, cy, 0.0, 5.0, 0.8, layers=3)
    m.box("t_white", (0, ly1 - 0.08, 3.7), (5.4, 0.04, 0.8))             # the price board over the counter
    text(m, "REFRESHMENTS", 0, ly1 - 0.12, 3.7, 0.34, "t_red", depth=0.02)   # B1465: as a picture-house stand reads ("CANDY POPCORN" read as one odd product)
    # velvet ropes, benches, and a chandelier of bulbs in the middle
    for k in range(5):
        x = -4.0 + k * 2.0
        m.cyl("g_gold", (x, cy - 2.4, 0), 0.15, 0.05, sides=10)
        m.cyl("g_gold", (x, cy - 2.4, 0), 0.035, 0.95, sides=8)
        m.cyl("g_gold", (x, cy - 2.4, 0.95), 0.06, 0.08, sides=10, r1=0.03)
        if k < 4:                                                  # B1273: the rope sags between the posts
            pts = [(x + 2.0 * t / 8, cy - 2.4, 0.88 - 0.2 * math.sin(math.pi * t / 8)) for t in range(9)]
            for a_, b_ in zip(pts, pts[1:]):
                rod(m, "t_red", a_, b_, 0.03, sides=8)
    for sx in (-1, 1):
        m.box("t_red", (sx * (iw / 2 - 0.6), ly0 + 1.8, 0.42), (0.6, 2.4, 0.18))
        m.box("t_wood_old", (sx * (iw / 2 - 0.6), ly0 + 1.8, 0.17), (0.5, 2.3, 0.34))
    m.cyl("g_gold", (0, lc - 1.0, LH - 0.5), 1.1, 0.12, sides=16)
    m.box("g_gold", (0, lc - 1.0, LH - 0.2), (0.04, 0.04, 0.6))
    for k in range(12):
        a_ = 2 * math.pi * k / 12
        m.box("lamp_bulb", (math.cos(a_) * 1.05, lc - 1.0 + math.sin(a_) * 1.05, LH - 0.58), (0.1, 0.1, 0.1))
    # realism pass: popcorn tubs and cups on the counter, a "NOW SHOWING" board, a horse film standee, a drinks
    # fridge and a waste bin by the screen doors
    for k in range(4):
        m.cyl(("t_red", "t_white")[k % 2], (0.6 + k * 0.4, cy - 0.15, 1.32), 0.1, 0.25, sides=10, r1=0.13)
        m.cyl("g_gold", (0.6 + k * 0.4, cy - 0.15, 1.57), 0.11, 0.06, sides=10)
    m.box("g_black", (0, ly1 - 0.06, LH - 1.2 if LH > 5 else 3.0), (4.0, 0.04, 0.5))
    text(m, "NOW SHOWING", 0, ly1 - 0.09, LH - 1.2 if LH > 5 else 3.0, 0.26, "g_gold", depth=0.01)
    sx_, sy_ = -(iw / 2 - 2.2), ly0 + 3.6                                  # a cardboard standee of a film horse
    m.box("t_white", (sx_, sy_, 0.05), (1.0, 0.4, 0.1))
    m.box("g_leather", (sx_, sy_, 1.2), (1.4, 0.03, 0.7))
    m.box("g_leather", (sx_ + 0.6, sy_, 1.65), (0.35, 0.03, 0.6), rot=(0, math.radians(-30), 0))
    for e in (-0.5, -0.25, 0.3, 0.55):
        m.box("g_leather", (sx_ + e, sy_, 0.55), (0.1, 0.03, 0.75))
    m.box("t_red", (sx_, sy_ - 0.02, 0.15), (1.2, 0.02, 0.2))
    # drinks fridge (B1276: was a plain white box): a red cabinet with a lit header, steel shelves of bottles and
    # cans behind a glass door in a steel frame
    FX, FY = 2.9, cy
    m.box("t_red", (FX, FY + 0.33, 0.95), (0.8, 0.04, 1.9))                      # back
    for e in (-1, 1):
        m.box("t_red", (FX + e * 0.38, FY, 0.95), (0.04, 0.7, 1.9))               # sides
    m.box("t_red", (FX, FY, 0.06), (0.8, 0.7, 0.12))
    m.box("t_red", (FX, FY, 1.84), (0.8, 0.7, 0.12))
    m.box("lamp_panel", (FX, FY - 0.351, 1.78), (0.66, 0.01, 0.1))                # the lit header strip
    m.box("g_black", (FX, FY + 0.3, 0.95), (0.7, 0.01, 1.6))
    for j in range(4):
        zz = 0.2 + j * 0.4
        m.box("t_steel", (FX, FY, zz), (0.72, 0.62, 0.02))
        for q in range(6):
            mt = ("t_red", "t_green", "g_orange", "t_blue", "t_pane", "g_tan")[(q + j) % 6]
            if j % 2:
                m.cyl(mt, (FX - 0.28 + q * 0.11, FY - 0.15, zz + 0.01), 0.033, 0.12, sides=8)      # cans
            else:
                m.cyl(mt, (FX - 0.28 + q * 0.11, FY - 0.15, zz + 0.01), 0.03, 0.22, sides=6)       # bottles
                m.cyl(mt, (FX - 0.28 + q * 0.11, FY - 0.15, zz + 0.23), 0.012, 0.07, sides=6)
    m.box("t_pane", (FX, FY - 0.36, 0.95), (0.72, 0.02, 1.6))
    for e in (-1, 1):
        m.box("t_steel", (FX + e * 0.36, FY - 0.37, 0.95), (0.05, 0.03, 1.66))
        m.box("t_steel", (FX, FY - 0.37, 0.95 + e * 0.81), (0.72, 0.03, 0.05))
    m.box("t_steel", (FX + 0.3, FY - 0.4, 1.0), (0.03, 0.03, 0.5))                # handle
    for x in (-3.2, 3.2):
        m.cyl("g_black", (x, ly1 - 0.6, 0.0), 0.22, 0.8, sides=10)
    # a picture palace, not a pink box: film posters in the lit cases, a wood dado and gilt rail on the back wall,
    # fluted deco pilasters, a gilt cornice and a stepped ceiling with rings of bulbs
    for sx in (-1, 1):
        for k in range(3):
            painting(m, sx * (iw / 2 - 0.15), ly0 + 2.0 + k * 3.2, 2.0, 1.1, 1.7, axis='y', sgn=-sx, seed=710 + k * 2 + (sx > 0))
        m.box("g_gold", (sx * (iw / 2 - 0.09), lc, 1.02), (0.05, LD - T, 0.05))
        m.box("g_gold", (sx * (iw / 2 - 0.1), lc, LH - 0.2), (0.14, LD - T, 0.2))
    for xa, xb in ((-iw / 2 + 0.1, -7.5), (-4.5, -2.6), (2.6, 4.5), (7.5, iw / 2 - 0.1)):
        m.box("t_wood_old", ((xa + xb) / 2, ly1 - 0.07, 0.5), (xb - xa, 0.06, 1.0))
        m.box("g_gold", ((xa + xb) / 2, ly1 - 0.11, 1.02), (xb - xa, 0.05, 0.05))
    m.box("g_gold", (0, ly1 - 0.1, LH - 0.2), (iw - 0.2, 0.14, 0.2))
    m.box("g_gold", (0, ly0 + 0.1, LH - 0.2), (iw - 0.2, 0.14, 0.2))
    for px in (-9.6, -3.5, 3.5, 9.6):                                     # fluted pilasters between the doors
        m.box("t_plaster", (px, ly1 - 0.1, LH / 2 - 0.1), (0.5, 0.14, LH - 0.2))
        for q in (-0.14, 0.0, 0.14):
            m.box("g_gold", (px + q, ly1 - 0.18, LH / 2), (0.03, 0.02, LH - 1.4))
        m.box("g_gold", (px, ly1 - 0.12, LH - 0.5), (0.7, 0.2, 0.2))
    for r_, zz in ((4.2, LH - 0.06), (3.0, LH - 0.14)):                   # the stepped ceiling
        m.cyl("t_plaster", (0, lc - 1.0, zz - 0.08), r_, 0.08, sides=36)
        m.cyl("g_gold", (0, lc - 1.0, zz - 0.1), r_ + 0.06, 0.03, sides=36)
    for k in range(20):
        a_ = 2 * math.pi * k / 20
        m.box("lamp_bulb", (math.cos(a_) * 3.6, lc - 1.0 + math.sin(a_) * 3.6, LH - 0.16), (0.1, 0.1, 0.06))
    LAMPS["LM_Cinema"] = [(0.0, lc - 1.0, LH - 0.8), (0.0, cy - 0.6, LH - 0.6)]
    LAMPS["LM_Cinema:floor"] = 0.0
    return w, d + 14, 21.0


def ice_outside(m):
    """The rink itself (B1559): one sheet of ice with its lines, boards that follow the rounded ends with a gate by the
    skate hut, an arched roof on white trusses with lights on wires, a stand to watch from and the resurfacer."""
    CY, L, r = 2.0, 17.0, 10.2
    def loop(rad, n=16):                                                  # round the rink from the front right corner
        out = []
        for sx in (1, -1):
            out += [(sx * L + rad * math.cos(a), CY + rad * math.sin(a)) for a in
                    [(-math.pi / 2 if sx > 0 else math.pi / 2) + math.pi * k / n for k in range(n + 1)]]
        return out
    m.poly("t_ice", [(x, y, 0.262) for x, y in loop(10.1)])
    def line(mat, x, w):                                                 # across the ice, as far as the boards
        m.box(mat, (x, CY, 0.262), (w, 20.1, 0.012))
    line("t_red", 0.0, 0.3)
    for sx in (-1, 1):
        line("t_blue", sx * 7.0, 0.3)
        m.box("t_red", (sx * 22.0, CY, 0.262), (0.08, 17.4, 0.012))
        for sy in (-1, 1):
            annulus(m, "t_red", sx * 15.5, CY + sy * 5.0, 2.2, 2.28, 0.26, 0.268, n=32)
            m.cyl("t_red", (sx * 15.5, CY + sy * 5.0, 0.26), 0.25, 0.008, sides=20)
    annulus(m, "t_blue", 0, CY, 2.7, 2.78, 0.26, 0.27, n=36)
    pts = loop(r) + loop(r)[:1]
    gate = (3.0, 5.0)                                                    # opposite the hut's back door
    runs = []
    for (xa, ya), (xb, yb) in zip(pts, pts[1:]):
        if abs(ya - yb) < 1e-6 and ya < CY:                               # the front straight, from left to right
            for a, b in ((-L, gate[0]), (gate[1], L)):
                n = max(1, int(round((b - a) / 2.4)))
                runs += [((a + (b - a) * k / n, ya), (a + (b - a) * (k + 1) / n, ya)) for k in range(n)]
        elif abs(ya - yb) < 1e-6:
            runs += [((xa + (xb - xa) * k / 14, ya), (xa + (xb - xa) * (k + 1) / 14, ya)) for k in range(14)]
        else:
            runs.append(((xa, ya), (xb, yb)))
    for (xa, ya), (xb, yb) in runs:
        cx, cy, ln, th = (xa + xb) / 2, (ya + yb) / 2, math.hypot(xb - xa, yb - ya), math.atan2(yb - ya, xb - xa)
        m.box("t_white", (cx, cy, 0.75), (ln + 0.03, 0.14, 1.1), rot=(0, 0, th))
        m.box("g_gold", (cx, cy, 0.33), (ln + 0.035, 0.17, 0.2), rot=(0, 0, th))
        m.box("t_blue", (cx, cy, 1.33), (ln + 0.04, 0.2, 0.08), rot=(0, 0, th))
        m.box("t_steel", (xa, ya, 0.72), (0.06, 0.19, 1.1), rot=(0, 0, th))
        if abs(cx) > L:                                                   # clear screens round the ends
            m.box("t_pane", (cx, cy, 2.05), (ln, 0.03, 1.36), rot=(0, 0, th))
            m.box("t_steel", (xa, ya, 2.05), (0.05, 0.05, 1.4))
            m.box("t_steel", (cx, cy, 2.75), (ln + 0.03, 0.05, 0.05), rot=(0, 0, th))
    for x in gate:
        m.box("t_steel", (x, CY - r, 0.78), (0.16, 0.24, 1.18))
    m.box("t_white", (gate[1] + 0.06, CY - r - 0.98, 0.75), (0.08, 1.8, 1.0))             # the gate, standing open
    m.box("t_blue", (gate[1] + 0.06, CY - r - 0.98, 1.29), (0.12, 1.86, 0.08))
    m.box("g_leather", (4.0, -10.7, 0.21), (2.0, 4.6, 0.03))                              # matting from the hut to the ice
    # the roof: five white arches, purlins, a smooth curve of steel sheet and its gutters
    A, Zc, H, N = 14.0, 9.2, 3.4, 24
    arc = lambda t, d=0.0: (CY + (A + d) * math.cos(t), Zc + (H + d) * math.sin(t))
    T = [math.pi * q / N for q in range(N + 1)]
    for i in range(5):
        x = -24 + i * 12
        for sy in (-1, 1):
            y = CY + sy * A
            m.box("t_ashlar", (x, y, 0.55), (0.9, 0.9, 0.7))
            m.box("t_trim", (x, y, 0.93), (0.98, 0.98, 0.08))
            m.cyl("t_white", (x, y, 0.95), 0.2, 8.3, sides=16)
            m.cyl("t_blue", (x, y, 0.97), 0.26, 0.2, sides=16)
        for d, w in ((0.0, 0.22), (-0.9, 0.14)):
            for a, b in zip(T, T[1:]):
                m.beam("t_white", (x, *arc(a, d)), (x, *arc(b, d)), w)
        for k in range(1, N):
            m.beam("t_white", (x, *arc(T[k], 0.0)), (x, *arc(T[k] + (0.065 if k % 2 else -0.065), -0.9)), 0.07)
    for k in range(1, N, 2):
        y, z = arc(T[k])
        m.box("t_white", (0, y, z + 0.13), (50.0, 0.1, 0.14))
    for a, b in zip(T, T[1:]):
        (y0, z0), (y1, z1) = arc(a, 0.24), arc(b, 0.24)
        m.prism("t_corr", [(y0, z0), (y1, z1), (y1, z1 + 0.07), (y0, z0 + 0.07)], 'x', -25.2, 25.2)
        for sx in (-1, 1):
            m.beam("t_blue", (sx * 25.24, y0, z0), (sx * 25.24, y1, z1), 0.08, 0.36)
    for sy in (-1, 1):
        m.box("t_blue", (0, CY + sy * (A + 0.32), Zc + 0.05), (50.5, 0.2, 0.36))
    # lights: bowls under the arches, and bulbs along sagging wires between them
    for x in (-18, -6, 6, 18):
        for y in (-3.0, 7.0):
            m.box("t_steel", (x, y, 10.6), (0.05, 0.05, 1.4))
            m.cyl("t_steel", (x, y, 9.68), 0.42, 0.26, sides=20, r1=0.16)
            m.cyl("lamp_panel", (x, y, 9.65), 0.38, 0.03, sides=20)
    for y in (-9.0, 2.0, 13.0):
        for i in range(4):
            q = [(-24 + i * 12 + 1.5 * k, y, 8.2 - 0.9 * (1 - ((k - 4) / 4.0) ** 2)) for k in range(9)]
            for a, b in zip(q, q[1:]):
                m.beam("t_iron", a, b, 0.025)
            for a in q[1:-1]:
                m.cyl("lamp_bulb", (a[0], a[1], a[2] - 0.2), 0.07, 0.17, sides=8, r1=0.04)
        for i in range(5):                                               # its hangers from the arches
            t = math.acos((y - CY) / A)
            m.beam("t_iron", (-24 + i * 12, y, 8.2), (-24 + i * 12, y, arc(t, -0.9)[1]), 0.03)
    # the name on the front of the roof
    m.box("t_steel", (0, CY - A - 0.45, 9.0), (24.6, 0.12, 0.12))
    m.box("t_steel", (0, CY - A - 0.45, 7.7), (24.6, 0.12, 0.12))
    m.box("t_white", (0, CY - A - 0.5, 8.35), (12.4, 0.12, 2.0))
    m.box("t_blue", (0, CY - A - 0.56, 8.35), (12.1, 0.12, 1.7))
    text(m, "ICE RINK", 0, CY - A - 0.64, 8.35, 1.1, "t_white", depth=0.05)
    # a stand of three rows behind the far boards
    for q in range(3):
        y, z = 17.3 + q * 0.95, 0.62 + q * 0.42
        m.box("t_wood", (0, y, z - 0.03), (20.0, 0.42, 0.06))
        m.box("t_blue", (0, y - 0.24, z - 0.05), (20.0, 0.04, 0.12))
        if q:
            m.box("t_steel", (0, y - 0.475, z - 0.46), (20.0, 0.5, 0.05))
        for k in range(6):
            m.box("t_steel", (-9.8 + k * 3.92, y, (z + 0.14) / 2), (0.08, 0.3, z - 0.26))
        for a, b in ((-9.8, -0.8), (0.8, 9.8)):
            seats_along(a, y, b, y, z, 0.0, -1.0, 0.42, z - 0.2 if q == 0 else 0.42, back=False)
    m.box("t_steel", (0, 19.75, 1.95), (20.0, 0.06, 0.06))
    for k in range(11):
        m.box("t_steel", (-9.97 + k * 1.994, 19.75, 1.08), (0.06, 0.06, 1.76))
    # the resurfacer, parked by the front boards
    x, y = -14.5, -10.4
    m.box("t_white", (x, y, 1.05), (3.2, 1.6, 0.9))
    m.box("t_blue", (x, y, 0.82), (3.24, 1.64, 0.16))
    m.box("t_white", (x - 0.7, y, 1.75), (1.76, 1.54, 0.6))
    m.box("t_steel", (x - 1.95, y, 0.55), (0.8, 2.0, 0.5))
    m.box("g_leather", (x + 0.75, y, 1.72), (0.5, 0.6, 0.12))
    m.box("g_leather", (x + 0.52, y, 2.0), (0.1, 0.6, 0.6))
    rod(m, "t_iron", (x + 1.45, y, 1.5), (x + 1.25, y, 1.95), 0.03, 0.03, sides=6)
    m.cyl("t_iron", (x + 1.23, y, 1.95), 0.2, 0.04, sides=16)
    for ex in (-1.0, 1.05):
        for ey in (-0.78, 0.78):
            m.cyl("t_iron", (x + ex, y + ey - 0.12, 0.6), 0.4, 0.24, sides=20, rot=RXq(-90))
            m.cyl("t_steel", (x + ex, y + ey - 0.13, 0.6), 0.2, 0.26, sides=16, rot=RXq(-90))
    # the forecourt either side of the hut
    for sx in (-1, 1):
        lawn(m, sx * 18.6, -18.2, 13.6, 6.2, trees=((-4.2, 0.4, "TreeA", 0.5), (4.4, 0.6, "TreeA", 0.55)), z=0.2)
        flower_round(m, sx * 18.6, -18.2, 0.34, 1.5, seed=3 + sx)
        benches(m, sx * 12.9, -13.9, 0.2, 1)
        college_lamp(m, sx * 10.2, -20.6, 0.2)
        night_lamp(sx * 10.2, -20.6, 0.2, 3.1)
    for x in (-18.0, 0.0, 18.0):
        night_lamp(x, 2.0, 0.27, 9.0, halo=False)


@landmark("LM_IceRink", "City Ice Rink")
def ice_rink(m):
    w, d = 56.0, 44.0
    m.box("c_pave", (0, 0, 0.1), (w, d, 0.2))
    ice_outside(m)
    # skate hire hut you walk through (B760): street door in front, rink door at the back; skate counter, shoe
    # cubbies, benches to lace up, a cocoa stand and lockers
    hx0, hx1, hy0, hy1 = hall(m, "LM_IceRink", 16.0, 6.6, 0.2, 3.8, [(0.0, 1.8, 2.5)], outer="t_wood", inner="t_wood_old",
                              floor="t_wood", ceil="t_ceiling", T=0.25, cy=-16.5, top=0.3,
                              base="c_pave", back=[(4.0, 2.0, 2.5)], lamps=[(-4.0, -16.5, 3.0), (4.0, -16.5, 3.0)])
    # the hut from outside (B1559): a gable roof on white barge boards, corner boards, framed windows with shutters,
    # a name over the door and lanterns either side
    m.prism("t_roof_red", [(-8.6, 4.28), (8.6, 4.28), (0, 6.4)], 'y', -20.2, -12.8)
    for y, e in ((-20.22, -1), (-12.78, 1)):
        m.prism("t_wood", [(-8.0, 4.32), (8.0, 4.32), (0, 6.2)], 'y', min(y, y + e * 0.05), max(y, y + e * 0.05))
        for sx in (-1, 1):
            m.beam("t_white", (sx * 8.75, y + e * 0.06, 4.24), (0, y + e * 0.06, 6.44), 0.12, 0.24)
    for y in (-20.02, -12.98):
        m.box("t_white", (0, y, 4.08), (16.8, 0.5, 0.42))
    for sx in (-1, 1):
        m.box("t_white", (sx * 8.13, -16.5, 4.08), (0.5, 7.5, 0.42))
        for y in (-19.8, -13.2):
            m.box("t_white", (sx * 8.0, y, 2.05), (0.3, 0.3, 3.7))
        m.box("t_ashlar", (sx * 8.02, -16.5, 0.42), (0.12, 6.4, 0.44))
        for y in (-18.0, -15.0):
            m.box("t_white", (sx * 8.03, y, 2.2), (0.1, 1.5, 1.5))
            m.box("t_glass", (sx * 8.06, y, 2.2), (0.08, 1.3, 1.3))
            m.box("t_white", (sx * 8.09, y, 2.2), (0.06, 0.07, 1.3))
    for a, b in ((-7.9, -1.25), (1.25, 7.9)):
        m.box("t_ashlar", ((a + b) / 2, -19.84, 0.42), (b - a, 0.12, 0.44))
    for sx in (-1, 1):
        m.box("t_white", (sx * 1.02, -19.86, 1.45), (0.18, 0.14, 2.5))
        wall_lantern(m, sx * 1.7, -19.83, 2.5, base=0.2)
        m.box("t_green", (sx * 6.0 + 1.5, -19.86, 2.2), (0.42, 0.06, 1.66))
        m.box("t_green", (sx * 6.0 - 1.5, -19.86, 2.2), (0.42, 0.06, 1.66))
        for z in (1.36, 3.04):
            m.box("t_white", (sx * 6.0, -19.88, z), (2.6, 0.1, 0.1))
        for q in (-1.23, 0.0, 1.23):
            m.box("t_white", (sx * 6.0 + q, -19.89, 2.2), (0.08, 0.06, 1.6))
        m.box("t_wood_old", (sx * 6.0, -20.06, 1.16), (2.5, 0.34, 0.26))                    # a window box of flowers
        for q in range(9):
            m.cyl("t_green", (sx * 6.0 - 1.1 + q * 0.275, -20.06, 1.29), 0.02, 0.14, sides=5)
            ball(m, ("t_red", "t_white", "g_gold")[q % 3], sx * 6.0 - 1.1 + q * 0.275, -20.06, 1.46, 0.06, sides=8)
    m.box("t_white", (0, -19.86, 2.84), (2.3, 0.18, 0.28))
    m.box("t_wood_old", (0, -19.92, 3.35), (3.4, 0.1, 0.56))
    text(m, "SKATE HIRE", 0, -19.98, 3.35, 0.32, "g_gold", depth=0.02)
    for k in range(4):
        if k in (1, 2):
            continue
        m.box("t_pane", (-6 + k * 4, -19.86, 2.2), (2.4, 0.06, 1.6))       # clear windows (t_glass reads black)
    m.box("t_wood", (-4.5, -15.6, 0.75), (5.0, 0.7, 1.1))                  # skate counter
    for i in range(8):
        for j in range(4):
            m.box("t_wood", (-7.0 + i * 0.62, hy1 - 0.22, 0.6 + j * 0.5), (0.6, 0.4, 0.03))
            mt_ = ("t_white", "g_black", "t_blue")[(i + j) % 3]              # a pair of skates: boot, cuff, blade
            for e in (-0.07, 0.07):
                bx_, by_, bz_ = -7.0 + i * 0.62 + e, hy1 - 0.25, 0.6 + j * 0.5 + 0.015
                m.box("t_iron", (bx_, by_, bz_ + 0.03), (0.015, 0.3, 0.05))
                m.box(mt_, (bx_, by_ + 0.02, bz_ + 0.1), (0.1, 0.26, 0.1))
                m.box(mt_, (bx_, by_ + 0.09, bz_ + 0.22), (0.095, 0.12, 0.16))
                m.box("t_white", (bx_, by_ + 0.03, bz_ + 0.16), (0.08, 0.1, 0.01))
    for x, y in ((6.5, -15.0), (1.8, -17.6)):                     # lacing benches on turned legs (B1270: they floated)
        m.box("t_wood", (x, y, 0.65), (2.2, 0.45, 0.06))
        seats_along(x - 0.8, y, x + 0.8, y, 0.68, 0.0, -1.0, 0.45, 0.68, back=False)              # B1444
        m.box("t_wood_old", (x, y, 0.3), (1.9, 0.06, 0.06))
        for ex in (-0.95, 0.95):
            for ey in (-0.16, 0.16):
                m.cyl("t_wood", (x + ex, y + ey, 0.2), 0.035, 0.42, sides=8)
    # cocoa stand (B1270: was a plain red box): an oak carcass with a red painted front and a worn top
    m.box("t_wood", (hx1 - 0.5, -16.5, 0.75), (0.6, 2.4, 1.1))
    # B1461: the red front was a flat sheet in Unity: two raised oak panels in red-painted frames with gilt beads
    for e in (-0.55, 0.55):
        m.box("t_red", (hx1 - 0.81, -16.5 + e, 0.72), (0.02, 1.02, 0.8))
        m.box("t_wood_old", (hx1 - 0.825, -16.5 + e, 0.72), (0.02, 0.8, 0.58))
        for dz in (-0.3, 0.3):
            m.box("g_gold", (hx1 - 0.838, -16.5 + e, 0.72 + dz), (0.01, 0.84, 0.02))
        for dy in (-0.41, 0.41):
            m.box("g_gold", (hx1 - 0.838, -16.5 + e + dy, 0.72), (0.01, 0.02, 0.62))
    m.box("t_trim", (hx1 - 0.82, -16.5, 0.28), (0.03, 2.4, 0.12))
    m.box("t_wood_old", (hx1 - 0.52, -16.5, 1.32), (0.72, 2.5, 0.05))
    m.cyl("t_iron", (hx1 - 0.5, -16.0, 1.3), 0.2, 0.45, sides=10)
    # B1461 (Unity stills: six flat blue boxes): a steel locker bank on an oak plinth with a sloped top, each door
    # a pressed panel with a lighter frame, six louvres, a steel handle and a name card, and doors in slightly
    # different blues so it reads as worn paint
    m.box("t_wood_old", (3.0 + 2.5 * 0.55, hy0 + 0.3, 0.26), (6 * 0.55 + 0.06, 0.52, 0.12))
    m.box("t_steel", (3.0 + 2.5 * 0.55, hy0 + 0.3, 1.0 + 0.82), (6 * 0.55 + 0.06, 0.54, 0.04))
    m.box("t_steel", (3.0 + 2.5 * 0.55, hy0 + 0.22, 1.0 + 0.9), (6 * 0.55 + 0.06, 0.36, 0.12), rot=(math.radians(-25), 0, 0))
    for k in range(6):
        lx_ = 3.0 + k * 0.55
        door = ("t_blue", "t_drum", "t_blue", "t_blue", "t_drum", "t_blue")[k]
        m.box("t_steel", (lx_, hy0 + 0.3, 1.06), (0.53, 0.5, 1.5))                 # carcass
        m.box(door, (lx_, hy0 + 0.552, 1.06), (0.5, 0.012, 1.46))                  # door
        m.box("t_steel", (lx_, hy0 + 0.56, 1.06), (0.4, 0.006, 1.28))              # pressed panel frame
        m.box(door, (lx_, hy0 + 0.564, 1.06), (0.36, 0.006, 1.22))
        for v in range(6):                                                         # louvres: steel lips, not black slots
            m.box("t_steel", (lx_, hy0 + 0.570, 1.511 + v * 0.035), (0.26, 0.01, 0.008))
        m.box("t_steel", (lx_ + 0.16, hy0 + 0.575, 1.06), (0.03, 0.02, 0.16))      # handle
        m.box("t_white", (lx_, hy0 + 0.571, 1.32), (0.12, 0.004, 0.05))           # name card
    for q in range(3):
        m.cyl("t_white", (hx1 - 0.6, -16.9 + q * 0.22, 1.32), 0.045, 0.1, sides=8)   # paper cups by the urn
    # realism pass: a "SKATE HIRE" board, skates hung in pairs, rubber mats, a wood stove, a cocoa menu, mittens
    # on a line, pendant lamps and photos of past winter fairs
    m.box("t_blue", (-4.5, hy1 - 0.06, 3.0), (3.6, 0.05, 0.5))
    text(m, "SKATE HIRE", -4.5, hy1 - 0.1, 3.0, 0.26, "t_white", depth=0.01)
    for i in range(7):
        sx_ = -6.2 + i * 0.55
        m.beam("t_iron", (sx_, -15.3, 2.6), (sx_, -15.3, 2.3), 0.01)
        for e in (-0.08, 0.08):
            mt_ = ("t_white", "g_black")[i % 2]                               # hung by the laces: cuff up, blade down
            m.box(mt_, (sx_ + e, -15.32, 2.1), (0.09, 0.24, 0.09))
            m.box(mt_, (sx_ + e, -15.4, 2.2), (0.085, 0.11, 0.15))
            m.box("t_iron", (sx_ + e, -15.3, 2.03), (0.014, 0.29, 0.045))
    # ribbed rubber matting for skate blades (B1270); B1286: brown rubber with dark ribs, as the black mat read as a
    # hole in the floor in Unity still run 51701679494
    m.box("g_leather", (0, -16.5, 0.215), (14.0, 1.2, 0.02))
    for q in range(8):
        m.box("g_leather", (0, -16.5 - 0.525 + q * 0.15, 0.232), (13.9, 0.06, 0.02))
    # B1270 (Unity still: rough barn planks floor to ceiling): a panelled oak dado and warm cream plaster above,
    # with a picture rail, so the hut reads as a warm skate shop, not a barn
    ZD = 0.2 + 1.1
    for at, sg, gaps in ((hy0 + 0.04, 1, ((0.0, 1.9),)), (hy1 - 0.04, -1, ((4.0, 2.1),))):
        wainscot(m, 'x', at, hx0, hx1, 0.2, h=1.1, sgn=sg, mat="t_wood", face="t_wood_old", gaps=gaps)
        gx, gw = gaps[0]
        for u0, u1 in ((hx0, gx - gw / 2), (gx + gw / 2, hx1)):
            m.box("t_wall_butter", ((u0 + u1) / 2, at + sg * 0.015, (ZD + 0.2 + 3.8) / 2), (u1 - u0, 0.02, 0.2 + 3.8 - ZD))
        m.box("t_wall_butter", (gx, at + sg * 0.015, (2.75 + 4.0) / 2), (gw, 0.02, 4.0 - 2.75))
        m.box("t_trim", ((hx0 + hx1) / 2, at + sg * 0.035, 3.2), (hx1 - hx0, 0.04, 0.06))
    for at, sg in ((hx0 + 0.04, 1), (hx1 - 0.04, -1)):
        wainscot(m, 'y', at, hy0, hy1, 0.2, h=1.1, sgn=sg, mat="t_wood", face="t_wood_old")
        m.box("t_wall_butter", (at + sg * 0.015, (hy0 + hy1) / 2, (ZD + 4.0) / 2), (0.02, hy1 - hy0, 4.0 - ZD))
        m.box("t_trim", (at + sg * 0.035, (hy0 + hy1) / 2, 3.2), (0.04, hy1 - hy0, 0.06))
    m.cyl("g_black", (hx0 + 0.8, -15.0, 0.2), 0.35, 0.9, sides=10)              # wood stove
    m.cyl("g_black", (hx0 + 0.8, -15.0, 1.1), 0.08, 2.7, sides=8)
    m.box("g_orange", (hx0 + 0.8, -15.36, 0.6), (0.3, 0.02, 0.25))
    m.box("t_wood_old", (hx1 - 0.07, -16.5, 2.4), (0.04, 1.72, 1.02))           # B1396: an oak-framed cocoa menu
    m.box("g_black", (hx1 - 0.095, -16.5, 2.4), (0.02, 1.6, 0.9))
    text_yaw(m, "COCOA", hx1 - 0.11, -16.5, 2.68, 0.2, "t_white", yaw=math.radians(-90), depth=0.006)
    for q in range(2):
        m.box("t_white", (hx1 - 0.108, -16.5 + (0.05 if q else -0.05), 2.38 - q * 0.2), (0.006, 1.0 - q * 0.25, 0.04))
    # B1396: the skate counter gets a worn oak top, framed front panels, a till and a boot-size board
    m.box("t_wood_old", (-4.5, -15.6, 1.32), (5.12, 0.82, 0.05))
    for k in range(4):
        px_ = -4.5 - 1.8 + k * 1.2
        m.box("t_wood_old", (px_, -15.96, 0.75), (1.0, 0.02, 0.07))
        m.box("t_wood_old", (px_, -15.96, 0.35), (1.0, 0.02, 0.07))
        for e in (-1, 1):
            m.box("t_wood_old", (px_ + e * 0.47, -15.972, 0.55), (0.07, 0.02, 0.47))   # proud of the rails
    m.box("t_steel", (-3.0, -15.55, 1.47), (0.38, 0.34, 0.26))                   # the till
    m.box("g_black", (-3.0, -15.73, 1.52), (0.3, 0.02, 0.1))
    m.box("t_white", (-5.8, -15.85, 1.6), (0.6, 0.02, 0.5), rot=(math.radians(-12), 0, 0))   # boot-size card
    for q in range(4):
        m.box("g_black", (-5.8, -15.87, 1.75 - q * 0.1), (0.45, 0.005, 0.025), rot=(math.radians(-12), 0, 0))
    m.beam("t_iron", (-7.6, hy0 + 0.6, 2.9), (-1.0, hy0 + 0.6, 2.9), 0.008)
    for q in range(8):
        m.box(("t_red", "t_blue", "g_gold", "t_green")[q % 4], (-7.2 + q * 0.8, hy0 + 0.6, 2.78), (0.14, 0.03, 0.2))
    for k in range(3):
        painting(m, hx0 + 0.13, -17.6 + k * 1.2, 2.2, 0.8, 0.6, axis='y', sgn=1, seed=630 + k * 3, frame="t_wood")
    for x in (-4.0, 4.0):
        pendant(m, x, -16.5, 0.2 + 3.8, drop=0.6, shade="t_red")
    return w, d, 13.0


@landmark("LM_CityPool", "City Pool")
def city_pool(m):
    w, d = 56.0, 50.0
    m.box("c_pave", (0, 0, 0.1), (w, d, 0.2))
    m.box("t_white", (0, 4.0, 0.25), (27.0, 14.0, 0.1))                   # coping round the main pool
    m.box("t_water", (0, 4.0, 0.31), (25.0, 12.5, 0.02))
    for k in range(1, 6):                                                 # lane ropes
        for q in range(50):                                               # red, white and blue floats on each line
            m.box(("t_red", "t_white", "t_blue", "t_white")[(q // 2) % 4], (-12.25 + q * 0.5, 4.0 - 6.25 + k * 2.08, 0.335), (0.44, 0.1, 0.05))
    for sy in (-1, 1):                                                    # blue tile line, starting blocks, steel ladders
        m.box("t_blue", (0, 4.0 + sy * 6.32, 0.303), (25.4, 0.14, 0.012))
        for sx in (-1, 1):
            for e in (-0.25, 0.25):
                xx, y0_, y1_ = sx * 9.0 + e, 4.0 + sy * 6.75, 4.0 + sy * 6.1
                m.beam("t_steel", (xx, y0_, 0.3), (xx, y0_, 1.1), 0.045)
                m.beam("t_steel", (xx, y0_, 1.1), (xx, y1_, 1.1), 0.045)
                m.beam("t_steel", (xx, y1_, 1.1), (xx, y1_, 0.31), 0.045)
    for k in range(6):
        yy = 4.0 - 6.25 + 1.04 + k * 2.08
        m.box("t_white", (-13.0, yy, 0.5), (0.5, 0.6, 0.4))
        m.box("t_blue", (-12.98, yy, 0.72), (0.6, 0.6, 0.04), rot=(0, math.radians(6), 0))
    m.box("t_white", (-17, 4.0, 0.25), (6.0, 8.0, 0.1))                    # kiddie pool
    m.box("t_water", (-17, 4.0, 0.31), (5.2, 7.2, 0.02))
    m.box("t_iron", (13.0, 9.0, 2.8), (0.2, 2.4, 0.08))                    # diving board tower
    for y in (8.0, 10.0):
        m.cyl("t_iron", (14.0, y, 0.2), 0.1, 3.0, sides=6)
    m.box("t_blue", (12.2, 9.0, 3.0), (3.0, 0.6, 0.1))
    for k in range(0, 12, 2):                                             # loungers and umbrellas
        x, y = -22 + (k % 6) * 8.6, -10.0 - (k // 6) * 4.0
        cloth = ("t_red", "t_blue", "t_green")[(k // 2) % 3]
        for e in (0.0, 2.4):                                              # in pairs, an umbrella and a low table between
            lounger(m, x + e, y, 0.2, cloth)
        sunshade(m, x + 1.2, y - 0.5, 0.2, cloth)
        m.cyl("t_wood", (x + 1.2, y + 0.45, 0.2), 0.04, 0.42, sides=8)
        m.cyl("t_wood", (x + 1.2, y + 0.45, 0.62), 0.28, 0.035, sides=16)
        m.cyl(("g_orange", "t_white")[k % 2], (x + 1.12, y + 0.45, 0.655), 0.035, 0.12, sides=10)
    # changing rooms and a snack bar you walk into (B760), doors facing the pool
    pd = [(-12.5, 2.0, 2.6), (0.0, 2.4, 2.6), (12.5, 2.0, 2.6)]
    px0, px1, py0, py1 = hall(m, "LM_CityPool", 40.0, 7.0, 0.2, 4.6, pd, outer="t_white", inner="t_white",
                              floor="t_floor_check", ceil="t_ceiling", T=0.3, cy=d / 2 - 4.0, top=0.3, base="c_pave",
                              lamps=[(-12.5, d / 2 - 4.0, 3.6), (0.0, d / 2 - 4.0, 3.6), (12.5, d / 2 - 4.0, 3.6)])
    m.box("c_roof", (0, d / 2 - 4.0, 5.3), (41.0, 8.0, 0.4))
    tile_floor(m, px0, px1, py0, py1, 0.22, step=0.5, mat="t_white", grout="t_blue")   # small white pool tiles
    poolhouse_outside(m, d)
    for sx in (-1, 1):
        wall_y(m, "t_white", sx * 6.0, py0, py1, 0.2, 4.8, 0.2)
        for k in range(12):                                               # lockers, a bench and showers
            m.box(("t_blue", "t_red")[sx > 0], (sx * (7.2 + k * 0.9), py1 - 0.3, 1.1), (0.85, 0.5, 1.8))
        m.box("t_wood", (sx * 12.5, py1 - 2.3, 0.45), (8.0, 0.45, 0.06))
        seats_along(sx * 12.5 - 3.6, py1 - 2.3, sx * 12.5 + 3.6, py1 - 2.3, 0.48, 0.0, -1.0, 0.45, 0.48, back=False)   # B1444
        for k in range(3):
            m.cyl("t_iron", (sx * (17.0 + k * 0.9), py0 + 0.4, 2.2), 0.05, 0.1, sides=6)
            m.box("t_iron", (sx * (17.0 + k * 0.9), py0 + 0.3, 1.5), (0.04, 0.04, 1.4))
    m.box("t_wood", (0.0, py1 - 2.2, 0.75), (8.0, 0.8, 1.1))               # snack bar counter
    shelves(m, 0.0, py1 - 0.3, 0.2, w=6.0, h=2.0, axis='x', seed=161, n=3)
    m.box("t_iron", (-2.5, py1 - 2.0, 1.55), (0.8, 0.5, 0.5))
    m.box("t_red", (0.0, d / 2 - 7.6, 3.75), (6.0, 0.06, 0.8))
    text(m, "SNACKS", 0.0, d / 2 - 7.65, 3.75, 0.45, "t_white", depth=0.03)
    ex, ey = w / 2 - 0.2, d / 2 - 0.2                                     # iron railings round the lot, open at the gate
    rail_fence(m, -ex, ey, ex, ey, 0.2)
    for s in (-1, 1):
        rail_fence(m, s * ex, -ey, s * ex, ey, 0.2)
        rail_fence(m, s * 4.6, -ey, s * ex, -ey, 0.2)
        for q in range(5):                                                # planter boxes of leafy plants along the sides
            yy = -14.0 + q * 6.0
            m.box("t_wood_old", (s * (ex - 0.6), yy, 0.45), (0.7, 3.0, 0.5))
            m.box("g_soil", (s * (ex - 0.6), yy, 0.702), (0.6, 2.9, 0.01))
            for e in (-1.05, -0.35, 0.35, 1.05):
                fronds(m, s * (ex - 0.6), yy + e, 0.68, 0.62, tiers=((7, 55, 0.85), (5, 24, 1.05)), turn=40.0 * e)
        plant(m, s * 3.9, -ey + 0.8, 0.2, 1.3)
        plant(m, s * 3.0, d / 2 - 8.2, 0.2, 1.2)
    m.box("t_blue", (0, -d / 2 - 0.3, 3.2), (9.0, 0.12, 1.4))               # gate sign
    text(m, "CITY POOL", 0, -d / 2 - 0.38, 3.2, 0.76, "t_white")
    for x in (-4.6, 4.6):
        m.cyl("t_iron", (x, -d / 2 - 0.3, 0.2), 0.1, 3.0, sides=8)
    # realism pass: a lifeguard chair, life rings, a pool rules board, kickboards and towels, a menu over the
    # snack bar, a bench of folded towels in each changing room
    m.box("t_white", (-12.0, -4.0, 1.2), (1.0, 0.8, 0.08))
    for s in (-1, 1):
        for e in (-1, 1):
            m.beam("t_white", (-12.0 + s * 0.6, -4.0 + e * 0.5, 0.2), (-12.0 + s * 0.45, -4.0 + e * 0.35, 2.4), 0.05)
    m.box("t_red", (-12.0, -4.0, 2.45), (0.9, 0.7, 0.1))
    m.box("t_red", (-12.0, -4.0, 3.6), (1.4, 1.4, 0.05))
    m.cyl("t_white", (-12.0, -4.0, 2.4), 0.03, 1.2, sides=6)
    for x in (-6.0, 6.0, 16.0):
        m.cyl("t_white", (x, -3.0, 0.3), 0.06, 1.8, sides=6)
        m.cyl("t_red", (x, -3.08, 1.6), 0.35, 0.1, sides=14, rot=RXq(90))
        m.cyl("t_white", (x, -3.12, 1.6), 0.2, 0.12, sides=14, rot=RXq(90))
    m.box("t_white", (20.0, -3.0, 1.6), (1.6, 0.08, 1.2))                       # pool rules
    m.box("t_blue", (20.0, -3.05, 2.05), (1.5, 0.02, 0.25))
    text(m, "NO RUNNING", 20.0, -3.06, 2.05, 0.12, "t_white", depth=0.005)
    for q in range(4):
        m.box("t_blue", (20.0, -3.05, 1.75 - q * 0.17), (1.2, 0.01, 0.05))
    for q in range(6):
        m.box(("t_blue", "g_gold", "t_red")[q % 3], (-21.0, -1.5, 0.3 + q * 0.06), (0.6, 0.4, 0.05))
    m.box("g_black", (0.0, py1 - 0.06, 3.2), (4.0, 0.04, 0.9))
    for q in range(3):
        m.box("t_white", (0.0, py1 - 0.09, 3.45 - q * 0.22), (3.0, 0.01, 0.06))
    for sx in (-1, 1):
        for q in range(4):
            m.box(("t_white", "t_blue", "g_gold", "t_red")[q], (sx * (11.0 + q * 0.9), py1 - 2.3, 0.52), (0.6, 0.35, 0.08))
    # second pass (the changing rooms were bare white boxes): blue wall tiles to shoulder height on the end and
    # middle walls, mirrors over a shelf, towels on hooks, a suspended tile ceiling and a drain in each room
    for sx in (-1, 1):
        xa, xb = sx * 6.1, sx * (px1 - 0.02)
        for xw, sg in ((xa, sx), (xb, -sx)):
            m.box("t_blue", (xw + sg * 0.02, (py0 + py1) / 2, 0.2 + 0.75), (0.02, py1 - py0 - 0.1, 1.5))
            m.box("t_white", (xw + sg * 0.035, (py0 + py1) / 2, 0.2 + 1.52), (0.03, py1 - py0 - 0.1, 0.06))
        m.box("t_pane", (xa + sx * 0.05, py0 + 2.2, 0.2 + 1.9), (0.02, 2.4, 0.9))      # clear viewing window
        m.box("t_white", (xa + sx * 0.12, py0 + 2.2, 0.2 + 1.35), (0.2, 2.4, 0.04))
        for k in range(5):
            hy = py0 + 1.0 + k * 1.1
            m.box("t_iron", (xb - sx * 0.06, hy, 0.2 + 1.8), (0.08, 0.04, 0.04))
            m.box(("t_white", "t_red", "t_blue", "g_gold", "t_green")[k], (xb - sx * 0.1, hy, 0.2 + 1.45), (0.05, 0.4, 0.7))
        ceiling_grid(m, min(xa, xb), max(xa, xb), py0, py1, 0.2 + 4.6, step=1.15, lights=4)
        m.box("t_iron", (sx * 12.5, (py0 + py1) / 2 + 0.3, 0.235), (0.35, 0.35, 0.01))
    return w, d, 6.0


CARVED = []


def carved_horse(m, x, y, z, yaw, pose, ln, coat, mane, tack):
    """A carousel horse ln long with its middle at (x, y, z), nose toward yaw (B1538: they were sticks and drums). The
    shapes come from build_carousel_horse.py; coat, mane and tack are the paints."""
    if not CARVED:
        CARVED.extend(json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "carousel_horses.json"))))
    M = Matrix.Translation((x, y, z)) @ Matrix.Rotation(yaw, 4, 'Z') @ Matrix.Scale(ln, 4)
    for part, mat in (("coat", coat), ("hair", mane), ("tack", tack)):
        v = CARVED[pose % len(CARVED)][part]["v"]
        vs = [m.bm.verts.new(M @ Vector(v[i:i + 3])) for i in range(0, len(v), 3)]
        slot = m.slot(mat)
        for f in CARVED[pose % len(CARVED)][part]["f"]:
            face = m.bm.faces.new([vs[i] for i in f])
            face.material_index = slot
            face.smooth = True
            face.normal_update()


def flower_bed(m, x, y, z, r, seed=0):
    """Low clipped green with a ring of flowers, for a round planter r across its half (B1538)."""
    import random
    rr = random.Random(seed)
    m.cyl("g_soil", (x, y, z - 0.02), r, 0.04, sides=18)
    ball(m, "g_leaf", x, y, z + 0.42, 0.5, sides=14)
    for k in range(9):
        a = 2 * math.pi * k / 9
        ball(m, ("g_leaf", "t_moss")[k % 2], x + math.cos(a) * r * 0.62, y + math.sin(a) * r * 0.62, z + 0.12, rr.uniform(0.24, 0.32), sides=10)
    for k in range(26):
        a, q = rr.uniform(0, 2 * math.pi), r * rr.uniform(0.66, 0.92)
        h = rr.uniform(0.3, 0.42)
        px, py = x + math.cos(a) * q, y + math.sin(a) * q
        m.cyl("t_moss", (px, py, z), 0.012, h, sides=4)
        m.cyl(("t_red", "t_white", "g_gold", "g_orange")[(seed + k) % 3 if k % 5 else 3], (px, py, z + h), 0.03, 0.05, sides=7, r1=0.075)


@landmark("LM_Carousel", "Carousel Plaza")
def carousel(m):
    w = 40.0
    m.cyl("c_pave", (0, 0, 0), 19.0, 0.2, sides=36)
    m.cyl("t_wood", (0, 0, 0.2), 8.0, 0.6, sides=48)                       # the turntable
    m.cyl("g_gold", (0, 0, 0.2), 8.1, 0.12, sides=48)
    m.cyl("t_red", (0, 0, 0.42), 8.06, 0.26, sides=48)
    m.cyl("t_white", (0, 0, 0.8), 1.6, 4.2, sides=16)                      # centre pole housing with framed mirrors
    m.cyl("t_red", (0, 0, 0.8), 1.7, 0.5, sides=16)
    for z in (1.3, 3.6):
        m.cyl("g_gold", (0, 0, z), 1.72, 0.1, sides=16)
    for k in range(16):
        a = 2 * math.pi * (k + 0.5) / 16
        R = Matrix.Rotation(a, 4, 'Z')
        c = R @ Vector((1.585, 0, 2.5))
        m.box("t_steel", c, (0.03, 0.44, 1.9), rot=(0, 0, a))                # mirror
        for t in (-1, 1):
            m.box("g_gold", R @ Vector((1.6, t * 0.26, 2.5)), (0.06, 0.05, 2.1), rot=(0, 0, a))
        m.box("lamp_bulb", R @ Vector((1.66, 0, 3.8)), (0.08, 0.08, 0.08), rot=(0, 0, a))
        m.box("g_gold" if k % 2 else "t_red", R @ Vector((1.62, 0, 4.3)), (0.06, 0.4, 0.7), rot=(0, 0, a))
    m.cyl("t_hall_ceiling", (0, 0, 4.86), 8.4, 0.06, sides=24)                  # the painted canopy ceiling with ribs and bulbs
    for k in range(12):
        a = 2 * math.pi * k / 12
        m.beam("g_gold", (math.cos(a) * 1.7, math.sin(a) * 1.7, 4.82), (math.cos(a) * 8.3, math.sin(a) * 8.3, 4.82), 0.08)
        for q in (3.4, 5.6, 7.6):
            m.box("lamp_bulb", (math.cos(a) * q, math.sin(a) * q, 4.75), (0.1, 0.1, 0.08), rot=(0, 0, a))
    m.cyl("t_red", (0, 0, 5.0), 8.6, 1.0, sides=48)                        # the rounding board
    m.cyl("g_gold", (0, 0, 4.9), 8.7, 0.2, sides=48)
    for k in range(48):                                                   # a scalloped valance hangs from it
        a = 2 * math.pi * (k + 0.5) / 48
        m.cyl("t_red" if k % 2 else "t_white", (math.cos(a) * 8.46, math.sin(a) * 8.46, 4.98), 0.56, 0.03, sides=12,
              rot=Matrix.Rotation(a, 4, 'Z') @ RY(90))
    m.cyl("t_white", (0, 0, 6.0), 8.7, 2.4, sides=48, r1=1.0)              # striped tent roof
    for k in range(12):
        a = 2 * math.pi * k / 12
        m.beam("t_red", (math.cos(a) * 8.6, math.sin(a) * 8.6, 6.0), (math.cos(a) * 1.0, math.sin(a) * 1.0, 8.4), 0.5, 0.06)
    m.cyl("g_gold", (0, 0, 8.4), 0.3, 1.4, sides=8, r1=0.05)
    for k in range(24):                                                   # bulbs round the rounding board
        if k in (17, 18, 19):
            continue                                                      # not across the CAROUSEL letters (B1445)
        a = 2 * math.pi * k / 24
        m.box("lamp_bulb", (math.cos(a) * 8.65, math.sin(a) * 8.65, 5.5), (0.15, 0.15, 0.15))
    for ring_r, n, off in ((6.6, 12, 0.0), (4.6, 9, 0.3)):                 # carousel horses on brass poles
        for k in range(n):
            a = 2 * math.pi * k / n + off
            x, y = math.cos(a) * ring_r, math.sin(a) * ring_r
            m.cyl("g_gold", (x, y, 0.8), 0.04, 4.2, sides=6)
            z = 1.6 + 0.35 * math.sin(k * 1.7)
            col = ("t_white", "g_tan", "t_white", "g_black")[k % 4]
            saddle, mane = ("t_red", "t_blue", "g_orange", "t_green", "g_leather")[k % 5], ("t_wood_old", "t_white", "g_black", "t_white")[k % 4]
            carved_horse(m, x, y, z + 0.12, a + math.pi / 2, k % 2, 1.75, col, mane, saddle)       # nose round the ring
            for q in range(9):                                        # the brass pole is twisted
                m.beam("g_gold", (x + 0.045 * math.cos(q * 1.4), y + 0.045 * math.sin(q * 1.4), 0.85 + q * 0.45),
                       (x + 0.045 * math.cos(q * 1.4 + 1.4), y + 0.045 * math.sin(q * 1.4 + 1.4), 1.3 + q * 0.45), 0.022)
    for k in range(10):                                                   # benches, lamps and planters round the plaza
        a = 2 * math.pi * k / 10
        x, y = math.cos(a) * 15.5, math.sin(a) * 15.5
        if k % 2:
            for q in (-0.13, 0.0, 0.13):                              # three slats on iron legs (the seat floated)
                m.box("t_wood", (x + math.cos(a) * q, y + math.sin(a) * q, 0.45), (1.8, 0.11, 0.05), rot=(0, 0, a + math.pi / 2))
            for t in (-0.7, 0.7):
                lx, ly = x - math.sin(a) * t, y + math.cos(a) * t
                m.box("t_iron", (lx, ly, 0.405), (0.06, 0.42, 0.04), rot=(0, 0, a + math.pi / 2))
                for q in (-0.17, 0.17):
                    m.box("t_iron", (lx + math.cos(a) * q, ly + math.sin(a) * q, 0.295), (0.05, 0.05, 0.2), rot=(0, 0, a + math.pi / 2))
            tx_, ty_ = -math.sin(a) * 0.65, math.cos(a) * 0.65
            seats_along(x - tx_, y - ty_, x + tx_, y + ty_, 0.48, -math.cos(a), -math.sin(a), 0.45, 0.48, back=False)   # B1444
        else:
            college_lamp(m, x, y, 0.2)
    for k in range(6):
        a = 2 * math.pi * (k + 0.25) / 6
        m.cyl("t_stone", (math.cos(a) * 12.0, math.sin(a) * 12.0, 0.2), 1.4, 0.7, sides=14)
        flower_bed(m, math.cos(a) * 12.0, math.sin(a) * 12.0, 0.9, 1.25, seed=k)
    text(m, "CAROUSEL", 0, -8.72, 5.5, 0.5, "g_gold", depth=0.1)
    for k in range(4):                                                    # steps up onto the turntable, all round
        a = 2 * math.pi * k / 4 - math.pi / 2
        m.box("c_concrete", (math.cos(a) * 8.45, math.sin(a) * 8.45, 0.2 + 0.15), (1.0, 2.4, 0.3), rot=(0, 0, a))
    hall(m, "LM_Carousel", 3.0, 2.4, 0.2, 2.6, [(0.0, 0.9, 2.1)], outer="t_red", inner="t_wood", floor="t_wood",
         ceil="t_white", T=0.12, cx=12.0, cy=-14.0, top=0.12, base="c_pave", lamps=[(12.0, -14.0, 2.2), (0, 0, 4.2)])
    m.prism("t_white", [(10.4, 2.9), (13.6, 2.9), (12.0, 3.9)], 'y', -15.3, -12.7)
    m.box("t_wood", (12.0, -13.2, 0.95), (2.4, 0.5, 0.06))                 # the ticket shelf and a till
    m.box("g_gold", (12.6, -13.2, 1.1), (0.4, 0.3, 0.25))
    return w, w, 10.0


@landmark("LM_HorsePlaza", "Horse and Rider Plaza")
def horse_plaza(m):
    w = 44.0
    m.box("c_pave", (0, 0, 0.1), (w, w, 0.2))
    m.box("t_cobble", (0, 0, 0.22), (30.0, 30.0, 0.04))
    for k in range(3):                                                    # stepped granite plinth
        s_ = 12.0 - k * 2.6
        m.box("t_stone", (0, 0, 0.25 + k * 0.5 + 0.25), (s_, s_, 0.5))
    m.box("t_plaster", (0, 0, 1.75 + 2.0), (5.0, 7.0, 4.0))                # pedestal
    m.box("t_trim", (0, 0, 5.85), (5.6, 7.6, 0.3))
    m.box("t_trim", (0, 0, 1.9), (5.6, 7.6, 0.3))
    m.box("g_gold", (0, -3.53, 3.6), (3.4, 0.05, 1.0))                     # bronze plaque
    text(m, "FOR EVERY HORSE", 0, -3.57, 3.75, 0.2, "g_black", depth=0.03)
    text(m, "AND RIDER", 0, -3.57, 3.4, 0.2, "g_black", depth=0.03)
    for sx in (-1, 1):                                                    # four lamp standards and benches
        for sy in (-1, 1):
            m.cyl("t_iron", (sx * 9.0, sy * 9.0, 0.24), 0.12, 4.6, sides=8)
            for q in (-0.6, 0.6):
                m.cyl("lamp_glass", (sx * 9.0 + q, sy * 9.0, 4.4), 0.2, 0.5, sides=8, r1=0.26)
            m.box("t_iron", (sx * 9.0, sy * 9.0, 4.35), (1.4, 0.1, 0.1))
            benches(m, sx * 13.0, sy * 6.0, 0.24, 1, axis='y', w=2.2)           # B1492: a floating plank before, no Sit
    for k in range(4):                                                    # clipped hedges round the plaza
        a = math.pi / 2 * k
        m.box("g_leaf", (math.cos(a) * 17.5, math.sin(a) * 17.5, 0.75), (abs(math.sin(a)) * 24 + 1.2, abs(math.cos(a)) * 24 + 1.2, 1.1))
    def statue():
        import bpy as _b
        src = os.path.join("/tmp/ph_goods", "horse_statue_01", "horse_statue_01.gltf")
        if not os.path.exists(src):
            print("NOTE no horse_statue_01 source, plaza built without the statue")
            return []
        before = set(_b.data.objects)
        _b.ops.import_scene.gltf(filepath=src)
        new = [o for o in _b.data.objects if o not in before and o.type == 'MESH']
        _b.ops.object.select_all(action='DESELECT')
        for o in new:
            o.select_set(True)
        _b.context.view_layer.objects.active = new[0]
        if len(new) > 1:
            _b.ops.object.join()
        o = _b.context.view_layer.objects.active
        _b.ops.object.transform_apply(location=True, rotation=True, scale=True)
        lo = [min(v.co[i] for v in o.data.vertices) for i in range(3)]
        hi = [max(v.co[i] for v in o.data.vertices) for i in range(3)]
        sc = 5.2 / (hi[2] - lo[2])
        for v in o.data.vertices:                                         # 5.2 m tall, standing on the pedestal
            v.co.x = (v.co.x - (lo[0] + hi[0]) / 2) * sc
            v.co.y = (v.co.y - (lo[1] + hi[1]) / 2) * sc
            v.co.z = (v.co.z - lo[2]) * sc + 6.0
        o.data.materials.clear()
        o.data.materials.append(_b.data.materials.get("statue") or _b.data.materials.new("statue"))
        if o.data.shape_keys:
            o.shape_key_clear()
        n = len(o.data.polygons)
        if n > 6000:
            mod = o.modifiers.new("dec", 'DECIMATE')
            mod.ratio = 6000 / n
            _b.ops.object.modifier_apply(modifier="dec")
        o.name = "LM_HorsePlaza_Statue"
        return [o]
    return w, w, 11.2, statue


# ------------------------------------------------------------------ main

# ------------------------------------------------------------------ the world thread's landmark models, with interiors (B760)
# These replace lm_* of build_town_art.py (same names, footprints, origins and fronts), so the world places them as before.
# Their landmarks.json entries hold only "m" and "lampsFlat" (the world reads its own sizes for these).
_P, _COLS, _STEPS, _RING = _ns["_prism"], _ns["_columns"], _ns["_steps"], _ns["_ring"]
_DOME, _SDOME, _FLAG, _BBASE = _ns["_dome"], _ns["_shell_dome"], _ns["_flag"], _ns["_block_base"]
RXq = lambda deg: Matrix.Rotation(math.radians(deg), 4, 'X')


def benches(m, x, y, z, n, gap=2.6, axis='x', w=2.2):
    """Slatted benches: four wood slats on cast-iron end frames with feet, arm loops and a stretcher."""
    def bx_(c, u, v, size_u, size_v, zc, hz, mat):
        if axis == 'x':
            m.box(mat, (c[0] + u, c[1] + v, zc), (size_u, size_v, hz))
        else:
            m.box(mat, (c[0] + v, c[1] + u, zc), (size_v, size_u, hz))
    for k in range(n):
        c = (x + k * gap, y) if axis == 'x' else (x, y + k * gap)
        for q in range(4):
            bx_(c, 0, -0.195 + q * 0.13, w, 0.105, z + 0.455, 0.045, "t_wood")
        # B1444: no back, so the sitter faces whichever side they sat down from (the game picks it)
        if axis == 'x':
            seats_along(c[0] - w / 2 + 0.25, c[1], c[0] + w / 2 - 0.25, c[1], z + 0.48, 0.0, -1.0, 0.5, 0.48, back=False)
        else:
            seats_along(c[0], c[1] - w / 2 + 0.25, c[0], c[1] + w / 2 - 0.25, z + 0.48, -1.0, 0.0, 0.5, 0.48, back=False)
        bx_(c, 0, 0, w - 0.3, 0.04, z + 0.2, 0.04, "t_iron")                    # stretcher
        for s in (-1, 1):
            u = s * (w / 2 - 0.15)
            bx_(c, u, 0, 0.05, 0.5, z + 0.41, 0.045, "t_iron")                    # seat rail
            bx_(c, u, 0, 0.05, 0.56, z + 0.02, 0.04, "t_iron")                    # foot
            for sv in (-1, 1):
                bx_(c, u, sv * 0.2, 0.05, 0.05, z + 0.22, 0.4, "t_iron")          # legs
                bx_(c, s * (w / 2 - 0.04), sv * 0.2, 0.04, 0.04, z + 0.56, 0.22, "t_iron")   # arm posts
            bx_(c, s * (w / 2 - 0.04), 0, 0.05, 0.46, z + 0.67, 0.04, "t_iron")   # arm rest


def mall_outside(m):
    """Westgate Mall from the street (B1604): pale stone with a row of shop windows under striped awnings, a tall
    glazed entrance between stone pylons with the name over it, and clerestory windows. It was a gray office block."""
    w, y0, y1, h, yc = 56.0, -18.0, 26.0, 12.0, 4.0
    for s in (-1, 1):                                                      # the entrance: pylons, mullions, the name, a canopy
        m.box("t_ashlar", (s * 9.9, -18.5, 7.9), (1.8, 3.0, 15.8))
        m.box("t_trim", (s * 9.9, -18.5, 15.95), (2.3, 3.5, 0.3))
        m.box("t_trim", (s * 9.9, -18.5, 0.5), (2.0, 3.2, 1.0))
        for q in range(3):
            m.box("g_gold", (s * 9.9 + (q - 1) * 0.5, -20.03, 10.0), (0.12, 0.08, 9.0))
    for k in range(9):
        x = -8.0 + 2.0 * k
        lo = 4.6 if any(abs(x - c) < g for c, g in ((0.0, 2.2), (-6.0, 1.4), (6.0, 1.4))) else 0.0
        m.box("t_steel", (x, -18.68, (lo + 14.0) / 2), (0.12, 0.2, 14.0 - lo))
    for z in (5.4, 7.2, 9.0, 10.8, 14.0):
        m.box("t_steel", (0, -18.68, z), (18.0, 0.22, 0.12))
    m.box("t_white", (0, -18.95, 12.5), (17.4, 0.5, 2.3))
    m.box("g_gold", (0, -19.0, 11.3), (17.6, 0.5, 0.12))
    m.box("g_gold", (0, -19.0, 13.7), (17.6, 0.5, 0.12))
    text(m, "WESTGATE MALL", 0, -19.24, 12.5, 1.15, "t_red", depth=0.08)
    m.box("t_white", (0, -20.6, 4.35), (21.6, 5.0, 0.5))
    m.box("g_gold", (0, -20.62, 4.35), (21.8, 5.1, 0.14))
    for s in (-1, 1):
        for x in (3.4, 9.6):
            m.cyl("t_steel", (s * x, -22.6, 0.0), 0.17, 4.1, sides=16)
            m.cyl("t_trim", (s * x, -22.6, 0.0), 0.34, 0.3, sides=16)
    for k in range(7):
        for j in range(2):
            m.box("lamp_bulb", (-9.0 + 3.0 * k, -19.9 - 1.6 * j, 4.08), (0.9, 0.24, 0.04))

    cols = ("t_red", "t_blue", "t_green", "g_orange")
    def bay(ax, at, sg, u, k, ww=4.6):                                     # one shop bay: window, awning, windows above
        def b(mat, du, v, z, su, sv, sz, rot=(0, 0, 0)):
            m.box(mat, (u + du, at + sg * v, z) if ax == 'x' else (at + sg * v, u + du, z), (su, sv, sz) if ax == 'x' else (sv, su, sz), rot=rot)
        b("t_wood_old", 0, 0.08, 0.35, ww + 0.3, 0.3, 0.7)
        b("t_glass", 0, 0.03, 2.2, ww, 0.12, 3.0)
        for q in range(4):
            b("t_iron", -ww / 2 + q * ww / 3, 0.1, 2.2, 0.09, 0.12, 3.0)
        for z in (0.74, 3.0, 3.7):
            b("t_iron", 0, 0.1, z, ww + 0.09, 0.13, 0.08)
        c, n = cols[k % 4], 9
        st, tilt = (ww + 0.4) / n, math.atan2(0.7, 1.5)
        for q in range(n):
            du = -(ww + 0.4) / 2 + st * (q + 0.5)
            mt = c if q % 2 == 0 else "t_canvas"
            b(mt, du, 0.8, 4.35, st, 1.66, 0.04, rot=(-sg * tilt, 0, 0) if ax == 'x' else (0, sg * tilt, 0))
            b(mt, du, 1.55, 3.87, st, 0.03, 0.28)
        for e in (-1, 1):                                                  # two tall windows over it
            for z, hh in ((7.2, 2.6),):
                du = e * ww * 0.27
                b("t_glass", du, 0.03, z, 1.7, 0.1, hh)
                for q in (-0.85, 0.0, 0.85):
                    b("t_white", du + q, 0.09, z, 0.1 if q else 0.06, 0.1, hh)
                for zz in (-hh / 2, hh * 0.18, hh / 2):
                    b("t_white", du, 0.094, z + zz, 1.8, 0.1, 0.09)
                b("t_trim", du, 0.16, z - hh / 2 - 0.12, 2.2, 0.36, 0.16)
                b("t_trim", du, 0.1, z + hh / 2 + 0.18, 2.1, 0.24, 0.24)
    def pier(ax, at, sg, u):
        for mat, z, a, v, sz in (("t_ashlar", 5.5, 0.9, 0.3, 11.0), ("t_trim", 0.4, 1.05, 0.42, 0.8), ("t_trim", 5.25, 1.0, 0.4, 0.24), ("t_trim", 10.6, 1.1, 0.44, 0.3)):
            m.box(mat, (u, at + sg * v / 2, z) if ax == 'x' else (at + sg * v / 2, u, z), (a, v, sz) if ax == 'x' else (v, a, sz))
    for s in (-1, 1):
        for k in range(3):
            bay('x', y0, -1, s * (13.9 + 5.7 * k), k + (s > 0))
        for k in range(4):
            pier('x', y0, -1, s * min(11.2 + 5.7 * k, 27.55))
        for k in range(7):
            bay('y', s * w / 2, s, y0 + 3.2 + 6.27 * k, k, ww=4.9)
        for k in range(8):
            pier('y', s * w / 2, s, max(y0 + 0.45, min(y1 - 0.45, y0 + 0.07 + 6.27 * k)))
    for k in range(10):
        pier('x', y1, 1, max(-27.55, min(27.55, -28 + 6.222 * k)))
    for k in range(9):                                                     # B1610: the delivery side, which was a blank wall
        x = -24.9 + 6.222 * k
        if k in (2, 3, 5, 6):
            roller_door(m, x, y1, 3.6, 3.8)
        elif k in (1, 4, 7):
            service_door(m, x, y1, mat="t_blue")
        else:
            tall_window(m, 'x', y1, 1, x, 1.4, 3.0, 2.4, bars=(4, 3))
        tall_window(m, 'x', y1, 1, x, 6.6, 3.6, 2.4, bars=(5, 3))
        if k % 2 == 0:
            downpipe(m, x + 2.4, y1, 10.8)
    for z, o, t in ((11.75, 0.36, 0.5), (12.5, 1.3, 0.3), (12.75, 1.8, 0.24)):
        for s in (-1, 1):                                                  # bands on the wall faces, covering the ceiling's edge
            m.box("t_trim", (s * (w / 2 + o / 4), yc, z), (o / 2, 44 + o, t))
            for xx in (-1, 1) if s < 0 else (0,):
                if s < 0:
                    m.box("t_trim", (xx * (9.0 + w / 2) / 2, y0 - o / 4, z), (w / 2 - 9.0, o / 2, t))
                else:
                    m.box("t_trim", (0, y1 + o / 4, z), (w, o / 2, t))


def station_outside(m):
    """Union Station from the street (B1604): stone corners and foot, arched windows with stone rings, a stone clock
    tower with an arched door and a real dial, the name in letters, and fan windows in the round ends."""
    y0 = -9.0
    for s in (-1, 1):
        m.box("t_ashlar", (s * 22.06, 0, 0.6), (0.3, 18.4, 1.2))
        m.box("t_trim", (s * 22.06, 0, 1.26), (0.42, 18.5, 0.14))
        for yy, sy in ((-9.0, -1), (9.0, 1)):
            for k in range(16):
                a = 1.15 if k % 2 else 0.8
                m.box("t_ashlar", (s * (22.06 - a / 2), yy, 1.68 + k * 0.62), (a, 0.2, 0.57))
                m.box("t_ashlar", (s * 22.0, yy + sy * (0.06 - (1.95 - a) / 2), 1.68 + k * 0.62), (0.2, 1.95 - a, 0.57))
        for y in (-5.4, 0.0, 5.4):
            tall_window(m, 'y', s * 22.0, s, y, 3.0, 2.4, 5.0, hood="arch", bars=(4, 5))
        half = [(7.0 * math.cos(math.pi * k / 20), 12.9 + 6.6 * math.sin(math.pi * k / 20)) for k in range(21)]
        m.prism("t_glass", half, 'x', *sorted((s * 22.1, s * 22.24)))      # the fan window in the round end
        for k in range(1, 8):
            a = math.pi * k / 8
            m.beam("t_white", (s * 22.27, 0, 12.95), (s * 22.27, 7.0 * math.cos(a), 12.9 + 6.6 * math.sin(a)), 0.12)
        for f in (0.45, 0.75, 1.03):
            p = [(s * 22.29, 7.0 * f * math.cos(math.pi * k / 20), 12.9 + 6.6 * f * math.sin(math.pi * k / 20)) for k in range(21)]
            for a, b in zip(p, p[1:]):
                m.beam("t_trim" if f > 1 else "t_white", a, b, 0.34 if f > 1 else 0.12)
        m.box("t_trim", (s * 22.25, 0, 12.8), (0.4, 14.6, 0.3))
    for xa, xb in ((-22.1, -13.6), (-10.4, -5.0), (5.0, 10.4), (13.6, 22.1)):   # the stone foot, open at the doors
        m.box("t_ashlar", ((xa + xb) / 2, y0 - 0.06, 0.6), (xb - xa, 0.3, 1.2))
        m.box("t_trim", ((xa + xb) / 2, y0 - 0.06, 1.26), (xb - xa, 0.42, 0.14))
    for x in (-16.8, -8.0, 8.0, 16.8):
        tall_window(m, 'x', y0, -1, x, 2.4, 2.9, 5.9, hood="arch", bars=(4, 6))
    for s in (-1, 1):                                                      # side doors: a stone frame and hood
        for e in (-1, 1):
            m.box("t_ashlar", (s * 12.0 + e * 1.45, y0 - 0.12, 1.85), (0.5, 0.4, 3.7))
        m.box("t_ashlar", (s * 12.0, y0 - 0.12, 3.95), (3.6, 0.44, 0.6))
        m.box("t_trim", (s * 12.0, y0 - 0.3, 4.34), (4.1, 0.8, 0.18))
        m.box("t_trim", (s * 13.55, y0 - 0.16, 11.3), (17.1, 0.34, 0.9))      # frieze and brackets under the eaves
        for k in range(26):
            m.box("t_trim", (s * (5.4 + k * 0.65), y0 - 0.42, 11.55), (0.28, 0.5, 0.34))
        m.box("t_iron", (s * 13.55, y0 - 0.72, 11.98), (17.2, 0.36, 0.26))
    for yy in (9.16,):
        m.box("t_trim", (0, yy, 11.3), (44.2, 0.34, 0.9))
    for s in (-1, 1):
        m.box("t_trim", (s * 22.16, 0, 11.3), (0.34, 18.6, 0.9))
    for k in range(12):                                                    # ribs over the slates
        x = -21.0 + k * 42.0 / 11
        p = [(x, 9.28 * math.cos(math.pi * q / 14), 12.05 + 9.28 * math.sin(math.pi * q / 14)) for q in range(15)]
        for a, b in zip(p, p[1:]):
            m.beam("t_roof_slate", a, b, 0.2)
    # the clock tower
    yf = -10.6
    for s in (-1, 1):
        for k in range(28):
            a = 1.2 if k % 2 else 0.8
            m.box("t_ashlar", (s * (5.06 - a / 2), yf - 0.02, 0.32 + k * 0.62), (a, 0.2, 0.57))
        m.box("t_ashlar", (s * 2.35, yf - 0.2, 2.45), (0.9, 0.5, 4.9))
    R, n = 2.35, 11                                                        # a stone arch over the door, glazed above it
    m.prism("t_glass", [(1.95 * math.cos(math.pi * k / 16), 4.95 + 1.95 * math.sin(math.pi * k / 16)) for k in range(17)], 'y', yf - 0.1, yf + 0.02)
    m.box("t_trim", (0, yf - 0.2, 4.75), (5.6, 0.6, 0.4))
    for k in range(n):
        a = math.pi * (k + 0.5) / n
        m.box("t_ashlar", (R * math.cos(a), yf - 0.2 - (0.1 if k == n // 2 else 0.02 * (k % 2)), 4.95 + R * math.sin(a)), (math.pi * R / n + 0.06, 0.5, 1.0 if k == n // 2 else 0.8), rot=(0, math.pi / 2 - a, 0))
    for k in range(1, 6):
        a = math.pi * k / 6
        m.beam("t_white", (0, yf - 0.14, 4.95), (1.95 * math.cos(a), yf - 0.14, 4.95 + 1.95 * math.sin(a)), 0.07)
    m.box("t_ashlar", (0, yf - 0.1, 9.3), (9.6, 0.3, 1.7))
    m.box("t_trim", (0, yf - 0.16, 10.2), (10.0, 0.44, 0.16))
    m.box("t_trim", (0, yf - 0.16, 8.4), (10.0, 0.44, 0.16))
    text(m, "UNION STATION", 0, yf - 0.27, 9.3, 0.82, "g_gold", depth=0.06)
    m.cyl("t_ashlar", (0, yf - 0.02, 14.4), 2.45, 0.3, sides=40, rot=RXq(90))
    clock(m, "LmStation", (0, yf - 0.36, 14.4), '-y', 1.9)
    for z, o, t in ((17.7, 0.5, 0.3), (18.2, 1.2, 0.35), (18.5, 1.7, 0.25)):
        m.box("t_trim", (0, -9.6, z), (10 + o, 2 + o, t))
    m.box("t_ashlar", (0, -9.6, 19.1), (8.0, 1.8, 1.1))
    m.prism("t_ashlar", [(-4.0, 19.6), (4.0, 19.6), (0, 21.0)], 'y', -10.5, -8.7)
    for s in (-1, 1):
        m.prism("t_trim", [(s * 4.5, 19.55), (0, 21.02), (0, 21.24), (s * 4.5, 19.77)][::s], 'y', -10.75, -8.5)
        m.box("t_ashlar", (s * 4.6, -9.6, 19.1), (1.0, 1.6, 1.0))
        m.cyl("t_roof_slate", (s * 4.6, -9.6, 19.6), 0.8, 1.6, sides=4, r1=0.03, rot=Matrix.Rotation(math.pi / 4, 4, 'Z'))
    # the glazed iron canopy over the main door, hung on rods
    m.box("t_pane", (0, -12.6, 3.95), (9.4, 3.4, 0.05))
    for x in (-4.7, -2.35, 0.0, 2.35, 4.7):
        m.box("t_iron", (x, -12.6, 3.99), (0.1, 3.5, 0.14))
    for y in (-10.95, -14.3):
        m.box("t_iron", (0, y, 3.99), (9.6, 0.14, 0.26))
    for s in (-1, 1):
        m.beam("t_iron", (s * 4.3, -14.2, 4.1), (s * 4.3, -10.6, 7.6), 0.06)


def convention_outside(m):
    """The Convention Center from the street (B1604): white steel frames along the glass, stone ends, a wide floating
    canopy on slanted white legs, the name over the doors and event banners. It was a plain blue glass box."""
    y0, y1, w, h = -23.0, 23.0, 56.0, 12.0
    for s in (-1, 1):
        for yy in (y0, y1):                                                # stone ends
            m.box("t_ashlar", (s * 26.6, yy, 6.4), (3.4, 1.0, 12.8))
            m.box("t_ashlar", (s * 28.0, yy - (1 if yy > 0 else -1) * 1.4, 6.4), (1.0, 3.4, 12.8))
        m.box("t_ashlar", (s * 28.05, 0, 0.45), (0.3, 46.0, 0.9))
        for k in range(12):                                                # fins down the sides
            y = -18.7 + k * 3.4
            m.box("t_white", (s * 28.35, y, 6.2), (0.7, 0.16, 12.4))
    for xa, xb in ((-28.0, -11.4), (-8.6, -2.2), (2.2, 8.6), (11.4, 28.0)):
        m.box("t_ashlar", ((xa + xb) / 2, y0 - 0.05, 0.45), (xb - xa, 0.3, 0.9))
    m.box("t_ashlar", (0, y1 + 0.05, 0.45), (w, 0.3, 0.9))
    for k in range(15):
        x = -23.8 + k * 3.4
        lo = 7.0 if any(abs(x - c) < g for c, g in ((0.0, 2.3), (-10.0, 1.6), (10.0, 1.6))) else 0.0
        m.box("t_white", (x, y0 - 0.35, (lo + 12.4) / 2), (0.16, 0.7, 12.4 - lo))
        m.box("t_white", (x, y1 + 0.35, 6.2), (0.16, 0.7, 12.4))
    for s in (-1, 1):                                                      # the roof's deep white edge, over the ceiling's edge
        m.box("t_white", (0, s * 23.6, 12.1), (58.6, 1.6, 1.3))
        m.box("t_white", (s * 28.5, 0, 12.1), (1.8, 45.6, 1.3))
        m.box("t_blue", (0, s * 24.42, 12.1), (58.7, 0.06, 0.3))
        m.box("t_blue", (s * 29.42, 0, 12.1), (0.06, 48.7, 0.3))
    # the canopy
    m.box("t_white", (0, -27.2, 6.7), (44.0, 8.6, 0.5))
    m.box("t_blue", (0, -31.52, 6.7), (44.1, 0.06, 0.24))
    for k in range(10):
        for j in range(2):
            m.box("lamp_bulb", (-19.8 + 4.4 * k, -25.4 - 3.4 * j, 6.43), (1.5, 0.26, 0.05))
    for x in (-19.0, -14.4, -5.4, 5.4, 14.4, 19.0):                         # slanted legs in pairs
        m.cyl("t_ashlar", (x, -29.6, 0.0), 0.55, 0.5, sides=18)
        for e in (-1.3, 1.3):
            m.beam("t_white", (x, -29.6, 0.45), (x + e, -29.6, 6.5), 0.24)
    m.box("t_white", (0, -30.9, 7.35), (21.0, 0.3, 0.14))
    for k in range(6):
        m.beam("t_steel", (-10.0 + 4.0 * k, -30.9, 6.9), (-10.0 + 4.0 * k, -30.9, 7.4), 0.1)
    m.box("t_blue", (0, -30.95, 8.2), (21.4, 0.3, 1.7))
    text(m, "CONVENTION CENTER", 0, -31.12, 8.2, 1.0, "t_white", depth=0.08)
    for i, x in enumerate((-20.4, -13.6, 13.6, 20.4)):                      # event banners on the glass
        m.box(("t_red", "g_orange", "t_green", "t_blue")[i], (x, y0 - 0.8, 9.6), (2.3, 0.05, 3.9))
        m.box("t_steel", (x, y0 - 0.8, 11.6), (2.6, 0.08, 0.08))
        m.box("t_steel", (x, y0 - 0.8, 7.6), (2.6, 0.08, 0.08))
        for e in (-1.2, 1.2):
            m.beam("t_steel", (x + e, y0 - 0.85, 11.6), (x + e, y0 + 0.05, 11.6), 0.06)
        painting(m, x, y0 - 0.86, 9.8, 1.8, 2.3, axis='x', sgn=-1, seed=(720, 723, 726, 729)[i], frame="t_white")


def opera_outside(m, Z):
    """The Opera House from the street (B1606): a rose-and-cream front with arched windows, paired pilasters and a
    balustrade, a windowed drum under a green copper dome with gilt ribs, and the stage tower behind. It was a blue
    glass box in front of three bare white eggs."""
    R_ = "t_plaster_rose"
    yf = -19.0
    # the wings and the stage tower
    m.box(R_, (0, 4.0, Z + 3.7), (46.0, 27.2, 7.4))
    m.box(R_, (0, 14.4, 15.4), (20.0, 6.0, 10.0))
    m.box("t_trim", (0, 14.4, 20.5), (20.8, 6.8, 0.4))
    m.box("t_roof_green", (0, 14.4, 20.95), (19.4, 5.4, 0.5))
    for x in (-7.0, -3.5, 0.0, 3.5, 7.0):
        tall_window(m, 'x', 17.4, 1, x, 12.6, 1.3, 3.6, hood="arch", bars=(2, 4))
    for s_ in (-1, 1):
        for y in (-5.8, -0.4, 5.0, 10.4, 14.8):
            tall_window(m, 'y', s_ * 23.0, s_, y, Z + 1.4, 1.7, 3.2, hood="arch", bars=(3, 4))
        for y in (-8.9, -3.1, 2.3, 7.7, 12.6, 16.9):
            m.box("t_trim", (s_ * 23.08, y, Z + 3.7), (0.3, 0.8, 7.4))
        tall_window(m, 'x', -9.6, -1, s_ * 20.6, Z + 1.4, 1.7, 3.2, hood="arch", bars=(3, 4))
        for x in (6.0, 12.0, 18.0):
            tall_window(m, 'x', 17.6, 1, s_ * x, Z + 1.4, 1.7, 3.2, hood="arch", bars=(3, 4))
    # a stone foot and the cornice, all the way round
    for s_ in (-1, 1):
        m.box("t_ashlar", (s_ * 23.12, 4.0, Z + 0.4), (0.3, 27.5, 0.8))
        m.box("t_trim", (s_ * 23.15, 4.0, Z + 7.2), (0.7, 27.9, 0.5))
        m.box("t_trim", (s_ * 20.75, -9.75, Z + 7.2), (4.2, 0.7, 0.5))
        m.box("t_ashlar", (s_ * 20.65, -9.7, Z + 0.4), (4.7, 0.3, 0.8))
        m.box("t_trim", (s_ * 18.15, -14.55, Z + 7.2), (0.7, 8.9, 0.5))
        for y in (-16.6, -12.6):
            tall_window(m, 'y', s_ * 18.0, s_, y, Z + 1.4, 1.5, 3.2, hood="arch", bars=(3, 4))
    m.box("t_trim", (0, 17.75, Z + 7.2), (46.9, 0.7, 0.5))
    m.box("t_ashlar", (0, 17.72, Z + 0.4), (46.3, 0.3, 0.8))
    m.box("t_trim", (0, yf - 0.25, Z + 7.2), (37.3, 0.9, 0.5))
    m.box("t_trim", (0, yf - 0.1, Z + 6.6), (36.5, 0.4, 0.22))
    for k in range(46):
        m.box("t_trim", (-18.0 + 0.8 * k, yf - 0.36, Z + 6.86), (0.3, 0.6, 0.22))
    for xa, xb in ((-18.1, -9.5), (-6.5, -1.8), (1.8, 6.5), (9.5, 18.1)):
        m.box("t_ashlar", ((xa + xb) / 2, yf - 0.06, Z + 0.4), (xb - xa, 0.3, 0.8))
    # the front: a fanlight over every door, arched windows and pilasters with gilt capitals between them
    for x in (-13.6, -4.15, 4.15, 13.6):
        tall_window(m, 'x', yf, -1, x, Z + 1.3, 2.2, 3.1, hood="arch", bars=(4, 5))
    for x, r in ((-8.0, 1.2), (0.0, 1.5), (8.0, 1.2)):
        zc = Z + 3.75
        fan = [(x + r * math.cos(math.pi * k / 16), zc + r * math.sin(math.pi * k / 16)) for k in range(17)]
        m.prism("t_glass", fan, 'y', yf - 0.12, yf + 0.02)
        for a, b in zip(fan, fan[1:]):
            m.beam("t_trim", (a[0], yf - 0.14, a[1]), (b[0], yf - 0.14, b[1]), 0.26)
        for k in range(1, 6):
            a = math.pi * k / 6
            m.beam("g_gold", (x, yf - 0.13, zc), (x + r * math.cos(a), yf - 0.13, zc + r * math.sin(a)), 0.05)
        m.box("t_trim", (x, yf - 0.16, zc - 0.08), (2 * r + 0.5, 0.34, 0.24))
        m.box("t_trim", (x, yf - 0.2, zc + r + 0.1), (0.4, 0.4, 0.55))
        for e in (-1, 1):
            m.box("t_trim", (x + e * (r + 0.2), yf - 0.12, Z + 1.8), (0.24, 0.24, 3.6))
    for x in (-17.4, -16.5, -11.0, -10.1, -6.2, -2.35, 2.35, 6.2, 10.1, 11.0, 16.5, 17.4):
        m.box("t_trim", (x, yf - 0.2, Z + 0.55), (0.76, 0.44, 1.1))
        m.box("t_trim", (x, yf - 0.16, Z + 3.7), (0.56, 0.32, 5.4))
        m.box("g_gold", (x, yf - 0.19, Z + 6.3), (0.72, 0.44, 0.3))
    # the balustrade on the roof, and the name on a raised panel in the middle with a gilt lyre over it
    ZR = Z + 7.45
    for s_ in (-1, 1):
        m.box("t_trim", (s_ * 13.0, yf + 0.1, ZR + 1.0), (10.4, 0.34, 0.16))
        m.box("t_trim", (s_ * 13.0, yf + 0.1, ZR + 0.08), (10.4, 0.34, 0.16))
        for k in range(24):
            m.cyl("t_trim", (s_ * (8.1 + 0.43 * k), yf + 0.1, ZR + 0.14), 0.09, 0.8, sides=8, r1=0.06)
        for x in (12.9, 17.8):
            m.box("t_trim", (s_ * x, yf + 0.1, ZR + 0.6), (0.7, 0.7, 1.2))
            m.lathe("g_gold", [(Vector((s_ * x, yf + 0.1, ZR + z)), r) for z, r in
                               ((1.18, 0.2), (1.3, 0.12), (1.5, 0.3), (1.85, 0.36), (1.95, 0.24), (2.1, 0.1))], sides=14)
    m.box(R_, (0, yf + 0.3, ZR + 1.2), (15.4, 0.9, 2.4))
    for s_ in (-1, 1):
        m.box("t_trim", (s_ * 7.5, yf + 0.25, ZR + 1.25), (0.9, 1.1, 2.5))
    m.box("t_trim", (0, yf - 0.17, ZR + 1.2), (13.2, 0.14, 1.7))
    text(m, "OPERA HOUSE", 0, yf - 0.25, ZR + 1.2, 1.1, "g_gold", depth=0.07)
    m.box("t_trim", (0, yf + 0.25, ZR + 2.55), (16.4, 1.4, 0.3))
    arc = [(5.0 * math.cos(math.pi * k / 16), ZR + 2.7 + 1.9 * math.sin(math.pi * k / 16)) for k in range(17)]
    m.prism(R_, arc, 'y', yf - 0.1, yf + 0.6)
    for a, b in zip(arc, arc[1:]):
        m.beam("t_trim", (a[0], yf - 0.12, a[1]), (b[0], yf - 0.12, b[1]), 0.34)
    for s_ in (-1, 1):                                                     # the lyre
        q = [(0.0, 0.25), (0.42, 0.35), (0.56, 0.7), (0.36, 1.05), (0.44, 1.35)]
        for a, b in zip(q, q[1:]):
            m.beam("g_gold", (s_ * a[0], yf - 0.2, ZR + 2.72 + a[1]), (s_ * b[0], yf - 0.2, ZR + 2.72 + b[1]), 0.12)
    m.beam("g_gold", (-0.5, yf - 0.2, ZR + 3.95), (0.5, yf - 0.2, ZR + 3.95), 0.08)
    for k in range(5):
        m.beam("g_gold", (-0.2 + 0.1 * k, yf - 0.2, ZR + 3.0), (-0.2 + 0.1 * k, yf - 0.2, ZR + 3.95), 0.025)
    # the drum and the dome over the hall
    cy, r, z0, z1 = 1.6, 11.0, Z + 7.3, 16.6
    m.cyl(R_, (0, cy, z0), r, z1 - z0, sides=48)
    for z, o, t in ((z0, 0.35, 0.6), (z1 - 0.7, 0.2, 0.25), (z1 - 0.25, 0.6, 0.4)):
        m.cyl("t_trim", (0, cy, z), r + o, t, sides=48)
    for k in range(24):                                                    # windows and pilasters in turn round the drum
        a = 2 * math.pi * (k + 0.5) / 24
        c, s_ = math.cos(a), math.sin(a)
        m.box("t_trim", ((r + 0.05) * c, cy + (r + 0.05) * s_, (z0 + z1) / 2), (0.5, 0.5, z1 - z0 - 0.2), rot=(0, 0, a))
        a = 2 * math.pi * k / 24
        c, s_ = math.cos(a), math.sin(a)
        m.box("t_trim", ((r - 0.02) * c, cy + (r - 0.02) * s_, 13.6), (0.3, 1.7, 3.7), rot=(0, 0, a))
        m.box("t_glass", ((r + 0.02) * c, cy + (r + 0.02) * s_, 13.6), (0.3, 1.3, 3.3), rot=(0, 0, a))
        for z in (12.8, 13.7, 14.6):
            m.box("t_white", ((r + 0.05) * c, cy + (r + 0.05) * s_, z), (0.3, 1.3, 0.06), rot=(0, 0, a))
        m.box("t_white", ((r + 0.045) * c, cy + (r + 0.045) * s_, 13.6), (0.3, 0.06, 3.3), rot=(0, 0, a))
    zd, hd = z1 + 0.1, 7.4
    _DOME(m, "t_roof_green", (0, cy, zd), r + 0.1, hd, segs=48, rings=12)
    for k in range(24):
        a = 2 * math.pi * (k + 0.5) / 24
        p = [(math.cos(a) * (r + 0.13) * math.cos(t), cy + math.sin(a) * (r + 0.13) * math.cos(t), zd + (hd + 0.03) * math.sin(t))
             for t in (math.pi / 2 * q / 10 for q in range(10))]
        for u, v in zip(p, p[1:]):
            m.beam("g_gold" if k % 3 == 0 else "t_roof_green", u, v, 0.16)
    zt = zd + hd
    m.cyl("t_trim", (0, cy, zt - 0.35), 1.7, 0.5, sides=20)
    for k in range(8):
        a = 2 * math.pi * k / 8
        m.cyl("t_trim", (1.25 * math.cos(a), cy + 1.25 * math.sin(a), zt + 0.1), 0.13, 1.9, sides=8)
    m.cyl("t_glass", (0, cy, zt + 0.1), 0.95, 1.9, sides=16)
    m.cyl("t_trim", (0, cy, zt + 2.0), 1.6, 0.25, sides=20)
    _DOME(m, "g_gold", (0, cy, zt + 2.2), 1.35, 1.2, segs=20, rings=6)
    m.cyl("g_gold", (0, cy, zt + 3.3), 0.07, 1.3, sides=8, r1=0.02)


def stadium_outside(m):
    """The City Stadium from the street (B1606): three open concourses behind brick parapets and tall concrete piers,
    a brick ground floor, club banners, the name over the gate, and a white roof hung from masts. It was a round
    office block with blue windows."""
    at = lambda r, a, z: (r * math.cos(a), r * math.sin(a), z)
    P2 = math.pi / 2
    gates = (-P2, P2)
    near = lambda a, w: any(abs(math.atan2(math.sin(a - g), math.cos(a - g))) < w for g in gates)
    for g in gates:                                                        # the brick ground floor, open at the gates
        for e in (-1, 1):
            a0, a1 = g + e * 0.085, g + e * P2
            for k in range(17):
                u, v = a0 + (a1 - a0) * k / 17, a0 + (a1 - a0) * (k + 1) / 17
                u, v = min(u, v), max(u, v)
                bm = m.bm
                q = [bm.verts.new(at(r, a, z)) for a, r, z in ((u, 62.35, 0), (v, 62.35, 0), (v, 62.35, 3.2), (u, 62.35, 3.2))]
                m._tag([bm.faces.new(q)], "t_brick")
    for z in (3.0, 8.7, 14.4, 20.0):                                       # the concourse floors and their parapets
        _RING(m, "c_concrete", (0, 0, 0), 59.0, 62.7, z, z + 0.4, segs=72)
        if z < 20:
            _RING(m, "t_brick", (0, 0, 0), 62.1, 62.45, z + 0.4, z + 1.35, segs=72)
            _RING(m, "t_trim", (0, 0, 0), 62.0, 62.6, z + 1.35, z + 1.47, segs=72)
    for k in range(36):
        a = 2 * math.pi * (k + 0.5) / 36                                   # the piers, each up to the roof
        m.box("t_wall_gray", at(62.55, a, 11.05), (1.3, 0.95, 22.1), rot=(0, 0, a))
        m.box("t_trim", at(62.55, a, 21.7), (1.6, 1.25, 0.3), rot=(0, 0, a))
        if k % 2 == 0 and not near(a, 0.25):                               # club banners on every other pier
            col = "t_blue" if k % 4 == 0 else "t_red"
            m.box(col, at(63.3, a, 11.6), (0.05, 1.5, 6.4), rot=(0, 0, a))
            m.box("t_white", at(63.32, a, 13.4), (0.05, 1.5, 0.35), rot=(0, 0, a))
            m.box("t_white", at(63.32, a, 9.4), (0.05, 1.5, 0.35), rot=(0, 0, a))
            for z in (8.4, 14.8):
                m.box("t_steel", at(63.25, a, z), (0.12, 1.7, 0.1), rot=(0, 0, a))
        b = 2 * math.pi * k / 36                                           # each bay: ways to the stands, with lit signs
        for z in (3.4, 9.1, 14.8):
            m.box("t_trim", at(60.22, b, z + 1.55), (0.14, 3.6, 3.1), rot=(0, 0, b))
            m.box("t_glass", at(60.27, b, z + 1.4), (0.14, 3.0, 2.8), rot=(0, 0, b))
            m.box("t_white", at(60.3, b, z + 1.4), (0.14, 0.1, 2.8), rot=(0, 0, b))
            m.box("lamp_bulb", at(61.0, b, z + 5.22), (0.24, 2.4, 0.06), rot=(0, 0, b))
            for e in (-1, 1):
                c = b + e * 0.055
                m.box(("t_red", "t_blue")[(k // 9) % 2], at(60.22, c, z + 1.3), (0.1, 1.9, 2.6), rot=(0, 0, c))
        if not near(b, 0.12):                                              # wide shop-front windows in the brick
            m.box("t_trim", at(62.32, b, 1.7), (0.3, 6.2, 2.4), rot=(0, 0, b))
            m.box("t_glass", at(62.37, b, 1.7), (0.3, 5.7, 1.9), rot=(0, 0, b))
            for e in (-0.95, 0.95):
                m.box("t_white", (62.4 * math.cos(b) - e * math.sin(b), 62.4 * math.sin(b) + e * math.cos(b), 1.7), (0.3, 0.1, 1.9), rot=(0, 0, b))
    # the roof: a white edge hung on cables from short masts
    _RING(m, "t_white", (0, 0, 0), 62.95, 63.6, 21.95, 23.0, segs=72)
    _RING(m, "t_blue", (0, 0, 0), 63.55, 63.66, 22.3, 22.6, segs=72)
    _RING(m, "t_white", (0, 0, 0), 45.7, 46.1, 21.8, 22.95, segs=72)
    for k in range(18):
        a = 2 * math.pi * (k + 0.25) / 18
        m.beam("t_white", at(62.4, a, 22.7), at(63.6, a, 30.0), 0.42)
        for r in (47.0, 54.0):
            m.beam("t_steel", at(63.55, a, 29.7), at(r, a, 22.8), 0.1)
        m.beam("t_white", at(46.2, a, 22.95), at(63.0, a, 22.95), 0.36)
    # the way in: brick piers with stone caps, and the name on a wide board over the gate
    for s in (-1, 1):
        m.box("t_brick", (s * 4.3, -63.6, 2.9), (2.2, 2.8, 5.8))
        m.box("t_trim", (s * 4.3, -63.6, 5.9), (2.6, 3.2, 0.24))
        m.box("t_ashlar", (s * 4.3, -63.6, 0.4), (2.4, 3.0, 0.8))
        m.cyl("t_iron", (s * 4.3, -63.6, 6.0), 0.1, 0.5, sides=10)
        m.cyl("lamp_bulb", (s * 4.3, -63.6, 6.45), 0.3, 0.6, sides=16, r1=0.24)
    m.box("t_white", (0, -64.15, 11.8), (25.0, 0.4, 3.4))
    m.box("t_blue", (0, -64.2, 11.8), (24.4, 0.4, 2.8))
    text(m, "CITY STADIUM", 0, -64.42, 11.8, 1.8, "t_white", depth=0.1)
    for x in (-10.0, -5.4, 0.0, 5.4, 10.0):
        for z in (10.6, 13.0):
            m.beam("t_steel", (x, -64.0, z), (x * 0.97, -60.0, z), 0.12)


def market_outside(m):
    """The Market Hall from the street (B1606): a brick and stone gateway with the name and a clock, brick corners,
    glazed gable ends, cast-iron brackets, glazing bars and a slate-topped vent along the ridge. It was a bare frame."""
    for x in range(-24, 25, 6):
        for y in (-14, 14):
            if (x, y) == (0, -14):
                continue
            s = -1 if y < 0 else 1
            m.cyl("t_iron", (x, y, 0.04), 0.42, 0.5, sides=12, r1=0.26)
            m.cyl("t_iron", (x, y, 5.9), 0.24, 0.35, sides=12, r1=0.42)
            for e in (-1, 1):                                              # curved brackets under the beam
                if abs(x + e * 1.4) > 24.5:
                    continue
                p = [(x + e * (0.2 + 1.5 * (1 - math.cos(math.pi / 2 * k / 5))), y, 5.2 + 1.7 * math.sin(math.pi / 2 * k / 5)) for k in range(6)]
                for a, b in zip(p, p[1:]):
                    m.beam("t_iron", a, b, 0.09)
                m.cyl("t_iron", (x + e * 0.62, y + 0.04, 6.45), 0.24, 0.07, sides=16, rot=RXq(90))
    for s in (-1, 1):                                                      # a cut white valance along the eaves
        for k in range(82):
            x = -24.3 + 0.6 * k
            if s < 0 and abs(x) < 5.2:
                continue
            m.box("t_white", (x, s * 14.22, 6.74 - 0.05 * (k % 2)), (0.56, 0.05, 0.36 + 0.1 * (k % 2)))
        m.box("t_iron", (0, s * 14.62, 7.16), (50.2, 0.3, 0.26))            # gutters
    sl = lambda y: 7.2 + 6.5 * (1 - abs(y) / 14.5)
    for k in range(26):                                                    # glazing bars down both slopes
        x = -25.0 + 2.0 * k
        for s in (-1, 1):
            m.beam("t_iron", (x, s * 14.5, 7.24), (x, 0, 13.74), 0.07)
    for y in (3.6, 7.2, 10.8):
        for s in (-1, 1):
            m.beam("t_iron", (-25.0, s * y, sl(y) - 0.08), (25.0, s * y, sl(y) - 0.08), 0.12)
    m.box("t_white", (0, 0, 14.25), (47.0, 1.9, 0.9))                       # the ridge vent, with louvers
    for s in (-1, 1):
        for q in range(4):
            m.box("t_wood_old", (0, s * 0.97, 13.96 + 0.2 * q), (46.4, 0.06, 0.09))
    m.prism("t_roof_slate", [(-1.4, 14.68), (1.4, 14.68), (0, 15.6)], 'x', -23.9, 23.9)
    for x in (-23.9, 23.9):
        m.cyl("t_iron", (x, 0, 15.4), 0.07, 1.3, sides=8, r1=0.02)
        m.cyl("t_iron", (x, 0, 15.75), 0.17, 0.17, sides=12)
    for s in (-1, 1):
        x = s * 24.9                                                       # the glazed gable ends
        m.prism("t_pane", [(-14.3, 7.3), (14.3, 7.3), (0, 13.65)], 'x', x - 0.02, x + 0.02)
        m.box("t_iron", (x, 0, 7.2), (0.3, 29.4, 0.4))
        for k in range(-6, 7):
            m.box("t_white", (x, k * 2.0, (7.3 + sl(k * 2.0)) / 2), (0.12, 0.1, sl(k * 2.0) - 7.3))
        for z in (9.3, 11.4):
            w = 14.5 * (1 - (z - 7.2) / 6.5)
            m.box("t_white", (x, 0, z), (0.14, 2 * w, 0.1))
        for e in (-1, 1):
            m.beam("t_white", (x + s * 0.06, e * 14.6, 7.3), (x + s * 0.06, 0, 13.84), 0.26)
            # brick corners, and a low brick wall under each gable with a wide way in
            m.box("t_brick", (s * 24.7, e * 14.5, 3.9), (1.3, 1.3, 7.8))
            m.box("t_ashlar", (s * 24.7, e * 14.5, 0.45), (1.5, 1.5, 0.9))
            m.box("t_trim", (s * 24.7, e * 14.5, 7.9), (1.6, 1.6, 0.26))
            m.cyl("t_trim", (s * 24.7, e * 14.5, 8.02), 0.5, 0.75, sides=16, r1=0.12)
            m.box("t_brick", (s * 24.8, e * 9.7, 0.5), (0.4, 8.4, 1.0))
            m.box("t_trim", (s * 24.8, e * 9.7, 1.06), (0.56, 8.5, 0.12))
            m.box("t_brick", (s * 24.8, e * 5.3, 0.75), (0.7, 0.7, 1.5))
            m.box("t_trim", (s * 24.8, e * 5.3, 1.56), (0.86, 0.86, 0.14))
    # the gateway
    yg = -15.0
    for s in (-1, 1):
        m.box("t_brick", (s * 4.6, yg, 4.6), (1.7, 1.7, 9.2))
        m.box("t_ashlar", (s * 4.6, yg, 0.55), (1.95, 1.95, 1.1))
        for z in (3.2, 5.6):
            m.box("t_ashlar", (s * 4.6, yg, z), (1.78, 1.78, 0.35))
        m.box("t_trim", (s * 4.6, yg, 9.3), (2.1, 2.1, 0.3))
        m.lathe("t_trim", [(Vector((s * 4.6, yg, 9.4 + z)), r) for z, r in ((0, 0.4), (0.25, 0.22), (0.5, 0.5), (0.9, 0.62), (1.25, 0.45), (1.5, 0.08))], sides=16)
        p = [(s * (3.75 - 2.2 * (1 - math.cos(math.pi / 2 * k / 7))), yg, 4.3 + 2.0 * math.sin(math.pi / 2 * k / 7)) for k in range(8)]
        for a, b in zip(p, p[1:]):
            m.beam("t_iron", a, b, 0.14)
        m.cyl("t_iron", (s * 3.15, yg + 0.05, 5.78), 0.36, 0.1, sides=18, rot=RXq(90))
        m.cyl("lamp_bulb", (s * 4.6, yg - 1.15, 4.3), 0.2, 0.45, sides=14, r1=0.15)
        m.box("t_iron", (s * 4.6, yg - 0.98, 4.8), (0.12, 0.5, 0.08))
    m.box("t_ashlar", (0, yg, 7.35), (7.6, 1.3, 2.0))
    m.box("t_trim", (0, yg, 6.4), (7.6, 1.5, 0.22))
    m.box("t_trim", (0, yg, 8.45), (7.6, 1.6, 0.26))
    text(m, "MARKET HALL", 0, yg - 0.66, 7.42, 0.88, "t_wood_old", depth=0.05)
    m.prism("t_brick", [(-3.7, 8.55), (3.7, 8.55), (3.7, 9.4), (0, 12.6), (-3.7, 9.4)], 'y', yg - 0.55, yg + 0.55)
    for s in (-1, 1):
        m.prism("t_trim", [(s * 3.76, 9.3), (0, 12.56), (0, 12.9), (s * 3.76, 9.64)][::s], 'y', yg - 0.75, yg + 0.75)
    m.cyl("t_trim", (0, yg - 0.5, 10.35), 1.2, 0.24, sides=32, rot=RXq(90))
    clock(m, "LmMarketHall", (0, yg - 0.8, 10.35), '-y', 0.95)


def cityhall_outside(m, F, zt):
    """City Hall from the street (B1607): ochre walls with white stone corners, a steep slate roof with dormers, a
    porch with a balcony over the doors, and a clock tower with an open belfry. It was one more white building with
    a columned front, like the Bank, the Courthouse and the Museum."""
    W_, T_, w, y0, y1, zc = "t_plaster_ochre", "t_trim", 38.0, -12.0, 12.0, zt + 6.4
    m.box(W_, (0, 0, zt + 3.2), (w, 24.0, 6.4))                              # the upper floor, solid
    # corners, foot, string course (over the edge of the hall's ceiling) and a bracketed cornice
    for s in (-1, 1):
        m.box("t_ashlar", (s * 19.06, 0, F / 2 + 0.34), (0.34, 24.3, F + 0.68))
        m.box(T_, (s * 19.06, 0, F + 0.75), (0.44, 24.42, 0.12))
        m.box(T_, (s * 19.05, 0, zt - 0.2), (0.4, 24.44, 0.76))
        m.box(T_, (s * 19.05, 0, zc - 0.25), (0.5, 24.54, 0.46))
        m.box(T_, (s * 19.3, 0, zc + 0.15), (1.0, 25.5, 0.28))
        for yy, sy in ((y0, -1), (y1, 1)):
            for k in range(19):
                z = F + 1.15 + k * 0.62
                if zt - 0.95 < z < zt + 0.5 or z > zc - 0.75:
                    continue
                a, b = (1.15, 0.75) if k % 2 else (0.75, 1.15)
                m.box(T_, (s * (19.07 - a / 2), yy, z), (a, 0.22, 0.56))
                m.box(T_, (s * 19.0, yy + sy * (0.07 - b / 2), z), (0.22, b, 0.56))
        for k in range(20):
            m.box(T_, (s * 19.32, -11.4 + 1.2 * k, zc - 0.1), (0.5, 0.3, 0.42))
        for y in (-9.0, -5.4, -1.8, 1.8, 5.4, 9.0):
            tall_window(m, 'y', s * 19.0, s, y, F + 1.4, 1.5, 3.0, hood="arch", bars=(2, 4))
            tall_window(m, 'y', s * 19.0, s, y, zt + 1.3, 1.4, 3.1, hood="flat", bars=(2, 4))
    m.box("t_ashlar", (0, y1 + 0.06, F / 2 + 0.35), (38.4, 0.34, F + 0.7))
    for yy, sy in ((y0, -1), (y1, 1)):
        m.box(T_, (0, yy + sy * 0.05, zt - 0.2), (38.56, 0.4, 0.8))
        m.box(T_, (0, yy + sy * 0.05, zc - 0.25), (38.66, 0.5, 0.5))
        m.box(T_, (0, yy + sy * 0.3, zc + 0.16), (39.7, 1.0, 0.32))
        for k in range(32):
            m.box(T_, (-18.6 + 1.2 * k, yy + sy * 0.32, zc - 0.1), (0.3, 0.5, 0.42))
    for xa, xb in ((-19.1, -13.2), (-10.8, -3.3), (3.3, 10.8), (13.2, 19.1)):
        m.box("t_ashlar", ((xa + xb) / 2, y0 - 0.06, F / 2 + 0.35), (xb - xa, 0.34, F + 0.7))
        m.box(T_, ((xa + xb) / 2, y0 - 0.06, F + 0.76), (xb - xa, 0.44, 0.12))
    for x in (-15.9, -8.2, 8.2, 15.9):
        tall_window(m, 'x', y0, -1, x, F + 1.4, 1.7, 3.0, hood="arch", bars=(3, 4))
    for x in (-16.4, -12.9, -9.4, -5.9, 5.9, 9.4, 12.9, 16.4):
        tall_window(m, 'x', y0, -1, x, zt + 1.3, 1.5, 3.1, hood="gable", bars=(3, 4))
    for x in (-15.0, -10.0, -5.0, 0.0, 5.0, 10.0, 15.0):
        tall_window(m, 'x', y1, 1, x, F + 1.4, 1.6, 3.0, hood="arch", bars=(3, 4))
        tall_window(m, 'x', y1, 1, x, zt + 1.3, 1.5, 3.1, hood="flat", bars=(3, 4))
    for x in (-12.0, 12.0):                                                # the side doors: steps, a frame and a hood
        lobby_steps(m, x, y0 - 0.3, 2.6, F, mat="t_ashlar")
        for e in (-1, 1):
            m.box(T_, (x + e * 1.12, y0 - 0.12, F + 1.65), (0.36, 0.34, 3.3))
        m.box(T_, (x, y0 - 0.12, F + 3.5), (2.7, 0.36, 0.42))
        m.box(T_, (x, y0 - 0.32, F + 3.8), (3.1, 0.8, 0.16))
    # the steep slate roof, with dormers
    zr, zh, i = zc + 0.32, 4.3, 3.0
    a = [(-19.3, -12.3, zr), (19.3, -12.3, zr), (19.3, 12.3, zr), (-19.3, 12.3, zr)]
    b = [(-19.3 + i, -12.3 + i, zr + zh), (19.3 - i, -12.3 + i, zr + zh), (19.3 - i, 12.3 - i, zr + zh), (-19.3 + i, 12.3 - i, zr + zh)]
    for k in range(4):
        j = (k + 1) % 4
        m.poly("t_roof_slate", [a[k], a[j], b[j], b[k]])
        m.beam(T_, a[k], b[k], 0.24)
        m.beam(T_, b[k], b[j], 0.4)
    m.poly("t_roof_slate", b)
    for k in range(4):                                                     # iron cresting round the top
        j = (k + 1) % 4
        L = math.dist(b[k], b[j])
        n = int(L / 0.7)
        for q in range(n + 1):
            u = q / n
            x, y = b[k][0] + (b[j][0] - b[k][0]) * u, b[k][1] + (b[j][1] - b[k][1]) * u
            if y < -9 and abs(x) < 3.9:
                continue
            m.box("t_iron", (x, y, zr + zh + 0.5), (0.05, 0.05, 0.7))
            m.box("t_iron", (x, y, zr + zh + 0.9), (0.14, 0.14, 0.14), rot=(0, 0, math.pi / 4))
    for x in (-14.65, -7.65, 7.65, 14.65):
        for yy, sy in ((-12.3, -1), (12.3, 1)):
            f = yy - sy * 0.35
            m.box(T_, (x, f - sy * 1.0, zr + 1.35), (1.9, 2.0, 2.1))
            m.box("t_glass", (x, f + sy * 0.02, zr + 1.35), (1.2, 0.1, 1.5))
            m.box("t_white", (x, f + sy * 0.06, zr + 1.35), (0.07, 0.08, 1.5))
            m.box("t_white", (x, f + sy * 0.06, zr + 1.5), (1.2, 0.08, 0.07))
            m.prism(T_, [(x - 1.15, zr + 2.4), (x + 1.15, zr + 2.4), (x, zr + 3.2)], 'y', *sorted((f + sy * 0.15, f - sy * 1.9)))
            for e in (-1, 1):
                m.prism("t_roof_slate", [(x + e * 1.3, zr + 2.36), (x, zr + 3.2), (x, zr + 3.36), (x + e * 1.3, zr + 2.52)][::e], 'y', *sorted((f + sy * 0.25, f - sy * 2.2)))
    # the porch: stone piers, a frieze with the name and a balcony over the doors
    m.box("t_ashlar", (0, -13.75, F / 2), (12.4, 3.5, F))
    for k in range(6):
        top = F - (k + 0.0) * F / 6
        if k:
            m.box("t_ashlar", (0, -15.5 - 0.38 * (k - 0.5), top / 2), (12.4, 0.38, top))
    for x in (-5.4, 0.0, 5.4):
        m.box("t_ashlar", (x, -14.9, F + 0.5), (1.15, 1.15, 1.0))
        m.box("t_ashlar", (x, -14.9, F + 2.8), (0.92, 0.92, 4.0))
        m.box(T_, (x, -14.9, F + 4.75), (1.2, 1.2, 0.24))
        if x:
            m.box("t_ashlar", (x, y0 - 0.2, F + 2.45), (0.92, 0.5, 4.7))
    m.box("t_ashlar", (0, -13.65, F + 5.45), (12.0, 3.5, 1.2))
    m.box(T_, (0, -13.65, F + 6.12), (12.7, 3.9, 0.24))
    text(m, "CITY HALL", 0, -15.43, F + 5.45, 0.78, "t_wood_old", depth=0.05)
    zb = F + 6.24
    for xa, ya, xb, yb in ((-6.0, -15.35, 6.0, -15.35), (-6.0, -15.35, -6.0, -12.1), (6.0, -15.35, 6.0, -12.1)):
        L = math.hypot(xb - xa, yb - ya)
        m.beam(T_, (xa, ya, zb + 0.95), (xb, yb, zb + 0.95), 0.2)
        n = int(L / 0.42)
        for q in range(n):
            u = (q + 0.5) / n
            m.cyl(T_, (xa + (xb - xa) * u, ya + (yb - ya) * u, zb), 0.08, 0.88, sides=8, r1=0.055)
    for x in (-6.0, 0.0, 6.0):
        m.box(T_, (x, -15.35, zb + 0.55), (0.42, 0.42, 1.1))
    for x in (-3.2, 3.2):                                                  # lanterns by the doors
        m.box("t_iron", (x, -12.35, F + 3.2), (0.1, 0.5, 0.08))
        m.cyl("lamp_bulb", (x, -12.6, F + 2.65), 0.16, 0.45, sides=12, r1=0.2)
    # the clock tower
    tw, ty = 7.0, -9.4
    yf = ty - tw / 2
    z1 = 25.2
    m.box(W_, (0, ty, (zt + 0.2 + z1) / 2), (tw, tw, z1 - zt - 0.2))
    for sx in (-1, 1):
        for sy in (-1, 1):
            for k in range(27):
                z = zt + 0.6 + k * 0.62
                if z > z1 - 0.3:
                    break
                c, d = (1.1, 0.7) if k % 2 else (0.7, 1.1)
                m.box(T_, (sx * (tw / 2 + 0.06 - c / 2), ty + sy * tw / 2, z), (c, 0.2, 0.56))
                m.box(T_, (sx * tw / 2, ty + sy * (tw / 2 + 0.06 - d / 2), z), (0.2, d, 0.56))
    tall_window(m, 'x', yf, -1, 0, zb + 0.15, 1.9, 3.3, hood="arch", bars=(4, 5))
    for x in (-2.15, 2.15):
        tall_window(m, 'x', yf, -1, x, zb + 0.7, 0.7, 2.6, hood="flat", bars=(2, 4))
    for z in (zc + 0.16, 19.4, z1):
        m.box(T_, (0, ty, z), (tw + 0.9, tw + 0.9, 0.36))
    for x in (-1.75, 0.0, 1.75):
        tall_window(m, 'x', yf, -1, x, 15.6, 0.8, 2.2, hood="arch", bars=(2, 4))
    m.cyl(T_, (0, yf - 0.02, 22.3), 2.2, 0.26, sides=40, rot=RXq(90))
    clock(m, "LM_CityHall", (0, yf - 0.32, 22.3), '-y', 1.7)
    for s in (-1, 1):
        clock(m, "LM_CityHall", (s * (tw / 2 + 0.1), ty, 22.3), 'x' if s > 0 else '-x', 1.7)
    zb = z1 + 0.18                                                         # the open belfry with its bell
    m.box(T_, (0, ty, zb + 0.3), (6.4, 6.4, 0.6))
    for sx in (-1, 0, 1):
        for sy in (-1, 0, 1):
            if sx or sy:
                c = 1.0 if sx and sy else 0.45
                m.box(W_ if sx and sy else T_, (sx * 2.6, ty + sy * 2.6, zb + 2.2), (c, c, 3.4))
    for s in (-1, 1):
        for q in range(9):
            for x, y in ((-2.0 + 0.5 * q, ty + s * 2.85), (s * 2.85, ty - 2.0 + 0.5 * q)):
                m.cyl(T_, (x, y, zb + 0.6), 0.06, 0.7, sides=8)
        m.box(T_, (0, ty + s * 2.85, zb + 1.36), (5.0, 0.16, 0.12))
        m.box(T_, (s * 2.85, ty, zb + 1.36), (0.16, 5.0, 0.12))
    m.box(T_, (0, ty, zb + 4.1), (6.8, 6.8, 0.5))
    m.lathe("g_gold", [(Vector((0, ty, zb + z)), r) for z, r in ((1.7, 0.95), (1.85, 0.8), (2.4, 0.6), (2.9, 0.5), (3.15, 0.25), (3.25, 0.05))], sides=24)
    m.beam("t_wood_old", (-2.4, ty, zb + 3.45), (2.4, ty, zb + 3.45), 0.24)
    m.box("t_iron", (0, ty, zb + 3.3), (0.12, 0.12, 0.4))
    zs = zb + 4.35                                                         # a bell-cast slate spire
    c4 = Matrix.Rotation(math.pi / 4, 4, 'Z')
    q2 = math.sqrt(2)
    m.cyl("t_roof_slate", (0, ty, zs), 3.5 * q2, 1.1, sides=4, r1=2.3 * q2, rot=c4)
    m.cyl("t_roof_slate", (0, ty, zs + 1.1), 2.3 * q2, 6.6, sides=4, r1=0.12, rot=c4)
    m.cyl("g_gold", (0, ty, zs + 7.5), 0.2, 0.3, sides=12)
    m.cyl("g_gold", (0, ty, zs + 7.7), 0.08, 1.9, sides=8, r1=0.02)


def pavilion_outside(m, w, d, HH):
    """The park cafe from outside (B1607): sage boards, white corner boards, bracketed posts and pickets, window boxes,
    a boarded gable with a round window, hanging lanterns and a little lantern tower on the roof."""
    T_, zf, yp = "t_white", 0.6, -d / 2 - 4.2
    for s in (-1, 1):                                                      # corner boards, foot and a frieze over the hall's edge
        for yy in (-d / 2, d / 2):
            m.box(T_, (s * w / 2, yy, zf + HH / 2), (0.3, 0.3, HH))
        m.box(T_, (s * (w / 2 + 0.03), 0, zf + HH + 0.02), (0.16, d + 0.2, 0.56))
        m.box(T_, (0, s * (d / 2 + 0.03), zf + HH + 0.02), (w + 0.2, 0.16, 0.56))
        m.box(T_, (s * (w / 2 + 0.03), 0, zf + 0.14), (0.12, d + 0.1, 0.28))
    for x in (-7.6, -4.2, 0.4, 7.6):                                       # the back (B1615: a blank wall)
        tall_window(m, 'x', d / 2, 1, x, zf + 1.1, 1.5, 1.9, trim=T_, bars=(3, 3))
        for e in (-1, 1):
            m.box("t_green", (x + e * 1.42, d / 2 + 0.07, zf + 2.05), (0.62, 0.08, 2.0))
            for q in range(7):
                m.box("t_green", (x + e * 1.42, d / 2 + 0.12, zf + 1.24 + q * 0.27), (0.48, 0.04, 0.16))
    service_door(m, 4.0, d / 2, z=zf, mat="t_red")
    step = (w + 5.0) / 6
    for k in range(7):
        x = -w / 2 - 2.5 + k * step
        if k < 6:
            m.box(T_, (x + step / 2, yp, zf + HH - 0.06), (step, 0.2, 0.22))
        if k == 3:                                                         # clear in front of the steps and the door
            continue
        m.box(T_, (x, yp, zf + 0.5), (0.4, 0.4, 1.0))
        m.box(T_, (x, yp, zf + 1.04), (0.48, 0.48, 0.08))
        m.box(T_, (x, yp, zf + HH - 0.32), (0.42, 0.42, 0.16))
        for e in (-1, 1):                                                  # curved brackets with a turned drop
            if (k == 0 and e < 0) or (k == 6 and e > 0):
                continue
            p = [(x + e * (0.14 + 1.0 * (1 - math.cos(math.pi / 2 * q / 6))), yp, zf + HH - 1.15 + 1.0 * math.sin(math.pi / 2 * q / 6)) for q in range(7)]
            for a, b in zip(p, p[1:]):
                m.beam(T_, a, b, 0.1)
            m.cyl(T_, (x + e * 0.42, yp + 0.03, zf + HH - 0.42), 0.15, 0.06, sides=14, rot=RXq(90))
        if k < 6:
            xm = x + step / 2
            for q in range(10):                                            # a cut fringe under the beam
                m.box(T_, (x + step * (q + 0.5) / 10, yp - 0.09, zf + HH - 0.24 - 0.04 * (q % 2)), (step / 10 - 0.05, 0.04, 0.16 + 0.08 * (q % 2)))
            xl = xm + (-1.0 if k == 2 else 1.0 if k == 3 else 0.0)          # clear of the name board
            m.beam("t_iron", (xl, yp, zf + HH - 0.15), (xl, yp, zf + HH - 0.55), 0.03)
            m.cyl("t_iron", (xl, yp, zf + HH - 0.6), 0.15, 0.08, sides=10, r1=0.05)
            m.cyl("lamp_bulb", (xl, yp, zf + HH - 0.86), 0.1, 0.27, sides=10, r1=0.12)
            if k not in (2, 3):
                m.box(T_, (xm, yp, zf + 0.92), (step, 0.09, 0.08))
                m.box(T_, (xm, yp, zf + 0.14), (step, 0.07, 0.07))
                for q in range(18):
                    m.box(T_, (x + step * (q + 0.5) / 18, yp, zf + 0.53), (0.06, 0.05, 0.74))
    # window boxes with flowers
    def box_of_flowers(x, y, L, ax):
        s = (L, 0.32, 0.26) if ax == 'x' else (0.32, L, 0.26)
        m.box("t_wood", (x, y, zf + 0.9), s)
        for q in range(int(L / 0.17)):
            u = -L / 2 + 0.12 + 0.17 * q
            px, py = (x + u, y + 0.05 * (-1) ** q) if ax == 'x' else (x + 0.05 * (-1) ** q, y + u)
            m.lathe("g_leaf", [(Vector((px, py, zf + 1.0 + z)), r) for z, r in ((0, 0.05), (0.1, 0.13), (0.2, 0.02))], sides=6)
            m.lathe(("t_petal", "t_red", "t_white")[q % 3], [(Vector((px, py - 0.03, zf + 1.14 + z)), r) for z, r in ((0, 0.02), (0.05, 0.08), (0.1, 0.02))], sides=6)
    box_of_flowers(5.5, -d / 2 - 0.2, 5.6, 'x')
    for s in (-1, 1):
        box_of_flowers(s * (w / 2 + 0.2), 0.0, 7.0, 'y')
    # the gables: boards, a round window and a trimmed edge
    yc, hy, zr, h = -1.5, (d + 9.6) / 2, zf + HH + 0.25, 2.6
    for s in (-1, 1):
        x = s * (w / 2 + 2.6)
        m.prism("t_siding_sage", [(yc - hy + 0.5, zr), (yc + hy - 0.5, zr), (yc, zr + h - 0.12)], 'x', x - 0.06, x + 0.06)
        m.box(T_, (x + s * 0.06, yc, zr + 0.02), (0.2, 2 * hy - 0.6, 0.24))
        m.cyl(T_, (x, yc, zr + 1.1), 0.62, 0.24, sides=24, rot=RY(90))
        m.cyl("t_glass", (x, yc, zr + 1.1), 0.5, 0.3, sides=24, rot=RY(90))
        m.box(T_, (x + s * 0.16, yc, zr + 1.1), (0.05, 0.06, 1.0))
        m.box(T_, (x + s * 0.16, yc, zr + 1.1), (0.05, 1.0, 0.06))
        for e in (-1, 1):
            m.beam(T_, (s * (w / 2 + 3.52), yc + e * hy, zr + 0.0), (s * (w / 2 + 3.52), yc, zr + h + 0.02), 0.26)
    for yy in (yc - hy, yc + hy):
        m.box(T_, (0, yy, zr - 0.02), (w + 7.0, 0.12, 0.24))
    # the lantern tower on the ridge
    z = zr + h - 0.5
    m.box(T_, (0, yc, z + 0.35), (2.5, 2.5, 0.7))
    m.box("t_siding_sage", (0, yc, z + 1.2), (1.9, 1.9, 1.2))
    for sx, sy in ((0, -1), (0, 1), (-1, 0), (1, 0)):
        m.box("t_glass", (sx * 0.95, yc + sy * 0.95, z + 1.25), (1.2 if sy else 0.08, 1.2 if sx else 0.08, 0.85))
        m.box(T_, (sx * 0.98, yc + sy * 0.98, z + 1.25), (0.06 if sy else 0.08, 0.06 if sx else 0.08, 0.85))
    m.box(T_, (0, yc, z + 1.88), (2.3, 2.3, 0.16))
    m.cyl("t_roof_green", (0, yc, z + 1.96), 1.75, 1.3, sides=4, r1=0.08, rot=Matrix.Rotation(math.pi / 4, 4, 'Z'))
    m.cyl("t_iron", (0, yc, z + 3.2), 0.035, 1.0, sides=8)
    m.beam("t_iron", (-0.5, yc, z + 3.7), (0.5, yc, z + 3.7), 0.04)
    m.prism("t_iron", [(0.4, z + 3.56), (0.75, z + 3.7), (0.4, z + 3.84)], 'y', yc - 0.02, yc + 0.02)
    # crossed laths along the deck's front edge
    for s in (-1, 1):
        for q in range(26):
            x = s * (1.75 + 0.42 * q)
            m.beam(T_, (x, -12.02 - 0.03, 0.06), (x + s * 0.42, -12.02 - 0.03, 0.5), 0.04)
            m.beam(T_, (x + s * 0.42, -12.02 - 0.05, 0.06), (x, -12.02 - 0.05, 0.5), 0.04)
        m.box(T_, (s * 7.35, -12.06, 0.54), (11.3, 0.1, 0.08))


def poolhouse_outside(m, d):
    """The City Pool's bathhouse (B1607): a white front with a blue tiled foot, round windows, a stepped middle with a
    wave, striped awnings, and a blue water slide with stairs. It was a gray box with flat colored squares."""
    yf, yc = d / 2 - 7.5, d / 2 - 4.0
    m.box("t_blue", (0, d / 2 - 0.46, 0.75), (40.0, 0.14, 1.1))               # the back (B1611: a blank white wall)
    m.box("t_white", (0, d / 2 - 0.44, 1.34), (40.1, 0.2, 0.1))
    for k in range(9):
        wx = -17.8 + k * 4.45
        if k in (2, 6):
            service_door(m, wx, d / 2 - 0.42, mat="t_blue")
            continue
        m.cyl("t_trim", (wx, d / 2 - 0.36, 2.9), 0.78, 0.26, sides=28, rot=RXq(90))
        m.cyl("t_glass", (wx, d / 2 - 0.33, 2.9), 0.62, 0.26, sides=28, rot=RXq(90))
    doors = ((-12.5, 1.1), (0.0, 1.35), (12.5, 1.1))
    edges = [-20.0] + [v for x, g in doors for v in (x - g, x + g)] + [20.0]
    for xa, xb in zip(edges[::2], edges[1::2]):
        L, x = xb - xa, (xa + xb) / 2
        m.box("t_blue", (x, yf - 0.03, 0.75), (L, 0.14, 1.1))               # tiled foot with a white line grid
        m.box("t_white", (x, yf - 0.06, 1.34), (L, 0.2, 0.1))
        for q in range(1, int(L / 0.55)):
            m.box("t_white", (xa + L * q / int(L / 0.55), yf - 0.1, 0.75), (0.03, 0.02, 1.08))
        m.box("t_white", (x, yf - 0.1, 0.75), (L, 0.02, 0.03))
        n = 3 if L > 8 else 2
        for q in range(n):                                                 # round windows
            wx = xa + L * (q + 0.5) / n
            m.cyl("t_white", (wx, yf - 0.02, 2.6), 0.78, 0.26, sides=28, rot=RXq(90))
            m.cyl("t_glass", (wx, yf - 0.05, 2.6), 0.62, 0.26, sides=28, rot=RXq(90))
            m.box("t_white", (wx, yf - 0.2, 2.6), (0.06, 0.06, 1.24))
            m.box("t_white", (wx, yf - 0.2, 2.6), (1.24, 0.06, 0.06))
    for s in (-1, 1):                                                      # the roof's edge, blue and white, over the hall's edge
        m.box("t_white", (0, yc + s * 3.98, 5.12), (41.1, 0.16, 0.86))
        m.box("t_blue", (0, yc + s * 4.04, 5.12), (41.16, 0.12, 0.2))
        m.box("t_white", (s * 20.48, yc, 5.12), (0.16, 8.1, 0.86))
        m.box("t_blue", (s * 20.54, yc, 5.12), (0.12, 8.2, 0.2))
    # the stepped middle with a wave
    m.box("t_white", (0, yf - 0.6, 5.9), (13.0, 0.5, 1.1))
    m.box("t_white", (0, yf - 0.6, 6.93), (9.0, 0.5, 0.94))
    m.box("t_blue", (0, yf - 0.6, 6.5), (13.3, 0.6, 0.12))
    m.box("t_blue", (0, yf - 0.6, 7.46), (9.3, 0.6, 0.14))
    for j, mt in ((0, "t_blue"), (1, "t_wall_blue")):
        p = [(-4.0 + 0.25 * q, 6.98 - 0.42 * j + 0.17 * math.sin(q * math.pi / 4 + j)) for q in range(33)]
        for a, b in zip(p, p[1:]):
            m.beam(mt, (a[0], yf - 0.88, a[1]), (b[0], yf - 0.88, b[1]), 0.13)
    # striped awnings over the doors
    for (x, g), mt in zip(doors, ("t_blue", "t_red", "t_blue")):
        if x == 0:
            g = 2.6
        n = int(g * 2.6 / 0.4)
        aw = g * 2.6 / n
        for q in range(n):
            xx = x - g * 1.3 + aw * (q + 0.5)
            c = mt if q % 2 else "t_white"
            m.poly(c, [(xx - aw / 2, yf - 1.5, 2.95), (xx + aw / 2, yf - 1.5, 2.95), (xx + aw / 2, yf - 0.05, 3.2), (xx - aw / 2, yf - 0.05, 3.2)])
            m.box(c, (xx, yf - 1.5, 2.86), (aw, 0.03, 0.22))
        for e in (-1, 1):
            m.beam("t_steel", (x + e * g * 1.28, yf - 1.48, 2.94), (x + e * g * 1.28, yf - 0.02, 2.6), 0.04)
    # the slide: a railed tower with stairs, and a curved flume down to the pool's edge
    tx, ty, h = 18.6, -0.6, 3.6
    for ex in (-0.8, 0.8):
        for ey in (-0.8, 0.8):
            m.cyl("t_steel", (tx + ex, ty + ey, 0.2), 0.07, h + 0.9, sides=10)
    m.box("t_blue", (tx, ty, h + 0.1), (1.8, 1.8, 0.12))
    for ey in (-0.8, 0.8):
        for z in (0.5, 1.0):
            m.beam("t_steel", (tx - 0.8, ty + ey, h + 0.1 + z), (tx + 0.8, ty + ey, h + 0.1 + z), 0.05)
    n = 16
    for q in range(n):                                                     # stairs up from the far side
        u = (q + 0.5) / n
        m.box("t_steel", (tx + 0.9 + (1 - u) * 3.6, ty, 0.2 + h * (q + 1) / n - 0.03), (0.24, 1.0, 0.06))
    for ey in (-0.52, 0.52):
        m.beam("t_blue", (tx + 4.5, ty + ey, 0.25), (tx + 0.85, ty + ey, h + 0.1), 0.12)
        m.beam("t_steel", (tx + 4.5, ty + ey, 1.2), (tx + 0.85, ty + ey, h + 1.1), 0.05)
        for q in range(5):
            u = q / 4
            m.beam("t_steel", (tx + 4.5 - 3.65 * u, ty + ey, 0.25 + (h - 0.15) * u), (tx + 4.5 - 3.65 * u, ty + ey, 1.2 + (h - 0.1) * u), 0.04)
    path = []
    N = 26
    for q in range(N + 1):
        t = q / N
        x = tx - 0.9 - 5.9 * t
        y = ty + 3.4 * math.sin(math.pi * t) + 2.0 * t
        z = h + 0.2 - (h - 0.55) * (t ** 0.85)
        path.append(Vector((x, y, z)))
    rows = []
    for q, p in enumerate(path):
        f = (path[min(q + 1, N)] - path[max(q - 1, 0)]).normalized()
        side = Vector((-f.y, f.x, 0)).normalized()
        rows.append([p + side * (r * math.cos(a)) + Vector((0, 0, 0.5 - r * math.sin(a))) for r in (0.5, 0.54) for a in [math.pi * k / 8 for k in range(9)]])
    for a, b in zip(rows, rows[1:]):
        for k in range(8):                                                 # the trough's inside and its underside
            m.poly("t_blue", [a[k], a[k + 1], b[k + 1], b[k]])
            m.poly("t_blue", [b[k + 9], b[k + 10], a[k + 10], a[k + 9]])
        for k in (0, 8):
            m.beam("t_white", a[k], b[k], 0.09)
    for q in (6, 13, 20):
        p = path[q]
        m.cyl("t_steel", (p.x, p.y, 0.2), 0.08, p.z - 0.2, sides=10)


def bank_outside(m, w, d, F, h, DW, DH):
    """The City Bank from the street (B1608): a heavy granite block with a giant arched window in bronze over the
    doors, square pilasters, a carved name and lamps on the steps. It had the same columned front as the Courthouse and
    the Museum, with one column standing before its door."""
    G, T_, B_, yf = "t_wall_gray", "t_trim", "g_gold", -d / 2
    R, zc = 3.9, 7.9
    arch = [(R * math.cos(math.pi * k / 24), zc + R * math.sin(math.pi * k / 24)) for k in range(25)]
    m.prism("t_glass", [(R, F + DH + 0.5)] + arch + [(-R, F + DH + 0.5)], 'y', yf - 0.14, yf + 0.02)
    for f in (0.36, 0.7):                                                  # bronze rings and spokes in the glass
        p = [(x * f, zc + (z - zc) * f) for x, z in arch]
        for a, b in zip(p, p[1:]):
            m.beam(B_, (a[0], yf - 0.17, a[1]), (b[0], yf - 0.17, b[1]), 0.1)
    for k in range(1, 8):
        a = math.pi * k / 8
        m.beam(B_, (0.36 * R * math.cos(a), yf - 0.17, zc + 0.36 * R * math.sin(a)), (R * math.cos(a), yf - 0.17, zc + R * math.sin(a)), 0.1)
    m.box(B_, (0, yf - 0.17, zc), (2 * R, 0.12, 0.16))
    for x in (-3.9, -2.6, -1.3, 0.0, 1.3, 2.6, 3.9):
        m.box(B_, (x, yf - 0.17, (F + DH + 0.5 + zc) / 2), (0.1, 0.11, zc - F - DH - 0.5))
    n = 15
    for k in range(n):                                                     # the arch's stones, the middle one standing proud
        a = math.pi * (k + 0.5) / n
        key = k == n // 2
        m.box(T_, ((R + 0.45) * math.cos(a), yf - 0.24 - (0.1 if key else 0.02 * (k % 2)), zc + (R + 0.45) * math.sin(a)),
              (math.pi * (R + 0.45) / n + 0.03, 0.5, 1.0 if key else 0.92), rot=(0, -a + math.pi / 2, 0))
    for s in (-1, 1):                                                      # jambs, and stone round the doors
        m.box(T_, (s * (R + 0.46), yf - 0.23, (F + zc) / 2), (0.92, 0.46, zc - F))
        m.box(T_, (s * 2.98, yf - 0.1, F + DH / 2 + 0.1), (1.9, 0.2, DH + 0.2))
        for z in (F + 1.2, F + 3.4):
            m.box(G, (s * 2.98, yf - 0.2, z), (1.3, 0.06, 1.7))
        m.box("t_iron", (s * 2.98, yf - 0.4, F + 3.1), (0.1, 0.4, 0.1))      # a lantern each side
        m.cyl("lamp_bulb", (s * 2.98, yf - 0.62, F + 2.7), 0.16, 0.6, sides=12, r1=0.2)
        m.cyl(B_, (s * 2.98, yf - 0.62, F + 3.3), 0.24, 0.2, sides=12, r1=0.04)
    m.box(B_, (0, yf - 0.2, F + DH + 0.34), (2 * R, 0.3, 0.32))
    # pilasters and windows
    def pil(ax, at, sg, u):
        b = lambda mat, v, z, su, sv, sz: m.box(mat, (u, at + sg * v, z) if ax == 'x' else (at + sg * v, u, z), (su, sv, sz) if ax == 'x' else (sv, su, sz))
        b(T_, 0.2, F + 0.5, 1.5, 0.6, 1.0)
        b(G, 0.16, F + 5.9, 1.15, 0.46, 9.8)
        for e in (0.0,):
            b(T_, 0.2, F + 10.3, 1.4, 0.6, 0.24)
            b(T_, 0.22, F + 10.62, 1.55, 0.68, 0.36)
    for s in (-1, 1):
        for x in (5.95, 9.95, 14.1):
            pil('x', yf, -1, s * x)
            pil('x', d / 2, 1, s * x)
        for x in (7.95, 12.0):
            for yy, sy in ((yf, -1), (d / 2, 1)):
                tall_window(m, 'x', yy, sy, s * x, 3.5, 1.7, 3.6, hood="gable", bars=(2, 4), trim=T_)
                tall_window(m, 'x', yy, sy, s * x, 8.9, 1.7, 2.6, hood="flat", bars=(2, 3), trim=T_)
        for y in (-12.1, -6.05, 0.0, 6.05, 12.1):
            pil('y', s * w / 2, s, y)
        for y in (-9.05, -3.0, 3.0, 9.05):
            tall_window(m, 'y', s * w / 2, s, y, 3.5, 2.0, 3.6, hood="gable", bars=(3, 4), trim=T_)
            tall_window(m, 'y', s * w / 2, s, y, 8.9, 2.0, 2.6, hood="flat", bars=(3, 3), trim=T_)
    for x in (-2.6, 2.6):
        tall_window(m, 'x', d / 2, 1, x, 3.5, 1.7, 3.6, hood="gable", bars=(2, 4), trim=T_)
        tall_window(m, 'x', d / 2, 1, x, 8.9, 1.7, 2.6, hood="flat", bars=(2, 3), trim=T_)
    # the frieze with the carved name, the cornice and the attic
    for z, o, t in ((12.95, 1.2, 0.3), (14.35, 1.2, 0.3), (15.1, 2.0, 0.4), (15.45, 2.5, 0.3)):
        m.box(T_, (0, 0, z), (w + o, d + o, t))
    m.box(G, (0, 0, 13.65), (w + 0.7, d + 0.7, 1.2))
    m.box(G, (0, 0, 14.7), (w + 0.6, d + 0.6, 0.5))
    for k in range(50):
        for sy in (-1, 1):
            m.box(T_, (-15.2 + 30.4 * k / 49, sy * (d / 2 + 0.62), 14.72), (0.3, 0.5, 0.36))
    for k in range(43):
        for sx in (-1, 1):
            m.box(T_, (sx * (w / 2 + 0.62), -13.1 + 26.2 * k / 42, 14.72), (0.5, 0.3, 0.36))
    text(m, "CITY BANK", 0, yf - 0.37, 13.65, 0.95, "t_iron", depth=0.06)
    m.box(G, (0, 0, h + 0.55), (w - 1.4, d - 1.4, 1.9))
    m.box(T_, (0, 0, h + 1.6), (w - 0.9, d - 0.9, 0.3))
    m.box(G, (0, 0, h + 2.3), (w - 8.0, d - 8.0, 1.4))
    m.box(T_, (0, 0, h + 3.1), (w - 7.5, d - 7.5, 0.26))
    q = [(-7.0, -5.5, h + 3.2), (7.0, -5.5, h + 3.2), (7.0, 5.5, h + 3.2), (-7.0, 5.5, h + 3.2)]
    t = [(-3.0, 0.0, h + 5.4), (3.0, 0.0, h + 5.4)]                         # a glazed skylight over the hall
    for poly in ((q[0], q[1], t[1], t[0]), (q[1], q[2], t[1]), (q[2], q[3], t[0], t[1]), (q[3], q[0], t[0])):
        m.poly("t_glass", list(poly))
    for a, b in ((q[0], t[0]), (q[1], t[1]), (q[2], t[1]), (q[3], t[0]), t, (q[0], q[1]), (q[1], q[2]), (q[2], q[3]), (q[3], q[0])):
        m.beam("t_white", a, b, 0.14)
    for k in range(1, 7):
        x = -7.0 + 2.0 * k
        for y in (-5.5, 5.5):
            m.beam("t_white", (x, y, h + 3.2), (max(-3.0, min(3.0, x)), 0, h + 5.4), 0.08)
    # lamp standards on blocks at the ends of the porch
    for s in (-1, 1):
        x, y = s * 12.9, yf - 2.4
        m.box(T_, (x, y, F + 0.55), (1.5, 1.5, 1.1))
        m.box(T_, (x, y, F + 1.18), (1.75, 1.75, 0.16))
        m.cyl("t_iron", (x, y, F + 1.26), 0.42, 0.35, sides=16, r1=0.16)
        m.cyl("t_iron", (x, y, F + 1.6), 0.1, 2.3, sides=12, r1=0.07)
        for q_ in range(4):
            a = math.pi * q_ / 2
            m.beam("t_iron", (x, y, F + 3.3), (x + 0.6 * math.cos(a), y + 0.6 * math.sin(a), F + 3.5), 0.06)
            ball(m, "lamp_bulb", x + 0.6 * math.cos(a), y + 0.6 * math.sin(a), F + 3.7, 0.2, sides=12)
        ball(m, "lamp_bulb", x, y, F + 4.15, 0.26, sides=12)


def tavern_outside(m, W, D, H):
    """The Old Town Tavern from the street (B1608): a walnut pub front with small panes and amber lights over them, its
    name in gold along the fascia, a hanging horseshoe sign, lanterns and barrels. It was a brick wall with office
    windows and a green board for an awning."""
    yf, K, O = -D / 2, "t_wood_old", "t_wood"
    m.box(K, (0, yf - 0.16, 4.3), (W + 0.1, 0.32, 0.86))                     # the fascia
    m.box("g_gold", (0, yf - 0.33, 4.64), (W - 0.6, 0.02, 0.04))
    m.box("g_gold", (0, yf - 0.33, 3.96), (W - 0.6, 0.02, 0.04))
    m.box(O, (0, yf - 0.3, 4.8), (W + 0.4, 0.66, 0.16))
    m.box(O, (0, yf - 0.22, 3.84), (W + 0.2, 0.46, 0.1))
    text(m, "THE OLD HORSESHOE", 0, yf - 0.34, 4.3, 0.5, "g_gold", depth=0.04)
    for s in (-1, 1):                                                      # the sides and the back at street level (B1611: blank brick)
        m.box("t_stone", (s * (W / 2 + 0.04), 0, 0.4), (0.24, D + 0.2, 0.8))
        for y in (-3.6, 0.0, 3.6):
            tall_window(m, 'y', s * W / 2, s, y, 1.6, 1.6, 2.1, bars=(3, 3))
        downpipe(m, s * (W / 2 - 0.3), D / 2 + 0.1, H - 0.8)
    m.box("t_stone", (0, D / 2 + 0.04, 0.4), (W + 0.3, 0.26, 0.8))
    for x in (-7.4, -4.4, 1.6, 4.4, 7.4):
        tall_window(m, 'x', D / 2, 1, x, 1.6, 1.5, 2.1, bars=(3, 3))
    service_door(m, -1.4, D / 2 + 0.12, z=0.05)
    for x in (-10.0, -4.35, -1.65, 3.85, 6.15, 10.0):                        # posts with bases and carved heads
        m.box(K, (x, yf - 0.12, 2.1), (0.42, 0.26, 3.5))
        m.box(O, (x, yf - 0.15, 0.6), (0.54, 0.34, 0.6))
        m.box(O, (x, yf - 0.2, 3.62), (0.54, 0.42, 0.3))
        m.box("g_gold", (x, yf - 0.255, 2.3), (0.06, 0.02, 2.0))
    for xa, xb, n in ((-9.79, -4.56, 6), (-1.44, 3.64, 6), (6.36, 9.79, 4)):
        L, x = xb - xa, (xa + xb) / 2
        m.box(K, (x, yf - 0.08, 0.8), (L, 0.18, 1.0))                        # panels under the windows
        for k in range(n // 2):
            m.box(O, (xa + L * (k + 0.5) / (n // 2), yf - 0.18, 0.82), (L / (n // 2) - 0.3, 0.05, 0.62))
        m.box(O, (x, yf - 0.16, 1.34), (L, 0.36, 0.1))
        m.box("t_glass", (x, yf - 0.06, 2.2), (L, 0.12, 1.62))               # small panes, and amber lights along the top
        m.box("t_litglass_amber", (x, yf - 0.06, 3.38), (L, 0.12, 0.66))
        m.box(O, (x, yf - 0.1, 3.03), (L, 0.2, 0.09))
        for k in range(n + 1):
            m.box(O, (xa + L * k / n, yf - 0.1, 2.55), (0.09, 0.18, 2.4))
        for k in range(n):
            m.box(O, (xa + L * (k + 0.5) / n, yf - 0.1, 2.2), (0.04, 0.14, 1.6))
        for z in (1.8, 2.22, 2.63):
            m.box(O, (x, yf - 0.1, z), (L, 0.14, 0.04))
    for x, ww, hh in ((-3.0, 1.8, 2.8), (5.0, 1.4, 2.6)):                    # an amber light over each door
        m.box(O, (x, yf - 0.1, 0.3 + hh + 0.16), (ww + 0.5, 0.24, 0.14))
        m.box("t_litglass_amber", (x, yf - 0.06, (0.5 + hh + 3.8) / 2 + 0.03), (ww + 0.4, 0.12, 3.3 - hh))
        for e in (-1, 1):
            m.box(O, (x + e * (ww / 4), yf - 0.1, (0.5 + hh + 3.8) / 2 + 0.03), (0.05, 0.14, 3.3 - hh))
    # the hanging sign: a board with a gold horseshoe on an iron arm
    sx, sy, sz = -4.35, yf - 1.35, 6.1
    m.beam("t_iron", (sx, yf, sz + 0.75), (sx, yf - 2.1, sz + 0.75), 0.07)
    m.beam("t_iron", (sx, yf, sz + 1.5), (sx, yf - 1.9, sz + 0.78), 0.045)
    for e in (-0.45, 0.45):
        m.beam("t_iron", (sx, sy + e, sz + 0.75), (sx, sy + e, sz + 0.55), 0.03)
    m.box(K, (sx, sy, sz), (0.09, 1.2, 1.2))
    m.box(O, (sx, sy, sz + 0.6), (0.14, 1.32, 0.08))
    m.box(O, (sx, sy, sz - 0.6), (0.14, 1.32, 0.08))
    for e in (-1, 1):
        q = [(math.sin(a) * 0.36, -math.cos(a) * 0.4) for a in [0.5 + (2 * math.pi - 1.0) * k / 14 for k in range(15)]]
        for a, b in zip(q, q[1:]):
            m.beam("g_gold", (sx + e * 0.06, sy + a[0], sz + a[1]), (sx + e * 0.06, sy + b[0], sz + b[1]), 0.1, 0.04)
    for x in (-4.35, -1.65, 3.85, 6.15):                                     # lanterns on the posts
        m.beam("t_iron", (x, yf - 0.2, 3.3), (x, yf - 0.55, 3.3), 0.04)
        m.cyl("t_iron", (x, yf - 0.55, 3.12), 0.17, 0.16, sides=8, r1=0.03)
        m.cyl("lamp_bulb", (x, yf - 0.55, 2.78), 0.09, 0.34, sides=8, r1=0.13)
        m.cyl("t_iron", (x, yf - 0.55, 2.74), 0.12, 0.04, sides=8)
    for x, y in ((-5.6, yf - 0.75), (-6.4, yf - 0.8), (2.6, yf - 0.75)):       # barrels, clear of both doors
        m.lathe(O, [(Vector((x, y, z)), r) for z, r in ((0.0, 0.27), (0.25, 0.33), (0.5, 0.35), (0.75, 0.33), (1.0, 0.27))], sides=18)
        for z, r in ((0.12, 0.31), (0.3, 0.345), (0.68, 0.345), (0.86, 0.31)):
            m.cyl("t_iron", (x, y, z), r, 0.05, sides=18)
        m.cyl(K, (x, y, 0.985), 0.26, 0.03, sides=18)
    # stone corners and a bracketed cornice on the floors over it
    for s in (-1, 1):
        for yy, e in ((yf, -1), (D / 2, 1)):
            for k in range(int((H - 5.6) / 0.62)):
                a, b = (1.0, 0.65) if k % 2 else (0.65, 1.0)
                m.box("t_trim", (s * (W / 2 + 0.06 - a / 2), yy, 5.4 + k * 0.62), (a, 0.2, 0.56))
                m.box("t_trim", (s * W / 2, yy + e * (0.06 - b / 2), 5.4 + k * 0.62), (0.2, b, 0.56))
        for k in range(int(D / 0.9)):
            m.box("t_trim", (s * (W / 2 + 0.18), -D / 2 + 0.45 + k * 0.9, H - 0.62), (0.34, 0.24, 0.46))
    for k in range(int(W / 0.9)):
        for yy, e in ((yf, -1), (D / 2, 1)):
            m.box("t_trim", (-W / 2 + 0.55 + k * 0.9, yy + e * 0.18, H - 0.62), (0.24, 0.34, 0.46))


def observatory_outside(m, w, d, h, F):
    """The Observatory from the street (B1609): white walls with tall bronze-barred windows, a night-blue frieze of gold
    stars, a stepped portal with a rayed star over the door, and a dome whose shutter stands open for a real telescope.
    It was one more little temple, with black blocks for the shutter and the telescope."""
    yf, W_, T_, G = -d / 2, "t_white", "t_trim", "g_gold"
    for x in (-2.6, 0.0, 2.6):                                             # the middle of the back (B1611: it was a blank panel)
        tall_window(m, 'x', d / 2, 1, x, 2.0, 1.5, 4.7, hood="flat", bars=(3, 7))

    def star(x, y, z, r, sg=-1):
        """A six-pointed gold star standing 3 cm proud of a wall that faces y."""
        for e, o in ((1, 0.0), (-1, 0.012)):
            pts = [(x - r * 0.87, z - e * r * 0.5), (x + r * 0.87, z - e * r * 0.5), (x, z + e * r)][::e]
            m.prism(G, pts, 'y', *sorted((y, y + sg * (0.04 + o))))

    for s in (-1, 1):                                                      # foot, frieze and stepped cornice
        m.box(T_, (s * (w / 2 + 0.05), 0, F + 0.35), (0.3, d + 0.3, 0.7))
        m.box("t_blue", (s * (w / 2 + 0.04), 0, 7.95), (0.12, d + 0.08, 0.9))
        m.box(T_, (s * (w / 2 + 0.06), 0, 7.42), (0.3, d + 0.28, 0.16))
        for x in (4.4, 6.9, 9.4, 11.9, 14.5):                               # flat ribs between the windows
            m.box(T_, (s * x, yf - 0.08, 4.5), (0.62, 0.16, 5.8))
            m.box(T_, (s * x, d / 2 + 0.08, 4.5), (0.62, 0.16, 5.8))
        for x in (5.65, 8.15, 10.65, 13.2):
            for yy, sy in ((yf, -1), (d / 2, 1)):
                tall_window(m, 'x', yy, sy, s * x, 2.0, 1.2, 4.7, hood="flat", bars=(2, 7))
            for q in (-0.7, 0.0, 0.7):
                star(s * x + q, yf - 0.1, 7.95 + (0.16 if q else -0.1), 0.17 if q else 0.24)
        for y in (-8.8, -4.4, 0.0, 4.4, 8.8):
            tall_window(m, 'y', s * w / 2, s, y, 2.0, 1.4, 4.7, hood="flat", bars=(2, 7))
        for y in (-10.7, -6.6, -2.2, 2.2, 6.6, 10.7):
            m.box(T_, (s * (w / 2 + 0.08), y, 4.5), (0.16, 0.62, 5.8))
    for yy, sy in ((yf, -1), (d / 2, 1)):
        m.box("t_blue", (0, yy + sy * 0.04, 7.95), (w + 0.12, 0.12, 0.9))
        m.box(T_, (0, yy + sy * 0.06, 7.42), (w + 0.38, 0.3, 0.15))
    m.box(T_, (0, d / 2 + 0.05, F + 0.35), (w + 0.36, 0.3, 0.72))
    for s in (-1, 1):
        m.box(T_, (s * 8.3, yf - 0.05, F + 0.35), (13.8, 0.3, 0.72))
    for z, o, t in ((8.65, 0.7, 0.5), (9.15, 1.3, 0.5), (9.62, 0.7, 0.44)):
        m.box(T_, (0, 0, z), (w + o, d + o, t))
    m.box("c_roof", (0, 0, 9.86), (w, d, 0.1))
    # the portal, stepping back to the door in three frames
    for a, b, y, top in ((3.0, 4.4, yf - 1.3, 10.4), (2.2, 3.1, yf - 0.95, 6.3), (1.5, 2.3, yf - 0.6, 5.5)):
        D_ = yf - y
        for s in (-1, 1):
            m.box(W_ if a == 3.0 else T_, (s * (a + b) / 2, yf - D_ / 2 + 0.03, (F + top) / 2), (b - a, D_ + 0.06, top - F))
        if a < 3.0:
            m.box(T_, (0, yf - D_ / 2 + 0.03, top - 0.3), (2 * a + 0.1, D_ + 0.05, 0.6))
    m.box(W_, (0, yf - 0.62, 8.35), (6.1, 1.3, 4.1))
    m.box(T_, (0, yf - 0.66, 10.55), (9.4, 1.7, 0.34))
    m.box(T_, (0, yf - 0.6, 10.95), (7.6, 1.4, 0.5))
    m.box(T_, (0, yf - 0.6, 11.35), (5.6, 1.2, 0.34))
    m.box("t_glass", (0, yf - 0.08, 4.62), (3.0, 0.14, 0.7))
    for k in range(5):
        m.box(G, (-1.2 + 0.6 * k, yf - 0.17, 4.62), (0.05, 0.05, 0.7))
    m.box("t_blue", (0, yf - 1.3, 7.0), (5.9, 0.08, 0.95))
    text(m, "OBSERVATORY", 0, yf - 1.35, 7.0, 0.55, "g_gold", depth=0.04)
    for k in range(13):                                                    # a star with long rays over the name
        a = math.pi * k / 12
        r = 2.5 if k % 2 == 0 else 1.7
        m.beam(G, (0.45 * math.cos(a), yf - 1.31, 7.85 + 0.45 * math.sin(a)), (r * math.cos(a), yf - 1.31, 7.85 + r * math.sin(a) * 0.86), 0.07)
    star(0, yf - 1.28, 8.0, 0.55)
    for s in (-1, 1):
        m.box("t_iron", (s * 3.7, yf - 1.4, 3.9), (0.1, 0.3, 0.1))           # lamps on the portal
        m.cyl("lamp_bulb", (s * 3.7, yf - 1.55, 3.3), 0.15, 1.0, sides=14)
        for z in (3.24, 4.3):
            m.cyl(G, (s * 3.7, yf - 1.55, z), 0.2, 0.07, sides=14)
    # the main dome: a drum with a railed walk, ribs, an open shutter and the telescope
    cy, R, z0 = 2.0, 7.2, 13.0
    m.cyl(W_, (0, cy, 9.6), 7.5, z0 - 9.6, sides=48)
    m.cyl(T_, (0, cy, 9.8), 7.75, 0.4, sides=48)
    m.cyl(T_, (0, cy, z0 - 0.5), 8.3, 0.3, sides=48)
    m.cyl(T_, (0, cy, z0 - 0.2), 7.4, 0.3, sides=48)
    for k in range(24):
        a = 2 * math.pi * k / 24
        c, q = math.cos(a), math.sin(a)
        m.box("t_glass", (7.48 * c, cy + 7.48 * q, 11.3), (0.1, 1.0, 1.4), rot=(0, 0, a))
        for e in (-0.56, 0.56):
            m.box(T_, (7.5 * c - e * q, cy + 7.5 * q + e * c, 11.3), (0.16, 0.13, 1.7), rot=(0, 0, a))
        for z in (10.52, 12.08):
            m.box(T_, (7.5 * c, cy + 7.5 * q, z), (0.18, 1.24, 0.14), rot=(0, 0, a))
        m.cyl("t_steel", (8.15 * c, cy + 8.15 * q, z0 - 0.2), 0.035, 1.0, sides=6)
        b = 2 * math.pi * (k + 1) / 24
        for z in (z0 + 0.3, z0 + 0.78):
            m.beam("t_steel", (8.15 * c, cy + 8.15 * q, z), (8.15 * math.cos(b), cy + 8.15 * math.sin(b), z), 0.045)
    _DOME(m, W_, (0, cy, z0), R, R, segs=48, rings=14)

    def strip(mat, xa, xb, r, a0, a1, n=28):
        """A band over the dome, front to back, between x = xa and xb at radius r."""
        P = lambda x, a: (x, cy - math.sqrt(r * r - x * x) * math.cos(a), z0 + math.sqrt(r * r - x * x) * math.sin(a))
        for k in range(n):
            u, v = a0 + (a1 - a0) * k / n, a0 + (a1 - a0) * (k + 1) / n
            m.poly(mat, [P(xa, u), P(xb, u), P(xb, v), P(xa, v)])
        return P
    for k in range(24):                                                    # seams, except where the shutter runs
        a = 2 * math.pi * (k + 0.5) / 24
        if abs(math.cos(a)) < 0.45 and math.sin(a) < 0:
            continue
        p = [((R + 0.02) * math.cos(a) * math.cos(t), cy + (R + 0.02) * math.sin(a) * math.cos(t), z0 + (R + 0.02) * math.sin(t)) for t in (math.pi / 2 * q / 9 for q in range(9))]
        for u, v in zip(p, p[1:]):
            m.beam(T_, u, v, 0.07)
    lo, hi = math.radians(14), math.radians(112)
    strip("g_black", -1.05, 1.05, R + 0.1, lo, hi)
    for xa, xb in ((-3.0, -1.1), (1.1, 3.0)):                                # the two leaves of the shutter, slid apart
        P = strip(W_, xa, xb, R + 0.32, lo - 0.06, hi)
        for x in (xa, xb):
            for k in range(14):
                u, v = lo - 0.06 + (hi - lo + 0.06) * k / 14, lo - 0.06 + (hi - lo + 0.06) * (k + 1) / 14
                m.beam(T_, P(x, u), P(x, v), 0.24)
        m.beam(T_, P(xa, lo - 0.06), P(xb, lo - 0.06), 0.24)
        m.beam(T_, P(xa, hi), P(xb, hi), 0.24)
    t0, dr = Vector((0, cy, z0 + 0.6)), Vector((0, -math.cos(math.radians(48)), math.sin(math.radians(48))))
    at = lambda q: t0 + dr * q
    rod(m, "t_steel", at(5.0), at(9.2), 0.62, sides=24)                      # the telescope
    rod(m, W_, at(7.2), at(8.9), 0.66, sides=24)
    for q in (7.15, 8.9):
        rod(m, G, at(q), at(q + 0.12), 0.7, sides=24)
    rod(m, "t_glass", at(9.2), at(9.22), 0.52, sides=24)
    rod(m, "t_iron", at(6.6) + Vector((0.78, 0, 0)), at(8.6) + Vector((0.78, 0, 0)), 0.12, sides=12)
    for q in (7.0, 8.2):
        m.beam("t_iron", at(q) + Vector((0.55, 0, 0)), at(q) + Vector((0.8, 0, 0)), 0.08)
    for s in (-1, 1):                                                      # two small copper domes
        c = (s * 11.6, 4.0)
        m.cyl(W_, (c[0], c[1], 9.7), 2.4, 1.7, sides=28)
        m.cyl(T_, (c[0], c[1], 11.3), 2.65, 0.25, sides=28)
        _DOME(m, "t_roof_green", (c[0], c[1], 11.5), 2.45, 2.3, segs=28, rings=8)
        m.cyl(G, (c[0], c[1], 13.75), 0.08, 1.0, sides=8, r1=0.02)
        ball(m, G, c[0], c[1], 13.95, 0.18, sides=12)
        for k in range(8):
            a = 2 * math.pi * (k + 0.5) / 8
            m.box("t_glass", (c[0] + 2.38 * math.cos(a), c[1] + 2.38 * math.sin(a), 10.55), (0.1, 0.6, 0.8), rot=(0, 0, a))


def roller_door(m, x, y, w, h, z=0.0):
    """A steel roller door on a back wall that faces +y at y: ribbed slats in a frame, a sill plate, rubber buffers and a
    lamp over it (B1610: the backs of the big stores were blank walls)."""
    m.box("t_steel", (x, y + 0.04, z + h / 2), (w, 0.08, h))
    n = int(h / 0.24)
    for k in range(n):
        m.box("t_trim", (x, y + 0.1, z + 0.14 + k * h / n), (w - 0.06, 0.05, 0.13))
    for s in (-1, 1):
        m.box("t_iron", (x + s * (w / 2 + 0.09), y + 0.1, z + h / 2 + 0.1), (0.18, 0.2, h + 0.2))
        m.box("g_black", (x + s * (w / 2 - 0.3), y + 0.2, z + 0.45), (0.3, 0.16, 0.5))
    m.box("t_iron", (x, y + 0.16, z + h + 0.2), (w + 0.5, 0.34, 0.4))
    m.box("t_iron", (x, y + 0.2, z + h + 0.72), (0.5, 0.36, 0.1))
    m.box("lamp_bulb", (x, y + 0.24, z + h + 0.65), (0.36, 0.2, 0.05))


def service_door(m, x, y, z=0.0, mat="t_green"):
    """A painted steel service door on a back wall that faces +y at y, with a frame, a handle, a small canopy and a lamp."""
    m.box(mat, (x, y + 0.05, z + 1.1), (1.1, 0.1, 2.2))
    for s in (-1, 1):
        m.box("t_trim", (x + s * 0.64, y + 0.08, z + 1.12), (0.18, 0.18, 2.24))
    m.box("t_trim", (x, y + 0.08, z + 2.31), (1.46, 0.18, 0.18))
    for zz, hh in ((0.62, 0.8), (1.62, 0.8)):
        m.box("t_steel", (x, y + 0.105, z + zz), (0.8, 0.02, hh))
        m.box(mat, (x, y + 0.115, z + zz), (0.72, 0.02, hh - 0.08))
    m.cyl("t_steel", (x + 0.42, y + 0.16, z + 0.95), 0.03, 0.24, sides=8)
    m.box("t_iron", (x, y + 0.4, z + 2.62), (1.9, 0.8, 0.08))
    for s in (-1, 1):
        m.beam("t_iron", (x + s * 0.85, y + 0.02, z + 2.25), (x + s * 0.85, y + 0.72, z + 2.6), 0.05)
    m.box("lamp_bulb", (x, y + 0.3, z + 2.555), (0.3, 0.2, 0.05))


def downpipe(m, x, y, h, ax='y', sg=1, mat="t_iron"):
    """A rain pipe with a hopper and wall brackets, on a wall whose normal is ax (sg says which way it faces)."""
    c = lambda v, z: (x, y + sg * v, z) if ax == 'y' else (x + sg * v, y, z)
    m.cyl(mat, c(0.16, 0.0), 0.08, h - 0.3, sides=12)
    m.cyl(mat, c(0.16, h - 0.4), 0.1, 0.4, sides=12, r1=0.22)
    for k in range(int(h / 2.4)):
        m.box(mat, c(0.1, 1.2 + k * 2.4), (0.26, 0.2, 0.07) if ax == 'y' else (0.2, 0.26, 0.07))


def theater_sides(m):
    """The Grand Theater's sides, back and stage tower (B1610): they were bare walls with a gap at the front corner."""
    P, T = "t_plaster_ochre", "t_trim"
    y0, y1, w = -13.8, 26.0, 17.0
    m.box(P, (0, -2.9, 12.52), (33.9, 1.84, 10.96))                         # the recess between the foyer and the house
    m.box(P, (0, 20.0, 21.3), (26.0, 11.6, 6.4))                           # the stage tower over the house
    for z, o, t in ((24.35, 0.7, 0.3), (24.62, 1.1, 0.24), (19.0, 0.4, 0.3)):
        m.box(T, (0, 20.0, z), (26.0 + o, 11.6 + o, t))
    for k in range(5):                                                     # louvers in the stage tower, all round
        for x, y, ax in ((-9.6 + 4.8 * k, 25.8, 0), (-9.6 + 4.8 * k, 14.2, 0)) + (((-13.0, 16.4 + 3.6 * k, 1), (13.0, 16.4 + 3.6 * k, 1)) if k < 3 else ()):
            sg = (1 if y > 20 else -1) if not ax else (1 if x > 0 else -1)
            for q in range(7):
                c, sz = ((x, y + sg * 0.06, 20.5 + q * 0.42), (2.4, 0.14, 0.2)) if not ax else ((x + sg * 0.06, y, 20.5 + q * 0.42), (0.14, 2.0, 0.2))
                m.box(T, c, sz)
    n = 7
    st = (y1 - y0 - 1.2) / n
    for s in (-1, 1):
        x = s * w
        m.box("t_ashlar", (x + s * 0.1, (y0 + y1) / 2 - 0.35, 0.6), (0.34, y1 - y0 + 0.9, 1.2))
        m.box(T, (x + s * 0.12, (y0 + y1) / 2 - 0.35, 1.26), (0.44, y1 - y0 + 1.0, 0.14))
        m.box(T, (x + s * 0.12, (y0 + y1) / 2 - 0.35, 6.75), (0.4, y1 - y0 + 0.96, 0.6))
        m.box(T, (x + s * 0.12, (y0 + y1) / 2 - 0.35, 16.95), (0.32, y1 - y0 + 0.9, 0.5))
        for k in range(n + 1):                                             # pilasters with bases and caps
            y = y0 + 0.6 + k * st
            m.box(P, (x + s * 0.14, y - (0.6 if k == 0 else 0), 9.2), (0.32, 1.1 if k else 2.0, 17.2))
            for z, t in ((1.6, 0.5), (7.3, 0.4), (16.4, 0.5)):
                m.box(T, (x + s * 0.18, y - (0.6 if k == 0 else 0), z), (0.46, 1.3 if k else 2.2, t))
        for k in range(n):                                                 # tall arched panels over, square panels below
            y = y0 + 0.6 + (k + 0.5) * st
            if k in (1, 3, 5):
                tall_window(m, 'y', x, s, y, 8.4, 2.4, 5.2, hood="arch", bars=(3, 6))
            else:
                m.box("t_ashlar", (x + s * 0.03, y, 11.4), (0.08, 3.0, 6.4))
                for e in (-1, 1):
                    m.box(T, (x + s * 0.07, y + e * 1.55, 11.4), (0.16, 0.16, 6.56))
                    m.box(T, (x + s * 0.075, y, 11.4 + e * 3.25), (0.17, 3.26, 0.16))
            m.box("t_ashlar", (x + s * 0.03, y, 3.9), (0.08, 3.0, 3.6))
            for e in (-1, 1):
                m.box(T, (x + s * 0.07, y + e * 1.55, 3.9), (0.16, 0.14, 3.74))
                m.box(T, (x + s * 0.075, y, 3.9 + e * 1.85), (0.17, 3.24, 0.14))
        downpipe(m, x + s * 0.3, y1 - 0.6, 16.6, ax='x', sg=s)
    # the back: the scenery dock, the stage door with its name, windows of the dressing rooms, an iron stair
    m.box("t_ashlar", (0, y1 + 0.06, 0.6), (34.3, 0.3, 1.2))
    m.box(T, (0, y1 + 0.08, 6.75), (34.3, 0.34, 0.5))
    m.box(T, (0, y1 + 0.08, 16.95), (34.3, 0.34, 0.5))
    for x in (-16.4, -9.8, 9.8, 16.4):
        m.box(P, (x, y1 + 0.12, 9.2), (1.2, 0.3, 17.2))
        m.box(T, (x, y1 + 0.16, 16.4), (1.4, 0.42, 0.5))
    roller_door(m, -4.0, y1 + 0.2, 5.0, 5.0)
    service_door(m, 4.6, y1 + 0.2, mat="t_red")
    m.box("g_black", (4.6, y1 + 0.2, 3.15), (2.6, 0.1, 0.5))
    text(m, "STAGE DOOR", 4.6, y1 + 0.27, 3.15, 0.28, "g_gold", depth=0.03, yaw=math.pi)
    for x in (-13.1, 13.1):
        for z in (2.2, 8.6, 12.6):
            tall_window(m, 'x', y1, 1, x, z, 1.7, 2.6, bars=(2, 3))
    for x in (-6.0, -2.0, 2.0, 6.0):
        for z in (8.6, 12.6):
            tall_window(m, 'x', y1, 1, x, z, 1.7, 2.6, bars=(2, 3))


def watertower_outside(m):
    """The Old Water Tower (B1615): a tank of upright staves held by iron hoops, crossed tie rods between the legs, stone
    footings, a feed pipe, a brick pump house with arched windows and its name, and a little garden square round it. It was
    a plain drum that looked like brick, on bare cobbles."""
    n = 40
    for k in range(n):                                                     # the staves, two tones of old wood
        a = 2 * math.pi * k / n
        m.box("t_wood" if (k * 7) % 5 < 2 else "t_wood_old", (6.0 * math.cos(a), 6.0 * math.sin(a), 25.75), (0.14, 2 * math.pi * 6.0 / n - 0.03, 7.5), rot=(0, 0, a))
    for z in (22.5, 23.2, 24.0, 24.95, 26.0, 27.2, 28.6):                    # hoops, closer together at the bottom where the water pushes
        p = [(6.13 * math.cos(2 * math.pi * k / n), 6.13 * math.sin(2 * math.pi * k / n), z) for k in range(n + 1)]
        for a, b in zip(p, p[1:]):
            m.beam("t_iron", a, b, 0.09)
    m.cyl("t_wood_old", (0, 0, 29.35), 6.55, 0.18, sides=40)                 # the eave, and a ball on the roof
    m.cyl("t_iron", (0, 0, 32.6), 0.32, 0.3, sides=12)
    m.cyl("g_gold", (0, 0, 32.85), 0.2, 0.9, sides=10, r1=0.03)
    for k in range(7):                                                     # beams under the tank
        m.box("t_wood_old", (-5.1 + 1.7 * k, 0, 21.8), (0.3, 2 * math.sqrt(5.9 ** 2 - (5.1 - 1.7 * k) ** 2), 0.4))
    for s in (-1, 1):
        m.box("t_iron", (0, s * 3.4, 21.45), (8.4, 0.35, 0.4))
    leg = lambda z: 5 - 1.6 * z / 22
    for z0, z1 in ((0.6, 6.0), (6.0, 12.0), (12.0, 18.0)):                   # tie rods; the lowest front pair is left out over the door
        for a, b in (((-1, -1), (1, -1)), ((1, -1), (1, 1)), ((1, 1), (-1, 1)), ((-1, 1), (-1, -1))):
            if z0 < 1:
                continue
            k0, k1 = leg(z0), leg(z1)
            m.beam("t_iron", (a[0] * k0, a[1] * k0, z0), (b[0] * k1, b[1] * k1, z1), 0.07)
            m.beam("t_iron", (b[0] * k0, b[1] * k0, z0), (a[0] * k1, a[1] * k1, z1), 0.07)
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_ashlar", (sx * 5, sy * 5, 0.35), (1.4, 1.4, 0.7))
            m.box("t_trim", (sx * 5, sy * 5, 0.74), (1.55, 1.55, 0.12))
    m.cyl("t_iron", (0, 0, 5.2), 0.28, 16.6, sides=16)                       # the feed pipe from the pump house roof to the tank
    for z in (6.0, 12.0, 18.0):
        m.cyl("t_iron", (0, 0, z - 0.1), 0.4, 0.2, sides=16)
    # the pump house
    for s in (-1, 1):
        m.box("t_ashlar", (s * 3.52, 0, 0.45), (0.2, 6.2, 0.7))
        tall_window(m, 'y', s * 3.5, s, 0.0, 1.15, 1.3, 1.3, trim="t_ashlar", hood="arch", bars=(3, 3))
        m.box("t_ashlar", (s * 2.17, -3.03, 0.45), (2.7, 0.2, 0.7))
        for yy in (-3.0, 3.0):
            for k in range(6):
                b = 0.55 if k % 2 else 0.35
                m.box("t_ashlar", (s * (3.55 - b / 2), yy, 1.02 + k * 0.45), (b, 0.18, 0.4))
                m.box("t_ashlar", (s * 3.5, yy - (1 if yy > 0 else -1) * (0.45 - b / 2 - 0.05), 1.02 + k * 0.45), (0.18, 0.9 - b, 0.4))
        tall_window(m, 'x', 3.0, 1, s * 1.7, 1.15, 1.2, 1.3, trim="t_ashlar", hood="arch", bars=(3, 3))
        m.box("t_iron", (s * 1.35, -3.1, 2.2), (0.1, 0.16, 0.3))
        m.cyl("lamp_bulb", (s * 1.35, -3.24, 2.05), 0.07, 0.24, sides=8)
        m.cyl("t_iron", (s * 1.35, -3.24, 2.29), 0.13, 0.12, sides=8, r1=0.03)
    m.box("t_ashlar", (0, 3.03, 0.45), (7.1, 0.2, 0.7))
    m.box("t_green", (0, -3.09, 3.1), (3.7, 0.1, 0.6))
    for z in (2.79, 3.41):
        m.box("g_gold", (0, -3.11, z), (3.8, 0.12, 0.05))
    text(m, "PUMP HOUSE", 0, -3.15, 3.1, 0.36, "g_gold", depth=0.03)
    # the square: lawns with a stone edge and a tree in each corner, benches between, a name stone by the way in
    for sx in (-1, 1):
        for sy in (-1, 1):
            cx, cy = sx * 10.9, sy * 10.9
            m.box("t_lawn", (cx, cy, 0.14), (7.0, 7.0, 0.12))
            for e in (-1, 1):
                m.box("t_ashlar", (cx + e * 3.6, cy, 0.18), (0.24, 7.44, 0.28))
                m.box("t_ashlar", (cx, cy + e * 3.6, 0.176), (6.96, 0.24, 0.28))
            shade_tree(cx + sx * 0.6, cy + sy * 0.6, s=0.62, yaw=40.0 * (sx + 2 * sy))
            for e in (-1, 1):
                ball(m, "g_leaf", cx - sx * 2.6, cy + e * 2.4, 0.62, 0.55, sides=14)
        slab_bench(m, sx * 9.0, 0.0, 0.1, 2.2, axis='y', fx=-sx, fy=0)
    m.box("t_ashlar", (-4.9, -13.4, 0.75), (3.4, 0.7, 1.3))
    m.box("t_trim", (-4.9, -13.4, 1.46), (3.7, 0.95, 0.14))
    text(m, "OLD WATER TOWER", -4.9, -13.77, 0.85, 0.27, "g_black", depth=0.03)


def lancet(m, ax, at, sg, u, z0, ww, hh, trim="t_trim", louver=False, bars=2):
    """A pointed church window on an outside wall: stone mullions and rings in the point, or wooden louvers."""
    P = lambda v: sorted((at + sg * v[0], at + sg * v[1]))
    H = ww * 0.95                                                          # the point's height over the springing
    arc = []
    for k in range(9):                                                     # two arcs meeting in a point
        t = k / 8.0
        arc.append((ww / 2 * math.cos(t * math.pi / 2) ** 0.75, H * math.sin(t * math.pi / 2)))
    pts = [(ww / 2, 0.0)] + arc[1:] + [(-a, z) for a, z in reversed(arc[:-1])]
    zs = z0 + hh
    poly = [(u - ww / 2, z0), (u + ww / 2, z0)] + [(u + a, zs + z) for a, z in pts]
    m.prism("t_wood_old" if louver else "t_glass", poly, 'y' if ax == 'x' else 'x', *P((-0.02, 0.08)))
    q = lambda a, z, v: (u + a, at + sg * v, z) if ax == 'x' else (at + sg * v, u + a, z)
    edge = [(-ww / 2 - 0.12, z0)] + [(a + (0.12 if a > 0 else -0.12 if a < 0 else 0), zs + z + (0.14 if abs(a) < 0.01 else 0)) for a, z in reversed(pts)] + [(ww / 2 + 0.12, z0)]
    for a, b in zip(edge, edge[1:]):
        m.beam(trim, q(*a, 0.1), q(*b, 0.1), 0.26)
    b = lambda mat, du, v, z, su, sv, sz: m.box(mat, (u + du, at + sg * v, z) if ax == 'x' else (at + sg * v, u + du, z), (su, sv, sz) if ax == 'x' else (sv, su, sz))
    b(trim, 0, 0.18, z0 - 0.1, ww + 0.6, 0.44, 0.22)
    if louver:
        for k in range(int(hh / 0.34)):
            b("t_wood", 0, 0.1, z0 + 0.2 + k * 0.34, ww - 0.1, 0.1, 0.1)
    for k in range(1, bars):
        b(trim, -ww / 2 + ww * k / bars, 0.1, z0 + hh / 2, 0.12, 0.12, hh)
    if ww > 1.2:                                                           # a small ring in the point
        rr = ww * 0.24
        p = [(rr * math.cos(2 * math.pi * k / 12), zs + H * 0.36 + rr * math.sin(2 * math.pi * k / 12)) for k in range(13)]
        for a, c in zip(p, p[1:]):
            m.beam(trim, q(*a, 0.1), q(*c, 0.1), 0.1)


def cathedral_outside(m):
    """St. Mary's from the street (B1604): honey sandstone in place of dark rubble, a deep pointed doorway with carved
    orders under a gable, a tracery rose, pointed windows with mullions, buttresses with sloped caps, belfry louvers,
    pinnacles and ribbed spires."""
    S, T = "t_ashlar", "t_trim"
    def pinnacle(x, y, z, r=0.55, h=2.6):
        m.box(S, (x, y, z + 0.6), (r * 2, r * 2, 1.2))
        m.box(T, (x, y, z + 1.25), (r * 2.4, r * 2.4, 0.14))
        m.cyl(S, (x, y, z + 1.3), r * 1.25, h, sides=4, r1=0.04, rot=Matrix.Rotation(math.pi / 4, 4, 'Z'))
        m.cyl(T, (x, y, z + 1.2 + h), 0.14, 0.2, sides=8)
    for s in (-1, 1):
        x = s * 8
        for z in (0.5, 9.0, 18.5, 29.4):                                   # string courses round each tower
            m.box(T, (x, -17, z), (8.36, 8.36, 0.32 if z > 1 else 1.0))
        for ex in (-1, 1):                                                 # stepped corner buttresses
            for ey in (-1, 1):
                if ey > 0 and ex != s:
                    continue
                if ex != s and ey < 0:
                    cx = x + ex * 3.45
                else:
                    cx = x + ex * 3.6
                for z0, z1, o in ((0.0, 9.0, 0.95), (9.0, 18.5, 0.65), (18.5, 27.5, 0.38)):
                    m.box(S, (cx, -17 + ey * (4 + o / 2), (z0 + z1) / 2), (1.1, o, z1 - z0))
                    m.box(T, (cx, -17 + ey * (4 + o / 2 + 0.03), z1 + 0.06), (1.2, o + 0.14, 0.24), rot=(-ey * 0.3, 0, 0))
                    if ex == s:
                        m.box(S, (x + ex * (4 + o / 2), -17 + ey * 3.45, (z0 + z1) / 2), (o, 1.1, z1 - z0))
                        m.box(T, (x + ex * (4 + o / 2 + 0.03), -17 + ey * 3.45, z1 + 0.06), (o + 0.14, 1.2, 0.24), rot=(0, ex * 0.3, 0))
                pinnacle(x + ex * 3.7, -17 + ey * 3.7, 30.6)
        for e in (-1.15, 1.15):                                            # pairs of windows, and louvers in the belfry
            lancet(m, 'x', -21.0, -1, x + e, 10.6, 1.25, 4.6)
            lancet(m, 'x', -21.0, -1, x + e, 20.4, 1.4, 5.4, louver=True, bars=1)
            lancet(m, 'y', x + s * 4.0, s, -17 + e, 10.6, 1.25, 4.6)
            lancet(m, 'y', x + s * 4.0, s, -17 + e, 20.4, 1.4, 5.4, louver=True, bars=1)
            lancet(m, 'x', -13.0, 1, x + e, 20.4, 1.4, 5.4, louver=True, bars=1)
            lancet(m, 'y', x - s * 4.0, -s, -17 + e, 20.4, 1.4, 5.4, louver=True, bars=1)
        lancet(m, 'x', -21.0, -1, x, 2.6, 1.7, 3.6)
        for k in range(8):                                                 # ribs, a band and a cross on each spire
            a = 2 * math.pi * k / 8
            m.beam("t_iron", (x + 5.4 * math.cos(a), -17 + 5.4 * math.sin(a), 30.65), (x + 0.1 * math.cos(a), -17 + 0.1 * math.sin(a), 46.6), 0.14)
        m.cyl("g_gold", (x, -17, 46.5), 0.28, 0.4, sides=12)
        m.box("g_gold", (x, -17, 48.2), (0.14, 0.14, 1.9))
        m.box("g_gold", (x, -17, 48.5), (0.9, 0.14, 0.14))
    # the west front: four receding orders round the door, a gable over them, and the rose's stone tracery
    yf = -17.1
    for k in range(4):
        r_, y = 1.85 + 0.42 * k, yf - 0.12 - 0.3 * k
        for s in (-1, 1):
            m.cyl(T if k % 2 else S, (s * r_, y, 0.0), 0.17, 5.6, sides=12)
            m.cyl(T, (s * r_, y, 5.6), 0.2, 0.34, sides=12, r1=0.28)
            p = [(s * r_ * (1 - (q / 8.0) ** 1.7), 5.95 + (1.7 + 0.42 * k) * math.sin(q / 8.0 * math.pi / 2)) for q in range(9)]
            for a, b in zip(p, p[1:]):
                m.beam(T if k % 2 else S, (a[0], y, a[1]), (b[0], y, b[1]), 0.34)
    for s in (-1, 1):
        m.box(S, (s * 3.62, yf - 0.55, 3.2), (0.76, 1.3, 6.4))
        m.beam(T, (s * 4.05, yf - 0.75 - s * 0.012, 6.4), (0, yf - 0.75 - s * 0.012, 11.4), 0.34, 0.9)
        pinnacle(s * 3.62, yf - 0.55, 6.4, r=0.34, h=1.7)
    m.prism(S, [(-3.4, 8.6), (3.4, 8.6), (0, 11.2)], 'y', yf - 0.3, yf + 0.1)
    m.cyl(T, (0, yf - 0.32, 9.35), 0.62, 0.14, sides=20, rot=RXq(90))
    m.cyl("t_glass", (0, yf - 0.4, 9.35), 0.46, 0.1, sides=20, rot=RXq(90))
    m.box("g_gold", (0, yf - 0.75, 12.0), (0.12, 0.12, 1.2))
    m.box("g_gold", (0, yf - 0.75, 12.2), (0.62, 0.12, 0.12))
    ry = -16.16
    for rr, tk in ((ROSE_R + 0.16, 0.42), (ROSE_R * 0.62, 0.14), (ROSE_R * 0.24, 0.2)):
        p = [(rr * math.cos(2 * math.pi * k / 32), ry, ROSE_Z + rr * math.sin(2 * math.pi * k / 32)) for k in range(33)]
        for a, b in zip(p, p[1:]):
            m.beam(T, a, b, tk)
    for k in range(12):
        a = 2 * math.pi * k / 12
        c, s_ = math.cos(a), math.sin(a)
        m.beam(T, (ROSE_R * 0.24 * c, ry, ROSE_Z + ROSE_R * 0.24 * s_), (ROSE_R * c, ry, ROSE_Z + ROSE_R * s_), 0.12)
    m.box(T, (0, -16.2, 17.6), (8.0, 0.4, 0.3))
    for k in range(7):
        m.box(S, (-3.3 + 1.1 * k, -16.1, 18.3), (0.6, 0.4, 0.9))
    # nave and transept: a foot, windows, buttresses with sloped caps, a parapet
    for s in (-1, 1):
        m.box(T, (s * 10.05, 0.0, 0.5), (0.4, 20.0, 1.0))
        m.box(T, (s * 10.05, 25.0, 0.5), (0.4, 6.0, 1.0))
        m.box(T, (s * 10.08, -1.4, 17.85), (0.5, 22.8, 0.4))
        m.box(T, (s * 10.08, 25.0, 17.85), (0.5, 6.2, 0.4))
        m.box(T, (s * 10.07, 16.0, 17.84), (0.5, 12.2, 0.42))              # and over the transept, where it was open (B1610)
        for y in (-9.5, -4.2, 1.1, 6.4):
            lancet(m, 'y', s * 10.0, s, y, 4.6, 2.2, 8.2, bars=3)
        lancet(m, 'y', s * 10.0, s, 25.0, 4.6, 2.0, 8.2, bars=3)
        for y in (-12.1, -6.85, -1.55, 3.75, 9.0 - 0.1, 27.4):
            for z0, z1, o in ((0.0, 7.0, 1.9), (7.0, 13.5, 1.15)):
                m.box(S, (s * (10 + o / 2), y, (z0 + z1) / 2), (o, 0.95, z1 - z0))
                m.box(T, (s * (10 + o / 2), y, z1 + 0.12), (o + 0.2, 1.08, 0.24), rot=(0, s * 0.5, 0))
            pinnacle(s * 10.35, y, 13.4 + 4.6, r=0.3, h=1.5)
        # the transept's end: a great window, a small rose in the gable, corner buttresses
        lancet(m, 'y', s * 20.0, s, 16.0, 3.6, 4.4, 6.4, bars=4)
        m.box(T, (s * 20.05, 16.0, 0.5), (0.4, 12.5, 1.0))
        m.box(T, (s * 20.05, 16.0, 15.85), (0.5, 12.6, 0.4))
        for sy, yy in ((-1, 10.0), (1, 22.0)):                             # B1610: a corbelled cornice under the transept's eaves
            m.box(T, (s * 15.0, yy + sy * 0.18, 15.76), (10.6, 0.44, 0.5))
            for k in range(9):
                m.box(T, (s * (10.9 + k * 1.05), yy + sy * 0.13, 15.34), (0.36, 0.3, 0.36))
        for y in (10.5, 21.5):
            for z0, z1, o in ((0.0, 7.0, 1.4), (7.0, 13.5, 0.85)):
                m.box(S, (s * (20 + o / 2), y, (z0 + z1) / 2), (o, 1.1, z1 - z0))
                m.box(T, (s * (20 + o / 2), y, z1 + 0.12), (o + 0.2, 1.24, 0.24), rot=(0, s * 0.5, 0))
            pinnacle(s * 19.7, y, 16.0, r=0.42, h=2.0)
        gx = s * 20.52                                                     # stone over the slate-colored gable end
        m.prism(S, [(16 - 6.2, 16.05), (16 + 6.2, 16.05), (16, 22.85)], 'x', *sorted((gx, gx + s * 0.16)))
        for e in (-1, 1):
            m.beam(T, (gx + s * (0.1 + 0.012 * e), 16 + e * 6.5, 15.95), (gx + s * (0.1 + 0.012 * e), 16, 23.15), 0.3, 0.4)
        m.cyl("t_glass", (gx + s * 0.18, 16, 18.7), 1.25, 0.06, sides=24, rot=RY(90) @ Matrix.Translation((0, 0, -0.03)))
        p = [(gx + s * 0.22, 16 + 1.3 * math.cos(2 * math.pi * k / 20), 18.7 + 1.3 * math.sin(2 * math.pi * k / 20)) for k in range(21)]
        for a, b in zip(p, p[1:]):
            m.beam(T, a, b, 0.22)
        for k in range(6):
            a = math.pi * k / 6
            m.beam(T, (gx + s * 0.22, 16 + 1.25 * math.cos(a), 18.7 + 1.25 * math.sin(a)), (gx + s * 0.22, 16 - 1.25 * math.cos(a), 18.7 - 1.25 * math.sin(a)), 0.08)
        for y in (9.99, 22.01):
            sy = -1 if y < 16 else 1
            lancet(m, 'x', 10.0 if sy < 0 else 22.0, sy, s * 15.2, 4.6, 2.0, 7.0, bars=3)
    for x in (-5.0, 0.0, 5.0):                                             # the east end behind the altar
        lancet(m, 'x', 28.0, 1, x, 4.6, 2.0, 8.6 if x == 0 else 7.0, bars=3)


@landmark("LmStation", "Union Station")
def lm_station_in(m):
    doors = [(0.0, 3.2, 4.2), (-12.0, 2.4, 3.4), (12.0, 2.4, 3.4)]
    x0, x1, y0, y1 = hall(m, "LmStation", 44, 18, 0.0, 11.5, doors, outer="t_brick", inner="t_plaster_ochre",
                          floor="t_floor_check", ceil="t_hall_ceiling", T=0.5, top=0.5, back=[(-10.0, 3.0, 3.4), (10.0, 3.0, 3.4)],
                          lamps=[(-11, 0, 8.0), (11, 0, 8.0), (0, 0, 8.0), (-15.0, 4.5, 4.0), (15.0, -3.0, 4.0)])
    for k in range(12):                                           # the barrel roof: a half round of slates over the hall
        t = math.pi * (k + 0.5) / 12
        m.box("t_roof_slate", (0, 9.0 * math.cos(t), 12.0 + 9.0 * math.sin(t)), (44.4, 2.42, 0.4), rot=(t + math.pi / 2, 0, 0))
    for sx in (-1, 1):
        m.prism("t_brick", [(9.0 * math.cos(math.pi * q / 12), 12.0 + 9.0 * math.sin(math.pi * q / 12)) for q in range(13)],
                'x', sx * 22.0 - 0.15, sx * 22.0 + 0.15)
    m.box("c_concrete", (0, 0, 12.0), (44.6, 18.6, 0.5))
    wall_x(m, "t_brick", -9.6, -5.0, 5.0, 0.0, 18.0, 2.0, [(0.0, 3.2, 4.2)])     # clock bay with the main door
    station_outside(m)                                                     # B1604
    for k in range(2):                                            # platforms, canopies and rails behind
        y = 15 + k * 12
        m.box("c_concrete", (0, y, 0.5), (56, 5, 1.0))
        for x in range(-26, 27, 6):
            m.cyl("t_iron", (x, y, 1.0), 0.15, 4.0, sides=8)
        m.box("t_corr", (0, y, 5.1), (56, 6.5, 0.2), rot=(math.radians(4), 0, 0))
        if k:                                                     # platform two backs onto the street: its own track ran in it (B1586)
            continue
        for ry in (y + 4.0, y + 5.5):
            m.box("t_iron", (0, ry, 0.08), (58, 0.12, 0.16))
        for x in range(-28, 29, 2):
            m.box("t_wood_old", (x, y + 4.75, 0.03), (0.3, 2.6, 0.08))
    # a barrow crossing at the west end (B1073): steps down off platform one, timber boards over its rails,
    # and steps up onto platform two, which had no way onto it
    for k in range(4):
        top = 0.25 * (k + 1)
        m.box("c_concrete", (-24.0, 17.5 + 0.36 * (4 - k) - 0.18, top / 2), (3.0, 0.36, top))
    for q in range(8):
        m.box("t_wood_old", (-24.0, 19.1 + q * 0.34, 0.1), (3.0, 0.3, 0.06))
    lobby_steps(m, -24.0, 24.5, 3.0, 1.0)
    for x in (-10.0, 10.0):                                       # steps from the back doors up to the platform
        _STEPS(m, "c_concrete", x, 10.6, 3.0, 5, rise=0.2, run=0.38)
        benches(m, x - 6.0, 15.0, 1.0, 2, gap=4.0)
    # inside: the concourse with ticket windows, a departures board, a hanging clock, benches, a newsstand and a cafe
    # the ticket office along the back left (B1032): a panelled oak counter with a stone top, four glazed windows
    # with brass grilles and number plates between oak posts, and a lettered frieze under a cornice
    # B1433: the office is a room the clerks stand in: the counter sits 2.4 m out from the back wall with a clear
    # floor behind it, oak end walls and a ceiling close it in, and it stops short of the PLATFORM ONE door (x -10)
    TY, CX, CW, PW = y1 - 2.4, -16.9, 9.0, 2.25                          # counter line, centre, width, window pitch
    m.box("t_wood_old", (CX, TY, 0.55), (CW, 1.4, 1.1))
    shade(m, CX, TY, 0.0, CW, 1.4)                                        # B1038: the ticket counter's shadow
    for k in range(6):
        m.box("t_wood", (CX - 3.75 + k * 1.5, TY - 0.71, 0.6), (1.2, 0.03, 0.7))
    m.box("g_gold", (CX, TY - 0.71, 0.06), (CW, 0.03, 0.12))
    m.box("t_stone", (CX, TY - 0.05, 1.15), (CW + 0.1, 1.5, 0.08))
    for k in range(5):
        m.box("t_wood_old", (CX - 2 * PW + k * PW, TY - 0.6, 2.0), (0.3, 0.2, 1.64))
    for k in range(4):
        wx_ = CX - 1.5 * PW + k * PW
        m.box("t_pane", (wx_, TY - 0.6, 2.0), (PW - 0.3, 0.03, 1.64))
        for q in range(9):
            m.box("g_gold", (wx_ - 0.8 + q * 0.2, TY - 0.63, 1.95), (0.02, 0.02, 0.9))
        m.box("g_gold", (wx_, TY - 0.63, 2.42), (1.7, 0.02, 0.03))
        m.box("g_black", (wx_, TY - 0.64, 1.3), (0.5, 0.03, 0.12))             # the money slot
        m.box("g_gold", (wx_, TY - 0.64, 2.66), (0.8, 0.02, 0.2))
        text(m, BAY_WORDS[k], wx_, TY - 0.66, 2.66, 0.12, "g_black", depth=0.01)   # words: text() has no digits
    m.box("t_wood_old", (CX, TY - 0.6, 3.15), (CW + 0.2, 0.3, 0.66))
    text(m, "TICKETS", CX, TY - 0.76, 3.15, 0.4, "g_gold", depth=0.02)
    m.box("t_trim", (CX, TY - 0.45, 3.53), (CW + 0.6, 1.2, 0.12))
    BD = y1 - (TY - 0.7)                                                  # office depth, counter front to back wall
    m.box("t_wood_old", (CX, (TY - 0.7 + y1) / 2, 3.55), (CW, BD, 0.2))   # the office ceiling
    for sx in (-1, 1):                                                    # oak end walls, floor to ceiling
        m.box("t_wood_old", (CX + sx * (CW / 2 + 0.06), (TY - 0.7 + y1) / 2, 1.8), (0.12, BD, 3.6))
    shelves(m, CX - 2.0, y1 - 0.5, 0.0, w=3.0, h=2.2, axis='x', seed=611, n=5)   # ticket stock and timetables
    m.box("t_wood", (CX + 2.0, y1 - 0.45, 0.45), (3.0, 0.6, 0.9))         # a back counter with a safe
    m.box("t_iron", (CX + 3.0, y1 - 0.45, 1.2), (0.6, 0.5, 0.6))
    m.box("lamp_panel", (CX, (TY + y1) / 2, 3.44), (3.0, 0.5, 0.02))      # the office's own light
    plant(m, CX + CW / 2 + 0.75, TY - 1.0, 0.0, s=1.2)
    m.box("g_black", (6.0, y1 - 0.08, 6.0), (10.0, 0.1, 2.4))            # departures board
    for r in range(6):
        for c in range(12):
            m.box("lamp_bulb" if (r + c) % 3 else "g_orange", (1.6 + c * 0.75, y1 - 0.14, 5.1 + r * 0.32), (0.55, 0.02, 0.18))
    m.box("t_iron", (0, 0, 9.5), (0.08, 0.08, 2.0))                      # hanging four-faced clock
    m.box("g_gold", (0, 0, 8.2), (1.4, 1.4, 0.8))
    for ax_ in (0, 90):
        for s in (-1, 1):
            if ax_ == 0:
                m.cyl("t_white", (0, s * 0.72, 8.2), 0.5, 0.04, sides=20, rot=RXq(90))
            else:
                m.cyl("t_white", (s * 0.72, 0, 8.2), 0.5, 0.04, sides=20, rot=RY(90))
    for r in range(3):                                            # rows of benches back to back
        for sx in (-1, 1):
            benches(m, sx * 8.0 - 3.0, -4.5 + r * 2.0, 0.0, 3, gap=2.6)
    m.box("t_green", (16.0, -5.5, 1.1), (3.0, 2.0, 2.2))                 # newsstand
    shelves(m, 16.0, -6.6, 0.0, w=2.6, h=1.6, axis='x', seed=201, n=3)
    m.box("t_red", (16.0, -5.5, 2.4), (3.4, 2.4, 0.15))
    for k in range(3):
        cafe_set(m, 13.0 + k * 3.0, 4.5, 0.0)
    m.box("t_wood", (19.5, 6.2, 0.55), (2.6, 1.0, 1.1))
    for x in (-11, 0, 11):
        pendant(m, x, 0 if x else -4.0, 11.5, drop=2.6, shade="g_gold")
    for x in (-16.0, -5.5, 5.5, 16.0):                                    # B1038: big glowing globe lamps over the benches
        for y in (-4.0, 3.0):
            m.beam("t_iron", (x, y, 11.3), (x, y, 7.4), 0.03)
            m.cyl("t_iron", (x, y, 7.25), 0.18, 0.16, sides=10, r1=0.1)
            m.cyl("lamp_bulb", (x, y, 6.55), 0.32, 0.36, sides=14, r1=0.44)
            m.cyl("lamp_bulb", (x, y, 6.91), 0.44, 0.32, sides=14, r1=0.2)
            glow(m, x, y, 0.08, 3.4)                                       # a warm pool of light on the floor below
    # warm up the tall plain walls (Unity stills, run 51504107870): a stone dado, pilasters, tall arched windows
    # glowing with daylight high on the side walls, and ceiling beams
    for sx in (-1, 1):
        m.box("t_plaster", (sx * (x1 - 0.06), 0, 0.7), (0.08, y1 - y0 - 0.2, 1.4))
        for k in range(4):
            wy = -6.0 + k * 4.0
            m.box("lamp_glass", (sx * (x1 - 0.05), wy, 7.2), (0.04, 2.2, 3.6))
            m.cyl("lamp_glass", (sx * (x1 - 0.05), wy, 9.0), 1.1, 0.04, sides=16, rot=RY(90))
            for q in range(3):
                m.box("t_iron", (sx * (x1 - 0.08), wy - 0.75 + q * 0.75, 7.6), (0.03, 0.05, 4.4))
            m.box("t_iron", (sx * (x1 - 0.08), wy, 7.2), (0.03, 2.2, 0.05))
        for k in range(5):
            m.box("t_plaster", (sx * (x1 - 0.2), -8.0 + k * 4.0, 5.75), (0.35, 0.6, 11.5))
    for k in range(9):
        m.box("t_wood", (-20.0 + k * 5.0, 0, 11.3), (0.35, y1 - y0 - 0.2, 0.4))
    for y in (-4.2, 0.0, 4.2):                                            # cross beams make the ceiling a timber grid
        m.box("t_wood", (0, y, 11.32), (x1 - x0 - 0.2, 0.3, 0.36))
    # B1032: dressed stone coursing on the plain walls, cut round the doors
    coursing(m, 'x', y1 - 0.04, x0, x1, 3.45, 11.3, sgn=-1)      # B1452: from the door tops up, so no joint crosses a door
    for a0_, a1_ in ((x0, -11.7), (-8.3, 8.3), (11.7, x1)):
        coursing(m, 'x', y1 - 0.04, a0_, a1_, 1.4, 3.4, sgn=-1)
    for sx in (-1, 1):
        coursing(m, 'y', sx * (x1 - 0.04), y0, y1, 1.4, 11.3, sgn=-sx)
    coursing(m, 'x', y0 + 0.04, x0, x1, 4.36, 11.3, sgn=1, step=0.62)
    for a0_, a1_ in ((x0, -13.4), (-10.6, -1.8), (1.8, 10.6), (13.4, x1)):
        coursing(m, "x", y0 + 0.04, a0_, a1_, 0.02, 4.45, sgn=1, step=0.62)
    tile_floor(m, x0, x1, y0, y1, 0.02, step=2.0)                          # big pale stone tiles
    room_shade(m, x0, x1, y0, y1, 0.0)                                    # B1038: dimmer edges and corners
    for r in range(3):
        for sx in (-1, 1):
            shade(m, sx * 8.0 - 3.0 + 2.6, -4.5 + r * 2.0, 0.0, 7.4, 0.6, layers=4)
    shade_disc(m, -4.5, 3.5, 0.0, 1.05)
    for px in (12.0, 20.5):                                             # potted palms by the pilasters (the
        plant(m, px, y1 - 1.0, 0.0, s=1.3)                                # ticket office fills the left end, B1433)
    # the back wall too (the Unity camera looks at it): a stone dado with the back doors cut out, pilasters, the
    # station's name in brass on a dark band, a big clock, brass framing round the departures board, and two tall
    # arched windows of daylight high up
    front_band(m, "t_plaster", x1 - x0, y1 - 0.06, 0.0, 1.4, 0.08, [(-10.0, 3.0, 3.4), (10.0, 3.0, 3.4)])
    for px in (-21.0, -13.0, 13.0, 21.0):
        m.box("t_plaster", (px, y1 - 0.2, 5.75), (0.6, 0.35, 11.5))
    m.box("g_black", (-6.0, y1 - 0.08, 9.6), (12.0, 0.1, 1.3))
    text(m, "UNION STATION", -6.0, y1 - 0.15, 9.6, 0.8, "g_gold", depth=0.02)
    clock(m, "LmStation", (-6.0, y1 - 0.1, 6.2), '-y', 1.1)
    for dz in (-1.25, 1.25):
        m.box("g_gold", (6.0, y1 - 0.12, 6.0 + dz), (10.3, 0.06, 0.1))
    for dx in (-5.1, 5.1):
        m.box("g_gold", (6.0 + dx, y1 - 0.12, 6.0), (0.1, 0.06, 2.6))
    for wx in (-17.0, 17.0):
        m.box("t_iron", (wx, y1 - 0.07, 7.4), (3.0, 0.04, 4.2))
        m.box("lamp_glass", (wx, y1 - 0.09, 7.4), (2.7, 0.03, 3.9))
        m.cyl("t_iron", (wx, y1 - 0.07, 9.5), 1.5, 0.04, sides=16, rot=RX(90))
        m.cyl("lamp_glass", (wx, y1 - 0.09, 9.5), 1.35, 0.03, sides=16, rot=RX(90))
        for q in range(3):
            m.box("t_iron", (wx - 0.9 + q * 0.9, y1 - 0.11, 7.9), (0.05, 0.03, 4.9))
    # realism pass: luggage trolleys, a flower stall, an information kiosk, platform signs, plants and posters
    for k in range(3):
        tx = -18.0 + k * 1.2
        m.box("t_iron", (tx, -6.5, 0.25), (0.7, 1.1, 0.04))
        m.beam("t_iron", (tx, -7.05, 0.25), (tx, -7.15, 1.1), 0.03)
        for s in (-1, 1):
            m.cyl("g_black", (tx + s * 0.32, -6.2, 0.1), 0.1, 0.05, sides=8, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
        if k == 1:
            m.box("g_leather", (tx, -6.5, 0.52), (0.6, 0.8, 0.5))
            m.box("t_red", (tx, -6.4, 0.95), (0.45, 0.5, 0.36))
    m.box("t_wood", (-19.0, 2.0, 0.45), (1.6, 2.6, 0.9))                     # flower stall
    for q in range(10):
        m.cyl(("t_red", "g_gold", "t_plaster_rose", "t_white", "g_orange")[q % 5], (-19.3 + (q % 2) * 0.6, 1.0 + (q // 2) * 0.5, 0.9), 0.18, 0.35, sides=8, r1=0.22)
    m.box("t_green", (-19.0, 2.0, 2.4), (2.0, 3.0, 0.1))
    # B1038: a round oak and brass information booth instead of a drum and a post sign: panelled counter with a
    # marble top, four brass posts holding a ring canopy with the sign, and a glowing globe on a brass finial
    kx, ky = -4.5, 3.5
    m.cyl("t_wood_old", (kx, ky, 0.0), 1.05, 0.12, sides=20)                  # plinth
    m.cyl("t_wood", (kx, ky, 0.12), 1.0, 0.95, sides=20)                      # counter drum
    for k in range(10):                                                       # raised panels round the drum
        a = 2 * math.pi * (k + 0.5) / 10
        m.box("t_wood_old", (kx + math.cos(a) * 1.01, ky + math.sin(a) * 1.01, 0.6), (0.06, 0.42, 0.6), rot=(0, 0, a))
    m.cyl("g_gold", (kx, ky, 1.07), 1.04, 0.04, sides=20)                     # brass rim
    m.cyl("t_plaster", (kx, ky, 1.11), 1.12, 0.06, sides=20)                  # marble top
    for k in range(4):
        a = 2 * math.pi * (k + 0.5) / 4
        m.cyl("g_gold", (kx + math.cos(a) * 0.85, ky + math.sin(a) * 0.85, 1.17), 0.03, 1.33, sides=8)
    m.cyl("g_gold", (kx, ky, 2.5), 1.0, 0.08, sides=20)                       # ring canopy
    m.cyl("t_wood_old", (kx, ky, 2.58), 0.92, 0.3, sides=20, r1=0.6)
    m.box("t_blue", (kx, ky - 0.8, 2.75), (1.6, 0.05, 0.36))
    text(m, "INFORMATION", kx, ky - 0.84, 2.75, 0.18, "t_white", depth=0.01)
    m.cyl("g_gold", (kx, ky, 2.88), 0.05, 0.5, sides=8)                       # finial and glowing globe
    m.cyl("lamp_bulb", (kx, ky, 3.38), 0.2, 0.2, sides=12, r1=0.16)
    m.cyl("lamp_bulb", (kx, ky, 3.58), 0.16, 0.08, sides=12, r1=0.08)
    m.box("g_black", (kx + 0.3, ky - 0.55, 1.2), (0.25, 0.18, 0.06))          # a telephone and a timetable book
    m.box("t_red", (kx - 0.3, ky - 0.6, 1.17), (0.3, 0.2, 0.04))
    medallion(m, -3.0, -2.0, 0.02, 2.4, rings=("t_wood_old", "g_gold", "t_trim", "t_wall_blue", "t_plaster"))   # inlaid compass in the aisle
    for x, word in ((-10.0, "PLATFORM ONE"), (10.0, "PLATFORM TWO")):              # signs over the back doors
        m.box("t_blue", (x, y1 - 0.07, 4.2), (3.0, 0.05, 0.5))
        text(m, word, x, y1 - 0.11, 4.2, 0.24, "t_white", depth=0.01)
    plant(m, 21.0 * 0.97, y1 - 1.0, 0.0, 1.3)
    for k in range(3):
        picture(m, x0, -5.0 + k * 3.0, 2.4, 1.2, 1.7, axis='y', mat="t_sign", sgn=1)
    return 44, 34, 21.2


def fluted_column(m, x, y, z0, h, r, mat):
    """A round fluted column on a square foot, with a ringed base, a shaft that narrows upward and a capital with
    scrolls (B1602: the plain ones were rough drums of rubble)."""
    m.box(mat, (x, y, z0 + 0.12), (r * 2.8, r * 2.8, 0.24))
    m.cyl(mat, (x, y, z0 + 0.24), r * 1.3, 0.2, sides=24)
    m.cyl(mat, (x, y, z0 + 0.44), r * 1.18, 0.14, sides=24, r1=r * 1.04)
    zs, zt = z0 + 0.58, z0 + h - 0.9
    m.cyl(mat, (x, y, zs), r * 0.95, zt - zs, sides=24, r1=r * 0.82)
    for k in range(14):
        a = 2 * math.pi * k / 14
        c, s = math.cos(a), math.sin(a)
        m.beam(mat, (x + r * 0.95 * c, y + r * 0.95 * s, zs), (x + r * 0.82 * c, y + r * 0.82 * s, zt), r * 0.17)
    m.cyl(mat, (x, y, zt), r * 0.98, 0.14, sides=24)
    m.cyl(mat, (x, y, zt + 0.14), r * 0.86, 0.36, sides=24, r1=r * 1.2)
    for sx in (-1, 1):                                                     # scrolls each side
        m.cyl(mat, (x + sx * r * 1.12, y, zt + 0.42), r * 0.34, r * 2.3, sides=14, rot=RXq(90) @ Matrix.Translation((0, 0, -r * 1.15)))
    m.box(mat, (x, y, z0 + h - 0.13), (r * 2.8, r * 2.8, 0.26))


def temple_front(m, w, yf, yb, z0, h, n, r, mat, trim, eave=1.5, ratio=0.15, name="", ink="g_gold", hgt=0.8):
    """Fluted columns along yf under a deep entablature with the building's name, and a true gable over it (ridge from
    front to back) with a sunk triangle and a dentil row."""
    for k in range(n):
        fluted_column(m, -w / 2 + r * 1.5 + (w - 3 * r) * k / (n - 1), yf, z0, h, r, mat)
    zt, D = z0 + h, yb - yf + 2 * r + 0.4
    yc = (yf - r - 0.2 + yb + r + 0.2) / 2
    f = yc - D / 2                                                        # the front face
    m.box(mat, (0, yc, zt + eave / 2), (w + 0.6, D, eave))
    m.box(trim, (0, yc, zt + eave * 0.26), (w + 0.8, D + 0.2, 0.1))
    m.box(trim, (0, yc, zt + eave + 0.12), (w + 1.5, D + 0.9, 0.24))
    for k in range(int((w + 0.8) / 0.5)):
        m.box(trim, (-(w + 0.3) / 2 + k * 0.5, f - 0.16, zt + eave - 0.1), (0.26, 0.3, 0.2))
    if name:
        text(m, name, 0, f - 0.03, zt + eave * 0.56, hgt * 0.78, ink, depth=0.05)
    zg, gh, gw = zt + eave + 0.24, w * ratio, w / 2 + 0.6
    m.prism(mat, [(-gw, zg), (gw, zg), (0, zg + gh)], 'y', f + 0.25, yb + 0.7)
    for s in (-1, 1):
        m.beam(trim, (s * (gw + 0.2), f - 0.05 - s * 0.012, zg + 0.05), (0, f - 0.05 - s * 0.012, zg + gh + 0.12), 0.24, 0.8)
        m.prism("t_roof_slate", [(s * (gw + 0.3), zg + 0.14), (0, zg + gh + 0.24), (0, zg + gh + 0.36), (s * (gw + 0.3), zg + 0.26)][::s], 'y', f - 0.3, yb + 0.7)
    return zg, gh, f


def porch_wall(m, y0, hw, z0, h, mat, doors, lamps=(), lz=0.0, yl=0.0):
    """The wall behind a columned porch (B1613): painted a deep color between a stone foot and a stone band, so the pale
    columns stand out from it in the shade (in build 3099 they melted into a wall of the same stone); a stone case with a
    bracketed hood round each door (x, width, height), and lit lanterns on chains."""
    edges = [-hw] + [v for x, w, _ in sorted(doors) for v in (x - w / 2 - 0.45, x + w / 2 + 0.45)] + [hw]
    for a, b in zip(edges[::2], edges[1::2]):
        m.box(mat, ((a + b) / 2, y0 - 0.02, z0 + h / 2), (b - a, 0.06, h))
        m.box("t_trim", ((a + b) / 2, y0 - 0.06, z0 + 0.4), (b - a, 0.14, 0.8))
    for x, w, dh in doors:
        m.box(mat, (x, y0 - 0.02, z0 + (dh + 0.45 + h) / 2), (w + 0.9, 0.06, h - dh - 0.45))
        for s in (-1, 1):
            m.box("t_trim", (x + s * (w / 2 + 0.24), y0 - 0.11, z0 + dh / 2 + 0.22), (0.46, 0.24, dh + 0.44))
            m.box("t_trim", (x + s * (w / 2 + 0.24), y0 - 0.25, z0 + dh + 0.36), (0.3, 0.34, 0.6))
        m.box("t_trim", (x, y0 - 0.11, z0 + dh + 0.24), (w + 0.02, 0.24, 0.46))
        m.box("t_trim", (x, y0 - 0.26, z0 + dh + 0.76), (w + 1.5, 0.56, 0.2))
        m.box("t_trim", (x, y0 - 0.32, z0 + dh + 0.93), (w + 1.8, 0.7, 0.14))
    m.box("t_trim", (0, y0 - 0.07, z0 + h - 0.3), (2 * hw, 0.16, 0.6))
    for x in lamps:
        m.cyl("t_iron", (x, yl, z0 + lz + 1.0), 0.025, h - lz - 0.9, sides=6)
        m.cyl("t_iron", (x, yl, z0 + lz + 0.8), 0.3, 0.26, sides=8, r1=0.05)
        m.cyl("lamp_bulb", (x, yl, z0 + lz), 0.17, 0.8, sides=8, r1=0.24)
        for k in range(4):
            a = math.pi / 4 + k * math.pi / 2
            m.beam("t_iron", (x + 0.2 * math.cos(a), yl + 0.2 * math.sin(a), z0 + lz), (x + 0.27 * math.cos(a), yl + 0.27 * math.sin(a), z0 + lz + 0.82), 0.035)
        m.cyl("t_iron", (x, yl, z0 + lz - 0.06), 0.24, 0.08, sides=8)


def tall_window(m, ax, at, sg, u, z0, ww, hh, trim="t_trim", hood="flat", bars=(3, 5), pane="t_glass"):
    """A tall window standing on an outside wall: a stone surround, a sill on brackets, glazing bars and a hood
    (flat with a keystone, a small gable, or a round arch)."""
    def b(mat, du, v, z, su, sv, sz, rot=(0, 0, 0)):
        m.box(mat, (u + du, at + sg * v, z) if ax == 'x' else (at + sg * v, u + du, z), (su, sv, sz) if ax == 'x' else (sv, su, sz), rot=rot)
    zc = z0 + hh / 2
    b(pane, 0, 0.03, zc, ww, 0.1, hh)
    for s in (-1, 1):
        b(trim, s * (ww / 2 + 0.14), 0.1, zc, 0.28, 0.24, hh)
        b(trim, s * (ww / 2 - 0.05), 0.09, zc, 0.1, 0.1, hh)
    for k in range(1, bars[0]):
        b("t_white", -ww / 2 + ww * k / bars[0], 0.085, zc, 0.05, 0.06, hh)
    for k in range(1, bars[1]):
        b("t_white", 0, 0.088, z0 + hh * k / bars[1], ww, 0.06, 0.05)
    b(trim, 0, 0.2, z0 - 0.1, ww + 0.8, 0.46, 0.2)
    for s in (-1, 1):
        b(trim, s * (ww / 2 + 0.1), 0.13, z0 - 0.36, 0.22, 0.28, 0.34)
    zt = z0 + hh
    if hood == "arch":
        half = [(u + ww / 2 * math.cos(math.pi * k / 14), zt + ww / 2 * math.sin(math.pi * k / 14)) for k in range(15)]
        m.prism(pane, half, 'y' if ax == 'x' else 'x', *sorted((at - sg * 0.02, at + sg * 0.08)))
        nn, R = 11, ww / 2 + 0.14
        for k in range(nn):                                                # the ring of stones, the middle one proud
            a = math.pi * (k + 0.5) / nn
            du, dz, tk = R * math.cos(a), R * math.sin(a), 0.42 if k == nn // 2 else 0.28
            th = math.pi / 2 - a
            b(trim, du, 0.1 + (0.05 if k == nn // 2 else 0.012 * (k % 2)), zt + dz, math.pi * R / nn + 0.05, 0.24, tk,
              rot=(0, th, 0) if ax == 'x' else (-th, 0, 0))
        for k in range(1, 4):
            a = math.pi * k / 4
            p = (ww / 2) * math.cos(a), (ww / 2) * math.sin(a)
            pa, pb = ((u, at + sg * 0.09, zt), (u + p[0], at + sg * 0.09, zt + p[1])) if ax == 'x' else ((at + sg * 0.09, u, zt), (at + sg * 0.09, u + p[0], zt + p[1]))
            m.beam("t_white", pa, pb, 0.05)
        b(trim, 0, 0.12, zt, ww + 0.1, 0.12, 0.1)
        return
    b(trim, 0, 0.1, zt + 0.16, ww + 0.56, 0.24, 0.32)
    b(trim, 0, 0.26, zt + 0.4, ww + 1.0, 0.56, 0.16)
    if hood == "gable":
        pts = [(u - ww / 2 - 0.5, zt + 0.48), (u + ww / 2 + 0.5, zt + 0.48), (u, zt + 0.48 + ww * 0.32)]
        m.prism(trim, pts, 'y' if ax == 'x' else 'x', *sorted((at, at + sg * 0.5)))
    else:
        b(trim, 0, 0.16, zt + 0.2, 0.36, 0.36, 0.44)


def civic_walls(m, w, y0, y1, z0, z1, trim, foot, quoin=True, dent=True):
    """A stone foot, corner stones, a string course, and a cornice with a parapet round a plain box of a building."""
    d, yc = y1 - y0, (y0 + y1) / 2
    for s in (-1, 1):                                                      # 2 cm inside the back's: faces in one plane go black (B1610)
        m.box(foot, (s * (w / 2 + 0.03), yc, z0 + 0.54), (0.3, d + 0.36, 1.08))
        m.box(trim, (s * (w / 2 + 0.03), yc, z0 + 1.15), (0.4, d + 0.46, 0.12))
    m.box(foot, (0, y1 + 0.05, z0 + 0.55), (w + 0.4, 0.3, 1.1))
    m.box(trim, (0, y1 + 0.05, z0 + 1.16), (w + 0.5, 0.4, 0.12))
    if quoin:
        n = int((z1 - z0 - 1.6) / 0.62)
        for sx in (-1, 1):
            for yy, sy in ((y0, -1), (y1, 1)):
                for k in range(n):
                    a = 1.1 if k % 2 else 0.75
                    m.box(trim, (sx * (w / 2 + 0.06 - a / 2), yy + sy * 0.0, z0 + 1.55 + k * 0.62), (a, 0.2, 0.56))
                    b = 0.75 if k % 2 else 1.1
                    m.box(trim, (sx * (w / 2), yy + sy * (0.06 - b / 2), z0 + 1.55 + k * 0.62), (0.2, b, 0.56))
    for z, o, t in ((z1 - 0.9, 0.12, 0.16), (z1 - 0.3, 0.14, 0.6)):         # bands on the wall face only: the rooms are inside
        for s in (-1, 1):
            m.box(trim, (s * (w / 2 + o / 2), yc, z), (o, d + 2 * o, t))
            m.box(trim, (0, yc + s * (d / 2 + o / 2), z), (w, o, t))
    for z, o, t in ((z1 - 0.06, 0.9, 0.2), (z1 + 0.14, 1.4, 0.24)):
        m.box(trim, (0, yc, z), (w + o, d + o, t))
    if dent:
        for k in range(int(w / 0.6)):
            for yy in (y0 - 0.24, y1 + 0.24):
                m.box(trim, (-w / 2 + 0.3 + k * 0.6, yy, z1 - 0.32), (0.3, 0.4, 0.2))
        for k in range(int(d / 0.6)):
            for sx in (-1, 1):
                m.box(trim, (sx * (w / 2 + 0.24), y0 + 0.3 + k * 0.6, z1 - 0.32), (0.4, 0.3, 0.2))
    for s in (-1, 1):                                                      # the parapet
        m.box(foot, (s * (w / 2 - 0.2), yc, z1 + 0.75), (0.4, d, 1.0))
        m.box(trim, (s * (w / 2 - 0.2), yc, z1 + 1.3), (0.6, d + 0.2, 0.14))
    for yy in (y0 + 0.2, y1 - 0.2):
        m.box(foot, (0, yy, z1 + 0.75), (w - 0.8, 0.4, 1.0))
        m.box(trim, (0, yy, z1 + 1.3), (w - 1.0, 0.6, 0.14))


def grand_steps(m, w, yb, z, n, mat, run=0.45, cheek=True):
    """Solid stone steps from the ground at the front up to height z, whose back edge is at yb, with stone cheeks."""
    for k in range(n):
        top = z * (1 - k / n)
        if k:
            m.box(mat, (0, yb - run * (k - 0.5), top / 2), (w, run, top))
            m.box("t_trim", (0, yb - run * k + 0.03, top - 0.03), (w, 0.08, 0.05))
    if cheek:
        L = run * (n - 1)
        for s in (-1, 1):
            m.box(mat, (s * (w / 2 + 0.55), yb - L / 2, (z + 0.35) / 2), (1.1, L, z + 0.35))
            m.box("t_trim", (s * (w / 2 + 0.55), yb - L / 2, z + 0.4), (1.3, L + 0.2, 0.12))
            lx, ly = s * (w / 2 + 0.55), yb - L + 0.7                        # a bronze lamp on each
            m.cyl("t_iron", (lx, ly, z + 0.46), 0.26, 0.2, sides=12, r1=0.14)
            m.cyl("t_iron", (lx, ly, z + 0.6), 0.07, 2.0, sides=10)
            for e in (-0.42, 0.42):
                m.beam("t_iron", (lx, ly, z + 2.35), (lx + e, ly, z + 2.5), 0.05)
                m.cyl("lamp_bulb", (lx + e, ly, z + 2.52), 0.15, 0.3, sides=12, r1=0.12)
            m.cyl("lamp_bulb", (lx, ly, z + 2.6), 0.19, 0.38, sides=12, r1=0.15)


def courthouse_outside(m):
    """The Courthouse from the street (B1602): white stone, a columned front with its name, tall windows, and a green
    copper dome on a windowed drum. It was dark rubble like the cathedral, with a wedge for a pediment."""
    Z, w, y0, y1, zt = 2.0, 40.0, -8.0, 16.0, 15.6
    temple_front(m, 28.0, -10.5, -8.6, Z, 11.6, 6, 0.62, "t_plaster", "t_trim", name="COURTHOUSE", ink="g_gold", hgt=0.9)
    civic_walls(m, w, y0, y1, Z, zt + 0.4, "t_trim", "t_ashlar")
    porch_wall(m, y0, 13.7, Z, 11.6, "t_porch_slate", [(-7.0, 2.0, 3.6), (0.0, 3.0, 5.0), (7.0, 2.0, 3.6)], lamps=(-5.2, 5.2), lz=5.6, yl=-9.3)
    for x in (-17.2, 17.2):
        tall_window(m, 'x', y0, -1, x, Z + 2.0, 1.9, 4.2, hood="gable")
        tall_window(m, 'x', y0, -1, x, Z + 8.6, 1.9, 3.0, bars=(3, 4))
    for x in (-10.4, -3.6, 3.6, 10.4):
        tall_window(m, 'x', y0, -1, x, Z + 7.4, 1.7, 3.0, bars=(3, 4))
    for k in range(5):
        y = y0 + 2.8 + k * 4.6
        for s in (-1, 1):
            tall_window(m, 'y', s * w / 2, s, y, Z + 2.0, 1.9, 4.2, hood="gable")
            tall_window(m, 'y', s * w / 2, s, y, Z + 8.6, 1.9, 3.0, bars=(3, 4))
    for k in range(8):
        x = -16.8 + k * 4.8
        tall_window(m, 'x', y1, 1, x, Z + 2.0, 1.9, 4.2)
        tall_window(m, 'x', y1, 1, x, Z + 8.6, 1.9, 3.0, bars=(3, 4))
    m.box("c_roof", (0, 4, 16.3), (39.4, 23.4, 0.4))
    m.box("t_plaster", (0, 6, 17.3), (17.6, 17.6, 2.0))                     # the dome: base, drum of windows, ribbed copper
    m.box("t_trim", (0, 6, 18.35), (18.2, 18.2, 0.24))
    m.cyl("t_plaster", (0, 6, 18.4), 7.6, 4.4, sides=32)
    for k in range(16):
        a = 2 * math.pi * (k + 0.5) / 16
        c, s = math.cos(a), math.sin(a)
        m.box("t_glass", (7.62 * c, 6 + 7.62 * s, 20.6), (0.16, 1.4, 2.6), rot=(0, 0, a))
        for e in (-0.35, 0.35):
            m.box("t_white", (7.72 * c - e * s, 6 + 7.72 * s + e * c, 20.6), (0.06, 0.06, 2.6), rot=(0, 0, a))
        m.box("t_trim", (7.72 * c, 6 + 7.72 * s, 22.05), (0.3, 1.8, 0.2), rot=(0, 0, a))
        m.box("t_trim", (7.72 * c, 6 + 7.72 * s, 19.2), (0.3, 1.8, 0.2), rot=(0, 0, a))
        a = 2 * math.pi * k / 16
        m.cyl("t_trim", (8.0 * math.cos(a), 6 + 8.0 * math.sin(a), 18.45), 0.3, 4.0, sides=12, r1=0.26)
    m.cyl("t_trim", (0, 6, 22.4), 8.5, 0.5, sides=32)
    m.cyl("t_plaster", (0, 6, 22.9), 7.9, 0.5, sides=32)
    _DOME(m, "t_roof_green", (0, 6, 23.3), 7.7, 7.0, segs=32, rings=10)
    for k in range(16):
        a = 2 * math.pi * k / 16
        pts = [(7.75 * math.cos(t) * math.cos(a), 6 + 7.75 * math.cos(t) * math.sin(a), 23.3 + 7.05 * math.sin(t)) for t in [j * math.pi / 2 * 0.92 / 8 for j in range(9)]]
        for p, q in zip(pts, pts[1:]):
            m.beam("t_roof_green", p, q, 0.16)
    m.cyl("t_trim", (0, 6, 30.0), 1.5, 0.3, sides=16)
    m.cyl("t_glass", (0, 6, 30.3), 0.95, 1.7, sides=12)
    for k in range(8):
        a = 2 * math.pi * k / 8
        m.cyl("t_trim", (1.15 * math.cos(a), 6 + 1.15 * math.sin(a), 30.3), 0.13, 1.7, sides=8)
    m.cyl("t_trim", (0, 6, 32.0), 1.45, 0.24, sides=16)
    m.cyl("t_roof_green", (0, 6, 32.24), 1.3, 1.1, sides=16, r1=0.12)
    m.cyl("g_gold", (0, 6, 33.3), 0.16, 0.5, sides=10, r1=0.02)
    grand_steps(m, 22.0, -12.0, 2.0, 10, "t_ashlar")


def museum_outside(m):
    """The City Museum from the street (B1602): warm dressed stone, eight fluted columns, show banners between them,
    arched windows down the sides, and stone horses' plinths beside the steps. It was windowless dark rubble."""
    Z, w, y0, y1 = 1.8, 42.0, -9.0, 17.0
    temple_front(m, 35.0, -11.6, -9.6, Z, 11.8, 8, 0.66, "t_ashlar", "t_trim", name="CITY MUSEUM", ink="g_gold", hgt=0.95, ratio=0.12)
    civic_walls(m, w, y0, y1, Z, Z + 15.0, "t_trim", "t_ashlar")
    porch_wall(m, y0, 17.2, Z, 11.8, "t_porch_red", [(0.0, 4.0, 6.0)], lamps=(-4.73, 4.73), lz=7.4, yl=-10.4)
    for x in (-19.2, 19.2):
        tall_window(m, 'x', y0, -1, x, Z + 2.2, 1.7, 5.6, hood="arch", bars=(3, 6))
    cols = [-17.5 + 0.99 + (35.0 - 1.98) * k / 7 for k in range(8)]
    for k in range(7):
        x = (cols[k] + cols[k + 1]) / 2
        if k != 3:
            tall_window(m, 'x', y0, -1, x, Z + 2.2, 1.8, 4.6, hood="gable")
            tall_window(m, 'x', y0, -1, x, Z + 9.0, 1.8, 1.8, bars=(3, 2))
    for k in (1, 5):                                     # two long show banners hung from the entablature
        cx = (cols[k] + cols[k + 1]) / 2
        mt = "t_red" if k == 1 else "t_blue"
        m.box(mt, (cx, -11.6, Z + 8.0), (2.2, 0.05, 6.4))
        for zz in (4.75, 11.25):
            m.box("t_iron", (cx, -11.6, Z + zz), (3.2, 0.08, 0.08))
        m.box("g_gold", (cx, -11.64, Z + 9.6), (1.9, 0.03, 0.06))
        m.box("g_gold", (cx, -11.64, Z + 6.4), (1.9, 0.03, 0.06))
        painting(m, cx, -11.65, Z + 8.0, 1.7, 2.5, axis='x', sgn=-1, seed=718 + k)
    for k in range(5):
        y = y0 + 3.0 + k * 5.0
        for s in (-1, 1):
            tall_window(m, 'y', s * w / 2, s, y, Z + 3.0, 2.4, 6.0, hood="arch", bars=(4, 6))
    for k in range(7):
        tall_window(m, 'x', y1, 1, -16.8 + k * 5.6, Z + 3.0, 2.4, 6.0, hood="arch", bars=(4, 6))
    m.box("c_roof", (0, 4, Z + 15.35), (41.4, 25.4, 0.4))
    m.box("t_ashlar", (0, 6, Z + 16.4), (26.0, 13.0, 2.2))                 # a skylit attic over the great hall
    m.box("t_trim", (0, 6, Z + 17.6), (26.8, 13.8, 0.24))
    for s in (-1, 1):
        m.prism("t_glass", [(6 + s * 6.5, Z + 17.72), (6, Z + 19.95), (6, Z + 20.05), (6 + s * 6.5, Z + 17.82)][::s], 'x', -12.4, 12.4)
        for k in range(14):
            x = -12.4 + k * 24.8 / 13
            m.beam("t_steel", (x, 6 + s * 6.4, Z + 17.9), (x, 6, Z + 20.1), 0.12)
        m.prism("t_trim", [(6 - 6.4, Z + 17.7), (6 + 6.4, Z + 17.7), (6, Z + 20.0)], 'x', s * 12.5 - 0.1, s * 12.5 + 0.1)
    m.box("t_steel", (0, 6, Z + 20.12), (25.2, 0.3, 0.14))
    grand_steps(m, 30.0, -15.0, 1.8, 10, "t_ashlar")
    # the rail and urns of the terrace
    for s in (-1, 1):
        m.box("t_trim", (s * 20.3, -14.85, 2.75), (7.2, 0.4, 0.14))
        for k in range(12):
            m.cyl("t_trim", (s * (17.0 + k * 0.6), -14.85, 1.8), 0.1, 0.9, sides=8, r1=0.07)
        for x in (16.8 + 0.2, 23.6):
            m.box("t_ashlar", (s * x, -14.85, 2.35), (0.6, 0.6, 1.1))
            m.box("t_trim", (s * x, -14.85, 2.95), (0.75, 0.75, 0.12))
        m.cyl("t_trim", (s * 23.6, -14.85, 3.0), 0.16, 0.24, sides=14, r1=0.1)
        m.cyl("t_trim", (s * 23.6, -14.85, 3.24), 0.16, 0.4, sides=14, r1=0.4)
        m.cyl("g_leaf", (s * 23.6, -14.85, 3.62), 0.38, 0.34, sides=12, r1=0.14)


def library_outside(m):
    """The Public Library from the street (B1602): red brick with white stone corners, arched windows, a columned porch
    with its name, and a green dome on a ring of windows."""
    Z, w, y0, y1 = 1.2, 40.0, -9.0, 15.0
    temple_front(m, 20.0, -10.9, -9.4, Z, 8.2, 6, 0.5, "t_plaster", "t_trim", name="PUBLIC LIBRARY", ink="g_gold", hgt=0.72, eave=1.3)
    civic_walls(m, w, y0, y1, Z, Z + 10.9, "t_trim", "t_ashlar")
    for x in (-17.4, -13.6, 13.6, 17.4):
        tall_window(m, 'x', y0, -1, x, Z + 2.2, 2.1, 4.6, hood="arch", bars=(3, 5))
    for x in (-7.2, -3.6, 3.6, 7.2):
        tall_window(m, 'x', y0, -1, x, Z + 2.0, 1.5, 3.4, bars=(2, 4))
    for k in range(5):
        y = y0 + 2.8 + k * 4.6
        for s in (-1, 1):
            tall_window(m, 'y', s * w / 2, s, y, Z + 2.2, 2.1, 4.6, hood="arch", bars=(3, 5))
    for k in range(8):
        tall_window(m, 'x', y1, 1, -16.8 + k * 4.8, Z + 2.2, 2.1, 4.6, hood="arch", bars=(3, 5))
    m.box("c_roof", (0, 3, Z + 11.2), (39.4, 23.4, 0.4))
    m.cyl("t_plaster", (0, 3, Z + 11.3), 6.6, 2.6, sides=28)
    for k in range(14):
        a = 2 * math.pi * k / 14
        m.box("t_glass", (6.55 * math.cos(a), 3 + 6.55 * math.sin(a), Z + 12.7), (0.2, 1.5, 1.5), rot=(0, 0, a))
        m.box("t_trim", (6.65 * math.cos(a), 3 + 6.65 * math.sin(a), Z + 13.55), (0.24, 1.8, 0.16), rot=(0, 0, a))
        m.box("t_trim", (6.65 * math.cos(a), 3 + 6.65 * math.sin(a), Z + 11.88), (0.24, 1.8, 0.16), rot=(0, 0, a))
    m.cyl("t_trim", (0, 3, Z + 13.9), 7.0, 0.34, sides=28)
    _DOME(m, "t_roof_green", (0, 3, Z + 14.2), 6.6, 3.6, segs=28, rings=8)
    m.cyl("t_trim", (0, 3, Z + 17.6), 0.8, 0.5, sides=14)
    m.cyl("g_gold", (0, 3, Z + 18.1), 0.4, 0.7, sides=12, r1=0.03)
    grand_steps(m, 16.0, -11.75, 1.2, 7, "t_ashlar")


def police_outside(m):
    """The Police Station from the street (B1602): red brick over a stone street floor, sash windows, a stone porch
    with POLICE and blue lamps, and a flag. It was a gray slab with a blue stripe."""
    w, y0, y1, zf, zt = 36.0, -8.0, 14.0, 4.6, 12.0
    m.box("t_brick", (0, 3, (zf + zt) / 2), (w, 22.0, zt - zf))
    m.box("t_trim", (0, 3, zf - 0.02), (w + 0.7, 22.7, 0.32))
    for s in (-1, 1):                                                      # covers the edge of the lit ceiling
        m.box("t_trim", (s * (w / 2 + 0.12), 3, zf - 0.25), (0.24, 22.3, 0.34))
        m.box("t_trim", (0, 3 + s * 11.12, zf - 0.25), (w + 0.3, 0.24, 0.34))
    m.box("t_blue", (0, 3, zf + 0.36), (w + 0.2, 22.2, 0.3))
    n = 6                                                                  # grooved stone on the street floor
    for k in range(n):
        z = 0.35 + k * 0.7
        for s in (-1, 1):
            m.box("t_ashlar", (s * (w / 2 + 0.05), 3, z), (0.16, 22.2, 0.62))
        m.box("t_ashlar", (0, y1 + 0.05, z), (w + 0.2, 0.16, 0.62))
        gaps = [(-11.0, 1.8 + 0.6), (0.0, 8.6)] if z < 3.6 else []
        xa = -w / 2 - 0.1
        for gx, gw in gaps + [(w / 2 + 0.1, 0.0)]:
            m.box("t_ashlar", ((xa + gx - gw / 2) / 2, y0 - 0.05, z), (gx - gw / 2 - xa, 0.16, 0.62))
            xa = gx + gw / 2
    for x in (-15.8, -7.2, 7.2, 11.5, 15.8):
        tall_window(m, 'x', y0 - 0.12, -1, x, 1.15, 1.9, 2.1, bars=(2, 3))
    for f in range(2):
        z = zf + 1.35 + f * 3.4
        for k in range(9):
            tall_window(m, 'x', y0, -1, -15.8 + k * 3.95, z, 1.5, 1.9, bars=(2, 2))
            tall_window(m, 'x', y1, 1, -15.8 + k * 3.95, z, 1.5, 1.9, bars=(2, 2))
        for k in range(5):
            for s in (-1, 1):
                tall_window(m, 'y', s * w / 2, s, -5.4 + k * 4.2, z, 1.5, 1.9, bars=(2, 2))
    for k in range(5):
        for s in (-1, 1):
            tall_window(m, 'y', s * (w / 2 + 0.12), s, -5.4 + k * 4.2, 1.15, 1.9, 2.1, bars=(2, 3))
    for z, o, t in ((zt - 0.5, 0.3, 0.16), (zt + 0.1, 1.0, 0.3), (zt + 0.36, 1.5, 0.22)):
        m.box("t_trim", (0, 3, z), (w + o, 22 + o, t))
    m.box("t_brick", (0, 3, zt + 0.9), (w, 22.0, 0.9))
    m.box("t_trim", (0, 3, zt + 1.4), (w + 0.4, 22.4, 0.14))
    m.box("c_roof", (0, 3, zt + 1.42), (w - 1.0, 21.0, 0.16))
    wall_x(m, "t_pane", -8.05, -4.0, 4.0, 0.0, 3.6, 0.1, [(0.0, 2.4, 3.1)])
    # the porch: four square stone piers, its name in blue enamel, blue lamps on iron brackets
    for x in (-5.4, -2.6, 2.6, 5.4):
        m.box("t_ashlar", (x, -11.7, 2.05), (0.7, 0.7, 4.1))
        m.box("t_trim", (x, -11.7, 0.5), (0.86, 0.86, 0.3))
        m.box("t_trim", (x, -11.7, 3.98), (0.9, 0.9, 0.24))
    m.box("t_ashlar", (0, -10.05, 4.65), (12.2, 4.3, 1.1))
    m.box("t_trim", (0, -10.05, 5.28), (12.8, 4.9, 0.2))
    m.box("t_blue", (0, -12.24, 4.65), (6.4, 0.1, 0.86))
    text(m, "POLICE", 0, -12.3, 4.65, 0.6, "t_white", depth=0.04)
    for q in (-3.2, 0.0, 3.2):
        m.box("lamp_bulb", (q, -10.2, 4.08), (1.2, 0.3, 0.05))
    for x in (-5.4, 5.4):
        m.beam("t_iron", (x, -12.05, 3.1), (x, -12.5, 3.1), 0.05)
        m.cyl("t_iron", (x, -12.5, 2.55), 0.13, 0.06, sides=10)
        m.cyl("t_blue", (x, -12.5, 2.61), 0.17, 0.42, sides=12, r1=0.2)
        m.cyl("t_iron", (x, -12.5, 3.03), 0.24, 0.16, sides=10, r1=0.05)


@landmark("LmMuseum", "City Museum")
def lm_museum_in(m):
    m.box("t_ashlar", (0, 2, 0.9), (48, 34, 1.8))
    x0, x1, y0, y1 = hall(m, "LmMuseum", 42, 26, 1.8, 14.5, [(0.0, 4.0, 6.0)], outer="t_ashlar", inner="t_wall_butter",
                          floor="t_floor_check", ceil="t_ceiling", T=0.6, cy=4.0, top=0.5, base="c_concrete",
                          lamps=[(0, 2, 10.0), (-14, 4, 7.0), (14, 4, 7.0)])
    museum_outside(m)                                                      # B1602
    Z = 1.8
    for sx in (-1, 1):                                            # gallery walls with two arches each
        wall_y(m, "t_plaster_rose", sx * 8.0, y0, y1, Z, Z + 14.5, 0.4, [(-2.0, 3.0, 4.5), (10.0, 3.0, 4.5)])
    wall_x(m, "t_plaster", 12.5, -8.0, 8.0, Z, Z + 5.0, 0.3, [(0.0, 2.6, 3.0)])     # gift shop at the back
    tile_floor(m, x0, x1, y0, y1, Z + 0.02, step=1.8, grout="t_wood_old", dots="g_black")   # stone slabs, slate insets
    # warm the halls (Unity stills showed bare gray): dark wood skirting and a dado rail round the galleries, a
    # cornice under the ceiling and a lit lay-light over the dinosaur
    for wx in (x0 + 0.03, x1 - 0.03, -8.23, -7.77, 7.77, 8.23):
        # broken at the gallery doorways (B1073: the rail ran across them and walled the side galleries off)
        cuts = [] if abs(wx) > 9 else [(-2.0, 3.0), (10.0, 3.0)]
        a = y0 + 0.05
        for b, c in sorted([(cy - cw / 2, cy + cw / 2) for cy, cw in cuts]) + [(y1 - 0.05, None)]:
            if b - a > 0.05:
                m.box("t_wood_old", (wx, (a + b) / 2, Z + 0.15), (0.06, b - a, 0.3))
                m.box("t_wood_old", (wx, (a + b) / 2, Z + 1.0), (0.05, b - a, 0.06))
            a = c if c is not None else b
    for wx in (x0 + 0.15, x1 - 0.15):
        m.box("t_trim", (wx, (y0 + y1) / 2, Z + 14.2), (0.3, y1 - y0, 0.4))
    for wy in (y0 + 0.15, y1 - 0.15):
        m.box("t_trim", (0, wy, Z + 14.2), (x1 - x0, 0.3, 0.4))
    m.box("t_trim", (0, 4.0, Z + 14.38), (8.6, 6.6, 0.2))
    m.box("lamp_glass", (0, 4.0, Z + 14.3), (8.0, 6.0, 0.04))
    for k in range(1, 4):
        m.box("t_trim", (-4.0 + k * 2.0, 4.0, Z + 14.25), (0.08, 6.0, 0.08))
    # the great hall: a dinosaur skeleton on a plinth
    m.box("t_plaster", (0, 4.0, Z + 0.3), (10.0, 4.0, 0.6))
    m.box("t_wood_old", (0, 4.0, Z + 0.08), (10.2, 4.2, 0.16))
    bone = "g_cream"
    # B1281: the bones are round, tapered rods with knobbed joints (square beams read as sticks in Unity still
    # run 51701679494): a spine of disc vertebrae with tall spines, curved ribs, thick thighs and shins, and a tail
    # that thins to a point
    def joint(p, r):
        m.cyl(bone, (p[0], p[1], p[2] - r * 0.7), r * 0.7, r * 0.7, sides=10, r1=r)
        m.cyl(bone, (p[0], p[1], p[2]), r, r * 0.7, sides=10, r1=r * 0.7)
    spine = [(-7.2, 0.75), (-6.6, 1.15), (-5.8, 1.6), (-4.8, 2.0), (-3.0, 2.9), (-1.0, 3.6), (1.0, 3.9), (2.6, 4.3), (3.6, 5.2)]
    nseg = len(spine) - 1
    for k, ((ax_, az_), (bx_, bz_)) in enumerate(zip(spine, spine[1:])):
        ra, rb = 0.05 + 0.09 * k / nseg, 0.05 + 0.09 * (k + 1) / nseg
        rod(m, bone, (ax_, 4.0, Z + az_), (bx_, 4.0, Z + bz_), ra, rb, sides=10)
        nv = 3 if k < 3 else 4
        for q in range(nv):                                         # disc vertebrae with a spine on each
            f = (q + 0.5) / nv
            vx, vz = ax_ + (bx_ - ax_) * f, az_ + (bz_ - az_) * f
            dx, dz = bx_ - ax_, bz_ - az_
            ln = math.hypot(dx, dz)
            rr_ = ra + (rb - ra) * f
            rod(m, bone, (vx - dx / ln * 0.06, 4.0, Z + vz - dz / ln * 0.06), (vx + dx / ln * 0.06, 4.0, Z + vz + dz / ln * 0.06),
                rr_ * 1.45, rr_ * 1.45, sides=10)
            rod(m, bone, (vx, 4.0, Z + vz), (vx - 0.06, 4.0, Z + vz + 0.12 + rr_ * 2.2), rr_ * 0.45, rr_ * 0.15, sides=6)
    # the skull: a tapering snout and a deep cranium instead of a plain block (B760 realism)
    m.cyl(bone, (3.6, 4.0, Z + 5.45), 0.4, 1.55, sides=8, r1=0.2, rot=RY(90) @ Matrix.Scale(0.75, 4, Vector((0, 1, 0))))
    rod(m, bone, (3.45, 4.0, Z + 5.62), (4.25, 4.0, Z + 5.55), 0.33, 0.24, sides=12)      # cranium (B1281: round)
    for s_ in (-1, 1):
        m.box("g_black", (3.9, 4.0 + s_ * 0.31, Z + 5.38), (0.34, 0.02, 0.22))   # the openings behind the eye
    m.box("g_black", (4.6, 4.0, Z + 5.1), (0.9, 0.5, 0.15))
    for k in range(7):                                            # curved ribs
        x = -1.9 + k * 0.62
        top = Z + 3.45 + k * 0.08
        for s in (-1, 1):
            pts = [(x, 4.0 + s * 0.1, top), (x + 0.08, 4.0 + s * 0.85, top - 0.3), (x + 0.16, 4.0 + s * 1.0, top - 1.0),
                   (x + 0.22, 4.0 + s * 0.7, top - 1.6), (x + 0.26, 4.0 + s * 0.3, top - 1.85)]
            for (a_, b_), r_ in zip(zip(pts, pts[1:]), (0.05, 0.044, 0.036, 0.028)):
                rod(m, bone, a_, b_, r_, r_ * 0.85, sides=7)
    for x, legs in ((-1.0, ((-1.6, 4.0), (-0.6, 4.0))), (1.6, ((2.0, 3.0),))):
        for s in (-1, 1):
            hip, knee, ank = (x, 4.0 + s * 0.5, Z + 3.4), (x + 0.4, 4.0 + s * 0.6, Z + 1.6), (x - 0.1, 4.0 + s * 0.6, Z + 0.72)
            joint(hip, 0.2)
            rod(m, bone, hip, knee, 0.15, 0.1, sides=10)            # thigh
            joint(knee, 0.13)
            rod(m, bone, knee, ank, 0.09, 0.07, sides=10)           # shin
            joint(ank, 0.09)
    for sx in (-1, 1):
        rod(m, "t_iron", (sx * 1.0, 4.0, Z + 0.6), (sx * 1.0, 4.0, Z + 3.5), 0.03, 0.03, sides=8)
    m.box("t_plaster", (-6.3, 4.0, Z + 0.3), (2.6, 1.4, 0.6))               # the plinth runs on under the tail
    # the plinth's top is a dig bed of dusty rock with loose fossil pieces, and a bronze label on its front
    m.box("t_beachrock", (0, 4.0, Z + 0.62), (9.6, 3.6, 0.04))
    m.box("t_trim", (0, 4.0 - 2.02, Z + 0.55), (10.0, 0.04, 0.1))
    import random as _rm
    rq = _rm.Random(37)
    for q in range(14):
        m.box(rq.choice(("g_cream", "t_beachrock", "t_stone")), (rq.uniform(-4.5, 4.5), 4.0 + rq.uniform(-1.6, 1.6), Z + 0.67),
              (rq.uniform(0.12, 0.35), rq.uniform(0.08, 0.25), rq.uniform(0.05, 0.12)), rot=(0, 0, rq.uniform(0, 3.1)))
    m.box("g_gold", (0, 4.0 - 2.02, Z + 0.32), (3.2, 0.03, 0.3))
    text(m, "TYRANNOSAURUS REX", 0, 4.0 - 2.04, Z + 0.32, 0.1, "g_black", depth=0.01)
    m.box("t_wood_old", (-6.3, 4.0, Z + 0.08), (2.7, 1.5, 0.16))
    m.beam("t_iron", (-6.8, 4.0, Z + 0.6), (-6.8, 4.0, Z + 0.95), 0.04)
    for s in (-1, 1):                                                       # lower jaw (B1281: two round bones)
        rod(m, bone, (3.75, 4.0 + s * 0.2, Z + 5.15), (5.05, 4.0 + s * 0.12, Z + 4.95), 0.08, 0.05, sides=8)
    for q in range(6):
        m.box("t_white", (4.0 + q * 0.17, 4.0 - 0.2, Z + 5.05), (0.04, 0.04, 0.12))
        m.box("t_white", (4.0 + q * 0.17, 4.0 + 0.2, Z + 5.05), (0.04, 0.04, 0.12))
    m.box("g_black", (4.1, 4.0 - 0.31, Z + 5.55), (0.2, 0.02, 0.16))
    m.box("g_black", (4.1, 4.0 + 0.31, Z + 5.55), (0.2, 0.02, 0.16))
    for s in (-1, 1):                                                       # small fore limbs
        rod(m, bone, (2.4, 4.0 + s * 0.35, Z + 3.9), (2.9, 4.0 + s * 0.45, Z + 3.3), 0.05, 0.035, sides=8)
        rod(m, bone, (2.9, 4.0 + s * 0.45, Z + 3.3), (3.3, 4.0 + s * 0.45, Z + 3.5), 0.035, 0.015, sides=8)
        for x, _ in ((-1.0, 0), (1.6, 0)):                                  # toes on each foot
            fx = x - 0.1
            for t in (-0.18, 0.0, 0.18):
                rod(m, bone, (fx, 4.0 + s * 0.6, Z + 0.68), (fx + 0.45, 4.0 + s * 0.6 + t, Z + 0.66), 0.045, 0.012, sides=7)
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.cyl("g_gold", (sx * 5.6, 4.0 + sy * 2.5, Z), 0.04, 0.9, sides=6)
        m.beam("g_gold", (sx * 5.6, 1.5, Z + 0.88), (sx * 5.6, 6.5, Z + 0.88), 0.03)
    for sy in (-1, 1):
        m.beam("g_gold", (-5.6, 4.0 + sy * 2.5, Z + 0.88), (5.6, 4.0 + sy * 2.5, Z + 0.88), 0.03)
    for sx in (-1, 1):
        wx = sx * 7.78
        for k, py in enumerate((-6.0, 4.0)):                       # B1452: -4.0 ran 1 m into the y -2 arch
            m.box("t_wood_old", (wx, py, Z + 4.5), (0.06, 3.0, 4.2))
            m.box("t_stone", (wx - sx * 0.04, py, Z + 4.5), (0.03, 2.7, 3.9))
            # B1392: a fossil fish in relief: a curved spine, ribs, a skull and a fanned tail (it was five cream
            # blocks), and a bronze FOSSILS plate under it instead of a blank white one
            fx = wx - sx * 0.065
            for q in range(14):
                u = -1.0 + q * 0.15
                fz = Z + 4.5 + 0.18 * math.sin(u * 1.6)
                m.box("g_cream", (fx, py + u, fz), (0.025, 0.16, 0.05), rot=(0.25 * math.cos(u * 1.6), 0, 0))
                if 1 < q < 12:
                    rl = 0.55 * (1 - abs(q - 6) / 7.0)
                    for e in (-1, 1):
                        m.box("g_cream", (fx, py + u - 0.05, fz + e * rl / 2), (0.02, 0.025, rl), rot=(e * 0.35, 0, 0))
            m.box("g_cream", (fx, py + 1.2, Z + 4.5 + 0.12), (0.03, 0.42, 0.34), rot=(0.2, 0, 0))   # skull
            m.box("t_stone", (fx - sx * 0.01, py + 1.3, Z + 4.55), (0.02, 0.07, 0.07))          # eye socket
            for e in (-1, 1):                                                                   # tail fan
                m.box("g_cream", (fx, py - 1.25, Z + 4.5 + e * 0.18), (0.022, 0.4, 0.06), rot=(e * 0.6, 0, 0))
            m.box("g_gold", (wx - sx * 0.05, py, Z + 2.1), (0.02, 1.6, 0.3))
            text_yaw(m, "FOSSILS", wx - sx * 0.07, py, Z + 2.1, 0.2, "g_black", yaw=math.radians(-90 * sx), depth=0.01)
        m.box("g_black", (wx, 0.0, Z + 8.5), (0.05, 7.0, 0.9))              # timeline board
        for q in range(7):
            m.box(("t_red", "g_orange", "g_gold", "t_green", "t_blue", "t_white", "t_red")[q], (wx - sx * 0.04, -3.0 + q * 1.0, Z + 8.5), (0.02, 0.9, 0.12))
    benches(m, -2.2, -4.0, Z, 2, gap=4.4)
    # left gallery: paintings in gold frames, rope posts
    # B1452 (user's photo: a painting hung across a gallery arch): the inner wall's paintings sit between its
    # arches (at y -2 and 10, each 3 m wide), never in them
    for sx, wx, ys in ((1, x0, (-6.0, -1.0, 4.0, 9.0)), (-1, -8.2, (-6.2, 2.0, 6.0, 14.6))):
        for k, py_ in enumerate(ys):
            painting(m, wx, py_, Z + 2.6, 2.4, 1.7, axis='y', sgn=sx, seed=60 + k * 2 + (sx > 0))
            m.box("t_white", (wx + sx * 0.06, py_ + 1.6, Z + 1.6), (0.01, 0.25, 0.18))
    for k in range(5):
        m.cyl("g_gold", (x0 + 1.4, -8.0 + k * 4.5, Z), 0.05, 0.9, sides=6)
    m.box("t_red", (x0 + 1.4, 1.0, Z + 0.8), (0.04, 18.0, 0.05))
    benches(m, -14.5, -2.0, Z, 3, gap=5.0, axis='y')
    # right gallery: statues, vases in glass cases and a gilded sarcophagus
    for k in range(3):
        y = -5.0 + k * 6.0
        m.box("t_stone", (14.5, y, Z + 0.6), (1.0, 1.0, 1.2))
        m.cyl("t_white", (14.5, y, Z + 1.2), 0.28, 1.4, sides=10, r1=0.2)
        m.cyl("t_white", (14.5, y, Z + 2.6), 0.18, 0.35, sides=10)
    for k in range(3):
        y = -2.0 + k * 6.0
        m.box("t_wood", (x1 - 1.0, y, Z + 0.45), (1.2, 2.4, 0.9))
        m.box("t_glass", (x1 - 1.0, y, Z + 1.35), (1.1, 2.3, 0.9))
        for q in range(3):
            m.cyl("g_clay", (x1 - 1.0, y - 0.7 + q * 0.7, Z + 0.9), 0.16, 0.5, sides=10, r1=0.1)
    m.box("g_gold", (11.0, 11.0, Z + 0.5), (1.0, 2.4, 1.0))
    m.box("t_blue", (11.0, 10.0, Z + 1.03), (0.8, 0.6, 0.06))
    for k, y in enumerate((-7.5, 9.5)):                           # two suits of armor on plinths
        ax = 10.0
        m.box("t_stone", (ax, y, Z + 0.2), (0.9, 0.9, 0.4))
        for s in (-1, 1):
            m.cyl("t_iron", (ax + s * 0.13, y, Z + 0.4), 0.08, 0.85, sides=8)
            m.cyl("t_iron", (ax + s * 0.32, y, Z + 1.3), 0.06, 0.6, sides=8)
        m.cyl("t_iron", (ax, y, Z + 1.25), 0.24, 0.65, sides=10, r1=0.2)
        m.cyl("t_iron", (ax, y, Z + 1.9), 0.13, 0.3, sides=10, r1=0.11)
        m.cyl("t_iron", (ax, y, Z + 2.2), 0.11, 0.08, sides=10, r1=0.02)
        m.beam("t_iron", (ax + 0.45, y, Z + 0.4), (ax + 0.45, y, Z + 2.4), 0.03)
    # the great hall: an info stand by the dinosaur, banners, and a big globe
    m.box("g_black", (-3.5, -3.0, Z + 0.6), (1.4, 0.1, 1.2), rot=(math.radians(-20), 0, 0))
    m.box("t_sign", (-3.5, -3.06, Z + 0.6), (1.2, 0.02, 0.9), rot=(math.radians(-20), 0, 0))
    for s, mt in ((-1, "t_red"), (1, "t_blue")):
        m.box(mt, (s * 5.0, y1 - 0.08, Z + 8.0), (2.0, 0.04, 5.0))
        m.box("g_gold", (s * 5.0, y1 - 0.1, Z + 10.6), (2.2, 0.05, 0.12))
        # B1392: a gilt border, a cream ammonite emblem and a gold fringe on each banner (they were plain sheets)
        for e in (-1, 1):
            m.box("g_gold", (s * 5.0 + e * 0.88, y1 - 0.105, Z + 8.0), (0.06, 0.01, 4.7))
        m.box("g_gold", (s * 5.0, y1 - 0.105, Z + 5.75), (1.82, 0.01, 0.06))
        for q in range(9):
            r_ = 0.62 * (0.82 ** q)
            a_ = q * 0.75
            m.cyl("g_cream" if q % 2 == 0 else mt, (s * 5.0 + 0.12 * math.cos(a_) * (1 - 0.82 ** q),
                  y1 - 0.11 - 0.003 * q, Z + 8.6 + 0.12 * math.sin(a_) * (1 - 0.82 ** q)), r_, 0.004, sides=24, rot=RXq(90))
        for q in range(14):
            m.box("g_gold", (s * 5.0 - 0.91 + q * 0.14, y1 - 0.1, Z + 5.38), (0.04, 0.02, 0.28))
    # B1392 / B1452: a smooth globe wearing an antique map (it was stacked rings with green boxes), a brass
    # meridian and a three-legged oak stand
    GX, GY, GZ, GR = -5.0, 9.0, Z + 1.75, 0.7
    art_globe(m, (GX, GY, GZ), GR)
    for q in range(36):                                                         # brass meridian ring
        a_ = 2 * math.pi * q / 36
        m.box("g_gold", (GX, GY + (GR + 0.05) * math.cos(a_), GZ + (GR + 0.05) * math.sin(a_)), (0.03, 0.13, 0.03),
              rot=(a_ + math.pi / 2, 0, 0))
    m.cyl("g_gold", (GX, GY, GZ - GR - 0.15), 0.05, 0.12, sides=10)
    m.cyl("t_wood", (GX, GY, Z + 0.6), 0.12, 0.35, sides=10)
    for q in range(3):
        a_ = 2 * math.pi * q / 3
        m.beam("t_wood", (GX, GY, Z + 0.62), (GX + 0.5 * math.cos(a_), GY + 0.5 * math.sin(a_), Z), 0.06)
    # gift shop, with its name over the door
    m.box("t_wood_old", (0, 12.33, Z + 3.75), (3.6, 0.06, 0.7))
    text(m, "GIFT SHOP", 0, 12.29, Z + 3.75, 0.42, "g_gold", depth=0.02)
    shelves(m, -4.0, y1 - 0.3, Z, w=4.0, h=2.2, axis='x', seed=211)
    shelves(m, 4.0, y1 - 0.3, Z, w=4.0, h=2.2, axis='x', seed=212)
    desk(m, 5.0, 14.0, Z, w=2.4, d=0.7, h=1.0, mat="t_wood", top="t_wood")
    for x in (0, -14, 14):
        pendant(m, x, 2 if x == 0 else 4, Z + 14.5, drop=4.0, shade="g_gold")
    return 48, 38, 21.3


@landmark("LmLibrary", "Public Library")
def lm_library_in(m):
    m.box("t_ashlar", (0, 3, 0.6), (41, 25, 1.2))
    x0, x1, y0, y1 = hall(m, "LmLibrary", 40, 24, 1.2, 10.4, [(0.0, 3.0, 4.6)], outer="t_brick", inner="t_wall_sage",
                          floor="t_wood", ceil="t_ceiling", T=0.5, cy=3.0, top=0.3, base="t_ashlar",
                          lamps=[(0, 0, 7.0), (-12, 6, 6.0), (12, 6, 6.0)])
    library_outside(m)                                                     # B1602
    m.box("t_ashlar", (0, -10.6, 0.6), (22, 2.3, 1.2))                      # the porch floor, level with the doors (B1073)
    Z = 1.2
    desk(m, 0.0, -4.5, Z, w=5.0, d=1.0, h=1.05, mat="t_wood", top="t_wood", screens=2)   # circulation desk
    m.box("t_wood_old", (0.0, -5.02, Z + 0.06), (5.0, 0.04, 0.12))      # its front: a dark kick (B1469: g_black read as a gap), raised panels, a rail
    for q in range(4):
        px = -1.875 + q * 1.25
        m.box("t_wood", (px, -5.03, Z + 0.58), (1.0, 0.06, 0.72))
        for dz in (0.24, 0.92):                                    # B1290: dark moulded frames so the panels read
            m.box("t_wood_old", (px, -5.065, Z + dz), (1.04, 0.02, 0.05))
        for e in (-1, 1):
            m.box("t_wood_old", (px + e * 0.495, -5.065, Z + 0.58), (0.05, 0.02, 0.63))
    m.box("t_trim", (0.0, -5.04, Z + 1.0), (5.1, 0.06, 0.07))
    m.box("g_gold", (0.0, -5.07, Z + 0.58), (1.1, 0.02, 0.26))
    text(m, "LOANS", 0.0, -5.09, Z + 0.58, 0.14, "g_black", depth=0.01)
    for k in range(3):                                            # long reading tables with green lamps
        y = -0.5 + k * 3.6
        table(m, 0.0, y, Z, w=6.0, d=1.4, top="t_wood", legs="t_wood")
        for q in range(4):
            x = -2.25 + q * 1.5
            m.cyl("g_gold", (x, y, Z + 0.75), 0.04, 0.35, sides=6)
            m.box("t_green", (x, y, Z + 1.12), (0.45, 0.2, 0.1))
            for s in (-1, 1):
                chair(m, x, y + s * 1.05, Z, rot=math.pi if s < 0 else 0.0)
    for sx in (-1, 1):                                            # rows of book stacks on both sides
        for k in range(4):
            x = sx * (7.5 + k * 2.6)
            for face in (-0.24, 0.24):
                shelves(m, x + face, 3.5, Z, w=9.0, h=2.3, axis='y', seed=220 + k * 3 + sx + (face > 0), n=5, plain=True)
        for k in range(4):                                        # tall wall cases on the side walls
            shelves(m, sx * (x1 - 0.25), -6.0 + k * 4.2, Z, w=3.8, h=3.0, axis='y', seed=240 + k + sx, n=6, plain=True)
    for k in range(6):
        shelves(m, -10.0 + k * 4.0, y1 - 0.25, Z, w=3.8, h=3.0, axis='x', seed=250 + k, n=6, plain=True)
    rug(m, -12.0, -6.0, Z, 5.0, 3.6, "t_blue", "g_gold")                  # children's corner
    runner(m, 0.0, -6.95, Z, 2.6, 3.0, field="t_green")                  # a green runner from the doors to the desk
    for k in range(4):
        m.cyl(("t_red", "g_orange", "t_green", "t_blue")[k], (-13.5 + k, -6.0 + (k % 2) * 0.8, Z), 0.4, 0.4, sides=10, r1=0.25)
    m.cyl("t_wood", (12.0, -6.0, Z), 0.3, 0.9, sides=8)                   # a globe on a stand
    art_globe(m, (12.0, -6.0, Z + 1.32), 0.43)                              # B1452: a mapped globe
    m.box("t_wood", (8.0, -7.0, Z + 0.6), (1.6, 0.6, 1.2))                # card catalog
    for i in range(6):
        for j in range(3):
            m.box("g_gold", (7.4 + i * 0.24, -7.31, Z + 0.4 + j * 0.35), (0.1, 0.02, 0.04))
    for x in (0, -12, 12):
        pendant(m, x, 0 if x == 0 else 6, Z + 10.4, drop=3.0, shade="t_green")
    # realism pass: subject signs over the stacks, rolling ladders, armchairs, a newspaper rack and a wall clock
    subj = ("FICTION", "HISTORY", "SCIENCE", "TRAVEL", "POETRY", "ART", "NATURE", "HORSES")
    for i, (sx, k) in enumerate([(s, k) for s in (-1, 1) for k in range(4)]):
        x = sx * (7.5 + k * 2.6)
        m.box("t_wood", (x, 3.5 - 4.6, Z + 2.7), (0.6, 0.06, 0.4))
        text(m, subj[i], x, 3.5 - 4.64, Z + 2.7, 0.14, "g_gold", depth=0.01)
    for sx in (-1, 1):
        for k in (0, 2):
            lx = sx * (x1 - 0.75)
            for s in (-0.25, 0.25):
                m.beam("t_wood", (lx, -6.0 + k * 4.2 + s, Z), (sx * (x1 - 0.3), -6.0 + k * 4.2 + s, Z + 3.1), 0.05)
            for q in range(6):
                f = (q + 0.5) / 6
                m.box("t_wood", (lx + sx * 0.45 * f, -6.0 + k * 4.2, Z + 3.1 * f), (0.05, 0.5, 0.04))
        sofa(m, sx * 15.0, 10.5, Z, rot=0.0, w=1.2, mat="g_leather")
    m.box("t_wood", (-3.0, y1 - 1.2, Z + 0.7), (1.2, 0.4, 1.4))                 # newspaper rack
    for q in range(4):
        m.box("t_white", (-3.0, y1 - 1.42, Z + 0.4 + q * 0.3), (1.0, 0.02, 0.26), rot=(math.radians(-15), 0, 0))
    # the tall walls over the stacks: arched windows of daylight along the back and both sides, plaster pilasters,
    # a wood cornice, and "PUBLIC LIBRARY" in gold over the clock
    for wx in (-15.0, -9.0, 9.0, 15.0):
        m.box("t_trim", (wx, y1 - 0.04, Z + 6.2), (2.2, 0.04, 3.6))
        m.box("lamp_glass", (wx, y1 - 0.07, Z + 6.2), (1.9, 0.03, 3.3))
        m.cyl("t_trim", (wx, y1 - 0.04, Z + 8.0), 1.1, 0.04, sides=16, rot=RXq(90))
        m.cyl("lamp_glass", (wx, y1 - 0.07, Z + 8.0), 0.95, 0.03, sides=16, rot=RXq(90))
        m.box("t_trim", (wx, y1 - 0.09, Z + 6.6), (0.06, 0.03, 4.4))
        m.box("t_trim", (wx, y1 - 0.09, Z + 6.2), (1.9, 0.03, 0.06))
    for sx in (-1, 1):
        for wy in (-3.0, 3.0, 9.0):
            m.box("t_trim", (sx * (x1 - 0.04), wy, Z + 6.6), (0.04, 2.2, 4.4))
            m.box("lamp_glass", (sx * (x1 - 0.07), wy, Z + 6.6), (0.03, 1.9, 4.1))
            m.box("t_trim", (sx * (x1 - 0.09), wy, Z + 6.6), (0.03, 0.06, 4.1))
        for py in (-6.0, 0.0, 6.0, 12.0):
            m.box("t_plaster", (sx * (x1 - 0.15), py, Z + 6.9), (0.3, 0.6, 7.0))
        m.box("t_wood", (sx * (x1 - 0.2), (y0 + y1) / 2, Z + 10.1), (0.4, y1 - y0, 0.5))
    for wy in (y0 + 0.2, y1 - 0.2):
        m.box("t_wood", (0, wy, Z + 10.1), (x1 - x0, 0.4, 0.5))
    m.box("t_wood_old", (0, y1 - 0.05, Z + 8.0), (9.0, 0.05, 1.0))
    text(m, "PUBLIC LIBRARY", 0, y1 - 0.09, Z + 8.0, 0.62, "g_gold", depth=0.02)
    m.cyl("t_white", (0, y1 - 0.06, Z + 6.0), 0.6, 0.04, sides=20, rot=RXq(90))
    m.box("g_black", (0, y1 - 0.09, Z + 6.1), (0.04, 0.02, 0.45))
    # B1290: the reading-room clock gets a dark rim and twelve hour marks (its hands stood on a
    # blank disc in Unity still run 51701679494)
    m.cyl("t_wood_old", (0, y1 - 0.04, Z + 6.0), 0.66, 0.03, sides=24, rot=RXq(90))
    for q in range(12):
        a_ = q * math.pi / 6
        m.box("g_black", (0.5 * math.sin(a_), y1 - 0.095, Z + 6.0 + 0.5 * math.cos(a_)), (0.03, 0.01, 0.1 if q % 3 else 0.16),
              rot=(0, -a_, 0))
    m.cyl("g_black", (0, y1 - 0.1, Z + 6.0), 0.04, 0.02, sides=10, rot=RXq(90))
    m.box("g_black", (0.15, y1 - 0.09, Z + 6.0), (0.32, 0.02, 0.04))
    m.box("t_blue", (0, -4.0, Z + 3.6), (3.0, 0.05, 0.5))
    text(m, "QUIET PLEASE", 0, -4.04, Z + 3.6, 0.2, "t_white", depth=0.01)
    m.beam("t_iron", (0, -4.0, Z + 3.85), (0, -4.0, Z + 10.4), 0.02)
    # second pass: a coffered ceiling with gilt bosses over the reading room (the Unity ceiling was flat)
    coffers(m, x0 + 0.5, x1 - 0.5, y0 + 0.5, y1 - 0.5, Z + 10.4, step=3.8, depth=0.5, boss="g_gold")
    return 41, 32, 17.8


ROSE_Z, ROSE_R = 13.4, 2.7          # the cathedral's rose window: centre height and radius (B1267)


def cathedral_glass(m):
    """B1267 (Unity stills: a checkerboard of flat colour squares and a dark rose half hidden by the vault): medieval
    glass drawn unlit so it reads as lit from outside. Each lancet has a deep blue field in lead cames, a ruby and gold
    border, three round medallions and a pointed head; the rose is a wheel of twelve petals in stone tracery."""
    lit = {"b": "t_litglass_blue", "r": "t_litglass_red", "g": "t_litglass_gold", "n": "t_litglass_green",
           "p": "t_litglass_pale"}
    WY = [-6, 1, 8, 22]
    for y in WY:
        for sx in (-1, 1):
            x = sx * 9.1
            m.box("g_black", (sx * 9.13, y, 10.0), (0.02, 2.1, 8.0))       # lead between the panes
            for r in range(16):                                    # field: 0.44 m panes on a 0.5 m pitch
                for c in range(4):
                    edge = c in (0, 3) or r == 0
                    k = ("g" if r % 4 == 0 else "r") if edge else ("b" if (r * 7 + c * 3 + y) % 6 else "n")
                    m.box(lit[k], (x, y - 0.75 + c * 0.5, 6.25 + r * 0.5), (0.03, 0.44, 0.44))
            for i, zc in enumerate((7.6, 10.1, 12.6)):            # medallions: a gold ring, a scene in red and green
                rot = RY(90 * -sx)
                m.cyl(lit["g"], (sx * 9.08, y, zc), 0.78, 0.02, sides=20, rot=rot)
                m.cyl(lit["r" if i % 2 == 0 else "n"], (sx * 9.06, y, zc), 0.64, 0.02, sides=20, rot=rot)
                m.cyl(lit["g"], (sx * 9.04, y, zc + 0.14), 0.26, 0.02, sides=14, rot=rot)   # a halo over a pale face
                m.cyl(lit["p"], (sx * 9.03, y, zc + 0.12), 0.16, 0.02, sides=12, rot=rot)
                m.box(lit["b" if i % 2 == 0 else "r"], (sx * 9.035, y, zc - 0.25), (0.01, 0.34, 0.42))   # a robe
            # the pointed head: an equilateral arch from z 14.0, the liner courses step in round it
            for j in range(12):
                h0, h1 = 14.0 + j * 0.15, 14.0 + (j + 1) * 0.15
                hh = (h0 + h1) / 2 - 14.0
                half = -1.05 + math.sqrt(2.1 ** 2 - hh * hh)
                if half <= 0.04:
                    half = 0.0
                if half > 0.0:
                    m.box("g_black", (sx * 9.13, y, (h0 + h1) / 2), (0.02, 2 * half, 0.15))
                    for c in range(max(1, int(2 * half / 0.5 + 0.5))):
                        n = max(1, int(2 * half / 0.5 + 0.5))
                        wpane = 2 * half / n
                        m.box(lit["g" if j > 8 else ("r" if c in (0, n - 1) else "b")],
                              (x, y - half + wpane * (c + 0.5), (h0 + h1) / 2), (0.03, wpane - 0.06, 0.12))
    # the liner courses round the heads (the plain liner above z 14 is cut away for them in lm_cathedral_in)
    # the rose: dark backing, twelve petals and an inner ring of lit glass, stone spokes and rings over them
    Y = -15.12
    rx = RXq(90)
    m.cyl("g_black", (0, Y - 0.02, ROSE_Z), ROSE_R, 0.02, sides=32, rot=rx)
    for k in range(12):
        a = 2 * math.pi * k / 12
        cx, cz = math.cos(a) * 1.85, ROSE_Z + math.sin(a) * 1.85
        m.cyl(lit["b" if k % 2 else "r"], (cx, Y - 0.005, cz), 0.62, 0.02, sides=14, rot=rx)
        m.cyl(lit["g"], (cx, Y + 0.0, cz), 0.22, 0.02, sides=10, rot=rx)
        a2 = a + math.pi / 12
        m.cyl(lit["n" if k % 3 == 0 else "b"], (math.cos(a2) * 2.35, Y - 0.005, ROSE_Z + math.sin(a2) * 2.35), 0.24, 0.02, sides=10, rot=rx)
        ci, ciz = math.cos(a) * 0.85, ROSE_Z + math.sin(a) * 0.85
        m.cyl(lit["r" if k % 2 == 0 else "g"], (ci, Y - 0.005, ciz), 0.3, 0.02, sides=10, rot=rx)
    m.cyl(lit["g"], (0, Y, ROSE_Z), 0.45, 0.02, sides=16, rot=rx)
    m.cyl(lit["p"], (0, Y + 0.005, ROSE_Z), 0.2, 0.02, sides=12, rot=rx)
    S = "t_plaster_ochre"                                          # sandstone tracery like the vault ribs
    for rr, t in ((ROSE_R + 0.05, 0.22), (1.25, 0.12), (0.5, 0.09)):
        for k in range(32 if rr > 2 else 20):
            n = 32 if rr > 2 else 20
            a0, a1 = 2 * math.pi * k / n, 2 * math.pi * (k + 1) / n
            m.beam(S, (math.cos(a0) * rr, Y + 0.05, ROSE_Z + math.sin(a0) * rr),
                   (math.cos(a1) * rr, Y + 0.05, ROSE_Z + math.sin(a1) * rr), t)
    for k in range(12):
        a = 2 * math.pi * k / 12 + math.pi / 12
        m.beam(S, (math.cos(a) * 0.5, Y + 0.05, ROSE_Z + math.sin(a) * 0.5),
               (math.cos(a) * ROSE_R, Y + 0.05, ROSE_Z + math.sin(a) * ROSE_R), 0.1)
    m.box("t_trim", (0, -15.1, ROSE_Z - ROSE_R - 0.3), (7.0, 0.16, 0.2))  # a string course under the wheel
    for sx in (-1, 1):                                             # the nave walls' cut ends at the crossing, plastered
        for yy in (9.98, 10.02, 21.98, 22.02):
            m.box("t_plaster", (sx * 9.6, yy, 8.0), (0.84, 0.04, 16.0))
        for yc in (10.4, 21.6):                                    # the transept walls' ends facing the nave (raw stone in
            m.box("t_plaster", (sx * 9.98, yc, 8.0), (0.04, 0.84, 16.0))   # Unity run 51704672532)


@landmark("LmCathedral", "St. Mary's Cathedral")
def lm_cathedral_in(m):
    S, T = "t_ashlar", 0.8
    # nave (x -10..10, y -16..28, 18 high) crossed by the transept (x -20..20, y 10..22, 16 high); walls only, so you
    # walk in through the west door under the rose window
    m.box("t_plaster", (0, 6, 0.005), (18.4, 42.4, 0.01))               # worn stone flags, not a checkerboard
    m.box("t_plaster", (0, 16, 0.005), (38.4, 10.4, 0.01))
    tile_floor(m, -9.2, 9.2, -15.2, 27.2, 0.02, step=1.4)
    for sx in (-1, 1):
        tile_floor(m, min(sx * 9.2, sx * 19.2), max(sx * 9.2, sx * 19.2), 10.8, 21.2, 0.02, step=1.4)
    wall_x(m, S, -16 + T / 2, -10, 10, 0.0, 18.0, T, [(0.0, 3.2, 6.0)])
    wall_x(m, S, 28 - T / 2, -10, 10, 0.0, 18.0, T)
    for sx in (-1, 1):
        wall_y(m, S, sx * (10 - T / 2), -16 + T, 10.0, 0.0, 18.0, T)
        wall_y(m, S, sx * (10 - T / 2), 22.0, 28 - T, 0.0, 18.0, T)
        wall_y(m, S, sx * (10 - T / 2), 10.0, 22.0, 16.0, 18.0, T)
        wall_y(m, S, sx * (20 - T / 2), 10.0, 22.0, 0.0, 16.0, T)
        wall_x(m, S, 10 + T / 2, min(sx * 10, sx * 20 - sx * T), max(sx * 10, sx * 20 - sx * T), 0.0, 16.0, T)
        wall_x(m, S, 22 - T / 2, min(sx * 10, sx * 20 - sx * T), max(sx * 10, sx * 20 - sx * T), 0.0, 16.0, T)
        m.box("t_plaster", (sx * 15, 16, 15.8), (10.4, 12.0, 0.4))         # transept ceilings
    m.box("t_plaster", (0, 6, 17.8), (20.0, 44.0, 0.4))                   # nave ceiling
    _P(m, "t_roof_slate", (0, 6, 18), 21, 45, 9, along="y")
    _P(m, "t_roof_slate", (0, 16, 16), 41, 12.6, 7)
    for sx in (-1, 1):
        x = sx * 8
        m.box(S, (x, -17, 15), (8, 8, 30))
        m.box(S, (x, -17, 30.3), (9, 9, 0.6))
        m.cyl("t_roof_slate", (x, -17, 30.6), 5.4, 16.0, sides=8, r1=0.1)
        m.cyl("t_iron", (x, -17, 46.4), 0.08, 2.5, sides=6)
    m.cyl("t_glass", (0, -16.05, ROSE_Z), ROSE_R, 0.12, sides=24, rot=RXq(90))   # the rose window outside (B1267: lowered
    # under the vault, so the whole wheel shows from the nave; inside it is lit glass in stone tracery, below)
    wall_x(m, S, -16.5, -4.0, 4.0, 0.0, 11.0, 1.2, [(0.0, 3.2, 6.0)])     # the west porch with the open door
    for k in range(5):                                             # lancet windows down the nave, buttresses between
        y = -6 + 7 * k
        for sx in (-1, 1):
            if k == 3:
                continue
            m.box("t_glass", (sx * 9.15, y, 10), (0.05, 2.0, 8.0))
    cathedral_outside(m)                                                   # B1604
    # inside: pews down both sides of a red aisle, the altar up three steps, candles, a pulpit, organ pipes, lamps
    runner(m, 0, 3.0, 0.0, 2.6, 30.0, field="t_red", border="t_wood_old", motif=False)   # B1274: a bordered aisle runner
    # B1463 (Unity stills: plain plank boxes, no sit points): real pews facing the altar, with panelled backs, top
    # rails, shaped ends, a front lip and a sit point every seat (B1444)
    for sx in (-1, 1):
        pews(m, min(sx * 1.4, sx * 7.8), max(sx * 1.4, sx * 7.8), -10.0, 10, 0.0, step=1.9, mat="t_wood", trim="t_wood_old")
    for k in range(3):
        m.box(S, (0, 23.0 + k * 0.4, 0.15 + k * 0.15), (12.0 - k * 1.2, 4.6 - k * 0.8, 0.3 + k * 0.3))
    m.box("t_white", (0, 25.0, 1.4), (4.0, 1.4, 1.0))                     # the altar with a cloth
    m.box("g_gold", (0, 25.0, 1.95), (0.08, 0.08, 0.7))
    m.box("g_gold", (0, 25.0, 2.15), (0.45, 0.08, 0.08))
    for x in (-1.6, -0.8, 0.8, 1.6):
        m.cyl("t_white", (x, 25.0, 1.9), 0.05, 0.4, sides=6)
        m.cyl("lamp_bulb", (x, 25.0, 2.3), 0.03, 0.06, sides=6)
    m.cyl("t_wood", (-5.5, 20.0, 0.0), 0.7, 1.6, sides=10)                # pulpit
    m.cyl("t_wood", (-5.5, 20.0, 1.6), 0.9, 0.3, sides=10)
    for k in range(14):                                            # organ pipes in the north transept
        m.cyl("g_gold", (-18.6, 12.5 + k * 0.55, 0.0), 0.18, 3.0 + 2.5 * math.sin(math.pi * k / 13), sides=8)
    m.box("t_wood", (-17.5, 16.0, 0.6), (1.2, 3.0, 1.2))
    for k in range(12):                                            # candle stand in the south transept
        m.cyl("t_white", (16.0 + (k % 6) * 0.3, 14.0 + (k // 6) * 0.3, 1.0), 0.03, 0.2, sides=6)
    m.box("t_iron", (16.75, 14.15, 0.5), (2.0, 0.8, 1.0))
    benches(m, 12.5, 19.0, 0.0, 2, gap=3.0)
    for y in (-4.0, 8.0, 16.0):
        pendant(m, 0, y, 17.6, drop=7.0, shade="g_gold")
        for k in range(12):                                       # a ring of candle bulbs on each chandelier
            a = 2 * math.pi * k / 12
            m.cyl("lamp_bulb", (math.cos(a) * 1.4, y + math.sin(a) * 1.4, 10.0), 0.07, 0.2, sides=6)
            m.beam("g_gold", (0, y, 10.35), (math.cos(a) * 1.4, y + math.sin(a) * 1.4, 10.0), 0.03)
        m.cyl("g_gold", (0, y, 9.95), 1.45, 0.06, sides=24)
    # realism pass: stained glass in the lancets and the rose window, saints in niches, a stone font
    cathedral_glass(m)                                             # B1267: lit stained glass, pointed heads, the rose
    for sx in (-1, 1):
        for y in (1.0, 8.0):                                     # under two nave windows (16.5 hung in the open transept, B1551)
            # a carved saint on a corbel. The sandstone lining (B1466) had buried the old figures at 9.4 m out; the wall
            # now starts at 9.1 m, so the corbel is let into it and the figure stands clear in front.
            x = sx * 8.72
            m.box("t_plaster", (sx * 8.8, y, 3.05), (0.74, 0.8, 0.2))
            m.box("t_plaster", (sx * 8.9, y, 2.86), (0.54, 0.6, 0.2))
            m.box("t_plaster", (sx * 8.98, y, 2.68), (0.38, 0.4, 0.2))
            m.lathe("t_plaster", [((x, y, 3.15 + z), r) for z, r in ((0.0, 0.25), (0.12, 0.23), (0.55, 0.19), (0.95, 0.17), (1.2, 0.2), (1.32, 0.18),
                                                                     (1.38, 0.08), (1.44, 0.07), (1.5, 0.105), (1.6, 0.115), (1.7, 0.08), (1.74, 0.02))],
                    sides=14, jitter=0.02)
            for sy in (-1, 1):                                                    # arms folded to the breast
                m.beam("t_plaster", (x, y + sy * 0.2, 4.36), (x - sx * 0.13, y + sy * 0.19, 4.08), 0.09)
                m.beam("t_plaster", (x - sx * 0.13, y + sy * 0.19, 4.08), (x - sx * 0.23, y + sy * 0.03, 4.24), 0.075)
    m.cyl("t_stone", (2.6, -11.6, 0.0), 0.35, 0.9, sides=10)            # the font, clear of the south tower pier
    m.cyl("t_stone", (2.6, -11.6, 0.9), 0.7, 0.25, sides=14, r1=0.75)
    m.cyl("t_water", (2.6, -11.6, 1.16), 0.62, 0.02, sides=14)
    # dressed stone inside (Unity stills showed rough fieldstone): plaster ashlar liners with string courses, the
    # lancets left open, and stone shafts rising between them
    L = "t_ashlar"                                                       # B1466: cut sandstone courses, not flat plaster
    WY = [-6, 1, 8, 22]
    for sx in (-1, 1):
        xi = sx * 9.17
        for (ya, yb) in ((-15.18, 10.0), (22.0, 27.18)):
            m.box(L, (xi, (ya + yb) / 2, 3.0), (0.04, yb - ya, 6.0))
            m.box(L, (xi, (ya + yb) / 2, 16.7), (0.04, yb - ya, 1.8))
            for j in range(12):                                    # B1267: courses stepping round the pointed heads
                h0 = 14.0 + j * 0.15
                hh = h0 + 0.075 - 14.0
                half = max(0.0, -1.05 + math.sqrt(2.1 ** 2 - hh * hh))
                half = half if half > 0.04 else 0.0
                cuts = [ya] + sum([[w - half, w + half] for w in WY if ya < w < yb and half > 0], []) + [yb]
                for i in range(0, len(cuts), 2):
                    if cuts[i + 1] - cuts[i] > 0.02:
                        m.box(L, (xi, (cuts[i] + cuts[i + 1]) / 2, h0 + 0.075), (0.04, cuts[i + 1] - cuts[i], 0.15))
            cuts = [ya] + sum([[w - 1.05, w + 1.05] for w in WY if ya < w < yb], []) + [yb]
            for i in range(0, len(cuts), 2):
                if cuts[i + 1] - cuts[i] > 0.05:
                    m.box(L, (xi, (cuts[i] + cuts[i + 1]) / 2, 10.0), (0.04, cuts[i + 1] - cuts[i], 8.0))
            for z in (6.0, 14.0):
                m.box("t_trim", (sx * 9.12, (ya + yb) / 2, z), (0.12, yb - ya, 0.18))
        for w in (-9.5, -2.5, 4.5, 25.0):
            m.box("t_trim", (sx * 9.0, w, 8.8), (0.35, 0.5, 17.6))
        m.box(L, (sx * 19.17, 16.0, 8.0), (0.04, 10.4, 16.0))
        for yy in (10.82, 21.18):
            m.box(L, (sx * 14.6, yy, 8.0), (9.2, 0.04, 16.0))
    m.box(L, (0, 27.17, 9.0), (18.3, 0.04, 17.6))
    m.box(L, (0, 16.0, 15.8), (18.4, 12.0, 0.4))                         # the crossing ceiling under the transept roof
    for yy in (10.2, 21.8):
        m.box("t_trim", (0, yy, 15.4), (18.4, 0.4, 0.5))
    front_band(m, L, 18.3, -15.17, 0.0, ROSE_Z - ROSE_R - 0.25, 0.04, [(0.0, 3.2, 6.0)])
    # B1267: above the door band, the west wall liner is cut in thin courses round the rose window's opening
    z, zt = ROSE_Z - ROSE_R - 0.25, 17.6
    while z < zt - 1e-3:
        h = min(0.25, zt - z)
        dz = abs(z + h / 2 - ROSE_Z)
        half = math.sqrt(max(0.0, (ROSE_R + 0.2) ** 2 - dz * dz)) if dz < ROSE_R + 0.2 else 0.0
        if half <= 0.0:
            m.box(L, (0, -15.17, z + h / 2), (18.3, 0.04, h))
        else:
            for sx in (-1, 1):
                m.box(L, (sx * (half + 9.15) / 2, -15.17, z + h / 2), (9.15 - half, 0.04, h))
        z += h
    # the two west tower bases stand inside the nave's west corners (x 4..9.2, y -15.2..-13): plaster their faces
    # and give them a plinth and cornice, so they read as the piers that carry the towers, not raw fieldstone
    for sx in (-1, 1):
        m.box(L, (sx * 6.6, -12.97, 9.0), (5.2, 0.04, 18.0))
        m.box(L, (sx * 3.97, -14.1, 9.0), (0.04, 2.2, 18.0))
        m.box("t_stone", (sx * 6.6, -12.9, 0.3), (5.3, 0.2, 0.6))
        m.box("t_stone", (sx * 4.0 - sx * 0.07, -14.1, 0.3), (0.2, 2.3, 0.6))
        for z in (6.0, 14.0):
            m.box("t_trim", (sx * 6.6, -12.92, z), (5.2, 0.12, 0.18))
            m.box("t_trim", (sx * 3.92, -14.1, z), (0.12, 2.2, 0.18))
    for y in (-15.12, 27.12):
        m.box("t_trim", (0, y, 6.0), (18.3, 0.12, 0.18))
    # second pass: a ribbed vault over the nave (Unity stills showed a flat ceiling): stone arches spring from the
    # shafts, diagonal ribs cross each bay and a ridge rib runs down the middle; gilt bosses where they meet
    def rib(a_, b_, n=8):
        pts = []
        for i in range(n + 1):
            t = i / n
            pts.append((a_[0] + (b_[0] - a_[0]) * t, a_[1] + (b_[1] - a_[1]) * t, 13.0 + 4.5 * math.sin(t * math.pi / 2)))
        for p_, q_ in zip(pts, pts[1:]):
            m.beam("t_plaster_ochre", p_, q_, 0.32)                          # warm sandstone ribs against the pale vault
    bays = [-15.0, -9.5, -2.5, 4.5, 10.2]
    for y in bays[1:-1]:
        for sx in (-1, 1):
            rib((sx * 9.0, y, 0), (0, y, 0))
    for ya, yb in zip(bays, bays[1:]):
        for sx in (-1, 1):
            rib((sx * 9.0, ya, 0), (0, (ya + yb) / 2, 0))
            rib((sx * 9.0, yb, 0), (0, (ya + yb) / 2, 0))
        m.cyl("g_gold", (0, (ya + yb) / 2, 17.3), 0.35, 0.25, sides=10)
    m.box("t_plaster_ochre", (0, (bays[0] + bays[-1]) / 2, 17.48), (0.4, bays[-1] - bays[0], 0.24))
    for ya, yb in ((22.0, 25.0), (25.0, 27.0)):
        for sx in (-1, 1):
            rib((sx * 9.0, ya, 0), (0, (ya + yb) / 2, 0), n=6)
    LAMPS["LmCathedral"] = [(0, -4.0, 9.5), (0, 8.0, 9.5), (0, 16.0, 9.5), (0, 24.0, 5.0)]
    LAMPS["LmCathedral:floor"] = 0.0
    return 40, 50, 48.9


@landmark("LmPolice", "Police Station")
def lm_police_in(m):
    x0, x1, y0, y1 = hall(m, "LmPolice", 36, 22, 0.0, 4.2, [(0.0, 2.2, 3.0), (-11.0, 1.8, 2.6)], outer="t_ashlar",
                          inner="t_wall_sage", floor="t_plaster", ceil="t_ceiling", T=0.4, cy=3.0, top=0.4,
                          lamps=[(0, -2.0, 3.4), (-10, 8.0, 3.2), (11, 8.0, 3.2)])
    tile_floor(m, x0, x1, y0, y1, 0.02, step=0.9, grout="t_iron")
    police_outside(m)                                                      # B1602
    _STEPS(m, "c_concrete", 0, -13, 12, 3)
    _FLAG(m, -15, -12)
    # inside: front desk behind glass, waiting chairs, a notice board, offices with desks, a holding cell
    m.box("t_wood", (0.0, -2.0, 0.55), (8.0, 0.8, 1.1))
    m.box("t_pane", (0.0, -2.0, 1.75), (8.0, 0.04, 1.3))
    m.box("t_blue", (0.0, -1.98, 3.4), (5.0, 0.06, 0.7))
    text(m, "POLICE", 0.0, -2.02, 3.4, 0.4, "t_white", depth=0.03)
    # the front desk gets a panelled front on a dark kick base, a brass badge, a top rail and a speaking slot
    m.box("g_black", (0.0, -2.42, 0.06), (8.0, 0.04, 0.12))
    for q in range(5):
        m.box("t_wood", (-3.2 + q * 1.6, -2.44, 0.62), (1.3, 0.06, 0.8))
    m.box("t_trim", (0.0, -2.44, 1.06), (8.1, 0.06, 0.08))
    m.cyl("g_gold", (0.0, -2.47, 0.62), 0.26, 0.04, sides=6, rot=RXq(90))
    m.cyl("t_blue", (0.0, -2.5, 0.62), 0.14, 0.02, sides=12, rot=RXq(90))
    m.box("t_iron", (0.0, -2.0, 1.16), (1.2, 0.06, 0.1))
    for xx in (-4.0, -1.35, 1.35, 4.0):
        m.box("t_iron", (xx, -2.0, 1.75), (0.06, 0.07, 1.3))
    for k in range(6):
        chair(m, -8.0 + k * 0.6, y0 + 0.6, 0.0, rot=math.pi, mat="t_blue")
        chair(m, 4.5 + k * 0.6, y0 + 0.6, 0.0, rot=math.pi, mat="t_blue")
    m.box("t_wood", (x0 + 0.05, -3.5, 1.8), (0.06, 3.0, 1.6))
    m.box("t_canvas", (x0 + 0.09, -3.5, 1.8), (0.02, 2.8, 1.4))
    for k in range(6):
        m.box("t_white", (x0 + 0.11, -4.6 + (k % 3) * 1.1, 1.4 + (k // 3) * 0.7), (0.01, 0.5, 0.6))
    wall_x(m, "t_wall_gray", 3.0, x0, x1, 0.0, 4.2, 0.2, [(-10.0, 1.8, 2.4), (0.0, 2.0, 2.4), (11.0, 1.8, 2.4)])
    wall_y(m, "t_wall_gray", -5.0, 3.0, y1, 0.0, 4.2, 0.2)
    wall_y(m, "t_wall_gray", 6.0, 3.0, y1, 0.0, 4.2, 0.2)
    # B1490: the squad room: panelled desks with a screen, lamp and papers. The officers stand at dy + 1.0, so each
    # desk's own chair is pushed to one side (they stood inside it), and visitors get a chair in front
    for k in range(4):
        dx, dy = -15.0 + (k % 2) * 5.0, 6.0 + (k // 2) * 3.5
        pedestal_desk(m, dx, dy, 0.0, w=2.1, d=0.9, h=0.78, top="t_wood", body="t_wood_old", panel="t_wood")
        m.box("g_black", (dx - 0.45, dy + 0.08, 1.12), (0.56, 0.04, 0.36))
        m.box("t_iron", (dx - 0.45, dy + 0.14, 0.88), (0.07, 0.06, 0.2))
        m.box("t_iron", (dx - 0.45, dy + 0.12, 0.79), (0.26, 0.2, 0.02))
        m.box("g_black", (dx - 0.45, dy + 0.34, 0.795), (0.42, 0.14, 0.025))
        bankers_lamp(m, dx + 0.78, dy - 0.1, 0.78)
        m.box("t_white", (dx + 0.25, dy + 0.1, 0.79), (0.22, 0.3, 0.02))
        m.box("g_tan", (dx + 0.28, dy - 0.24, 0.8), (0.32, 0.24, 0.04))
        chair(m, dx + 0.78, dy + 0.85, 0.0, rot=0.0, mat="g_leather")
        chair(m, dx, dy - 0.95, 0.0, rot=math.pi, mat="g_leather")
    for k in range(3):
        m.box("t_iron", (x0 + 0.3, 9.0 + k * 0.6, 0.7), (0.5, 0.5, 1.4))   # filing cabinets
    table(m, 0.5, 9.0, 0.0, w=3.0, d=1.4, top="t_wood", legs="t_iron")   # interview room
    for s in (-1, 1):
        chair(m, 0.5 + s * 0.6, 9.0 - 1.0 * s, 0.0, rot=math.pi if s > 0 else 0.0, mat="g_leather")
    # the holding cell: the bars stopped 4 m short of the wall and the bench floated. Now bars wall to wall in a
    # steel frame, a barred door standing open, a bunk on legs with a mattress, a bench, a steel basin and toilet
    bx0, bx1 = 6.1, x1
    dg0, dg1 = 10.4, 11.5
    for zz, hz in ((4.12, 0.16), (2.3, 0.07), (1.1, 0.07)):
        for a, b in (((bx0, bx1),) if zz > 4 or zz > 2.2 else ((bx0, dg0), (dg1, bx1))):
            m.box("t_iron", ((a + b) / 2, 7.0, zz), (b - a, 0.07, hz))
    for a, b in ((bx0, dg0), (dg1, bx1)):
        m.box("t_iron", ((a + b) / 2, 7.0, 0.04), (b - a, 0.09, 0.08))
    q = bx0 + 0.07
    while q < bx1:
        inside = dg0 - 0.03 < q < dg1 + 0.03
        m.cyl("t_iron", (q, 7.0, 2.3 if inside else 0.0), 0.016, 1.8 if inside else 4.1, sides=8)
        q += 0.13
    for u in (dg0, dg1):
        m.box("t_iron", (u, 7.0, 1.17), (0.08, 0.1, 2.34))
    for zz in (0.1, 1.1, 2.18):                                    # the door, swung back into the cell
        m.box("t_iron", (dg0 + 0.02, 7.6, zz), (0.05, 1.04, 0.07))
    for k in range(9):
        m.cyl("t_iron", (dg0 + 0.02, 7.12 + k * 0.12, 0.1), 0.016, 2.08, sides=8)
    m.box("t_iron", (dg0 + 0.02, 8.02, 1.1), (0.08, 0.2, 0.26))
    m.cyl("g_gold", (dg0 + 0.05, 8.02, 1.1), 0.03, 0.04, sides=10, rot=RY(90))
    for axis_, at_, a0, a1 in (('x', y1 - 0.05, 6.1, x1), ('y', x1 - 0.05, 7.1, y1), ('y', 6.13, 7.1, y1)):
        c_, sz_ = (((a0 + a1) / 2, at_, 2.1), (a1 - a0, 0.04, 4.2)) if axis_ == 'x' else ((at_, (a0 + a1) / 2, 2.1), (0.04, a1 - a0, 4.2))
        m.box("t_brick", c_, sz_)
    m.box("t_steel", (x1 - 0.55, 10.6, 0.42), (0.95, 2.1, 0.06))    # bunk
    for u in (x1 - 0.98, x1 - 0.12):
        for v in (9.6, 11.6):
            m.box("t_steel", (u, v, 0.2), (0.05, 0.05, 0.4))
    m.box("t_wall_gray", (x1 - 0.55, 10.6, 0.52), (0.88, 2.0, 0.14))
    m.box("t_white", (x1 - 0.55, 11.35, 0.64), (0.6, 0.36, 0.1))
    m.box("t_blue", (x1 - 0.55, 10.0, 0.605), (0.92, 0.8, 0.04))
    seats_along(x1 - 0.75, 9.7, x1 - 0.75, 11.0, 0.6, -1, 0, d=0.5, h=0.6, back=False)
    m.box("t_wood", (9.0, y1 - 0.35, 0.45), (3.4, 0.45, 0.06))      # bench on steel legs
    for u in (7.5, 9.0, 10.5):
        m.box("t_steel", (u, y1 - 0.35, 0.21), (0.05, 0.36, 0.42))
    seats_along(7.4, y1 - 0.4, 10.6, y1 - 0.4, 0.48, 0, -1, d=0.42, h=0.48, back=False)
    m.cyl("t_steel", (13.2, y1 - 0.42, 0.0), 0.15, 0.36, sides=16, r1=0.21)                # toilet and basin
    m.cyl("t_steel", (13.2, y1 - 0.42, 0.36), 0.22, 0.05, sides=20)
    m.box("t_steel", (13.2, y1 - 0.13, 0.45), (0.5, 0.2, 0.9))
    m.box("t_steel", (14.2, y1 - 0.24, 0.45), (0.12, 0.2, 0.9))
    m.cyl("t_steel", (14.2, y1 - 0.28, 0.82), 0.12, 0.12, sides=18, r1=0.21)
    m.cyl("t_steel", (14.2, y1 - 0.12, 0.94), 0.015, 0.16, sides=8)
    # squad room walls: a panelled dado, a case board with photos and string, a city map
    for at_, ax, a0, a1, sg, gp in ((x0, 'y', 3.1, y1, 1, ()), (y1, 'x', x0, -5.1, -1, ()), (-5.1, 'y', 3.1, y1, -1, ()),
                                    (3.1, 'x', x0, -5.1, 1, ((-10.0, 1.9),))):
        wainscot(m, ax, at_, a0, a1, 0.0, h=1.05, sgn=sg, panel=1.2, gaps=gp)
    m.box("t_wood_old", (-5.14, 8.4, 2.05), (0.05, 3.2, 1.5))
    m.box("g_tan", (-5.17, 8.4, 2.05), (0.03, 3.05, 1.35))
    pins = [(7.2, 2.4), (7.9, 1.75), (8.5, 2.35), (9.1, 1.8), (9.6, 2.4)]
    for q, (yy, zz) in enumerate(pins):
        m.box("t_white", (-5.19, yy, zz), (0.01, 0.34, 0.42))
        m.box(("g_leather", "t_iron", "t_wood", "g_leather", "t_iron")[q], (-5.2, yy, zz + 0.04), (0.01, 0.26, 0.26))
        if q:
            m.beam("t_red", (-5.21, pins[q - 1][0], pins[q - 1][1] + 0.19), (-5.21, yy, zz + 0.19), 0.008)
    for x in (0, -10, 11):
        pendant(m, x, -2.0 if x == 0 else 8.0, 4.2, drop=0.5, shade="t_iron")
    # second pass: a suspended tile ceiling with lit panels, a dark wainscot and baseboard in the lobby, a wall
    # clock over the desk, a framed city map, a plant by the doors and a "MOUNTED PATROL" plaque
    ceiling_grid(m, x0, x1, y0, 2.9, 4.2, step=1.2, lights=4)
    ceiling_grid(m, x0, x1, 3.1, y1, 4.2, step=1.2, lights=5)
    for sx, xx in ((-1, x0), (1, x1)):
        m.box("t_wood", (xx - sx * 0.04, (y0 + 2.9) / 2, 0.5), (0.04, 2.9 - y0 - 0.2, 1.0))
        m.box("t_trim", (xx - sx * 0.07, (y0 + 2.9) / 2, 1.02), (0.06, 2.9 - y0 - 0.2, 0.05))
    front_band(m, "t_wood", x1 - x0 - 0.2, 2.88, 0.0, 1.0, 0.04, [(-10.0, 1.8, 2.4), (0.0, 2.0, 2.4), (11.0, 1.8, 2.4)])
    m.cyl("t_white", (-6.0, 2.85, 3.1), 0.35, 0.04, sides=18, rot=RXq(90))
    m.box("g_black", (-6.0, 2.80, 3.2), (0.03, 0.01, 0.25))
    m.box("g_black", (-5.92, 2.80, 3.1), (0.18, 0.01, 0.03))
    m.box("t_wood", (8.5, 2.86, 2.0), (3.0, 0.05, 1.8))
    m.box("t_canvas", (8.5, 2.83, 2.0), (2.8, 0.02, 1.6))
    for q in range(5):
        m.box(("t_green", "t_blue", "t_red")[q % 3], (7.5 + q * 0.5, 2.81, 1.7 + (q % 2) * 0.5), (0.4, 0.01, 0.04))
    plant(m, 3.0, y0 + 0.8, 0.0, 1.1)
    plant(m, -3.0, y0 + 0.8, 0.0, 1.1)
    m.box("g_gold", (-13.0, 2.86, 2.4), (2.0, 0.04, 0.5))
    text(m, "MOUNTED PATROL", -13.0, 2.83, 2.4, 0.16, "g_black", depth=0.01)
    # realism pass: the mounted unit's tack corner, lockers, a water cooler and coffee, flags, lost-horse posters
    for k in range(3):                                            # saddle racks for the mounted patrol
        sx_ = -16.5 + k * 1.3
        m.box("t_wood_old", (sx_, y1 - 0.42, 1.28), (0.12, 0.8, 0.1))
        m.beam("t_wood_old", (sx_, y1 - 0.1, 1.08), (sx_, y1 - 0.5, 1.24), 0.05)
        m.cyl("g_leather", (sx_, y1 - 0.8, 1.27), 0.17, 0.62, sides=18, rot=RXq(-90))          # the seat over the rail
        m.cyl("g_leather", (sx_, y1 - 0.22, 1.32), 0.2, 0.06, sides=18, rot=RXq(-90))           # cantle
        m.cyl("g_leather", (sx_, y1 - 0.82, 1.35), 0.12, 0.07, sides=16, rot=RXq(-90))          # pommel
        for u in (-1, 1):
            m.box("t_blue", (sx_ + u * 0.17, y1 - 0.5, 1.08), (0.03, 0.64, 0.5), rot=(0, -u * 0.1, 0))
            m.box("g_leather", (sx_ + u * 0.2, y1 - 0.54, 1.08), (0.03, 0.4, 0.44), rot=(0, -u * 0.1, 0))
            m.box("t_leather", (sx_ + u * 0.225, y1 - 0.54, 0.78), (0.02, 0.04, 0.3))
            m.box("t_steel", (sx_ + u * 0.225, y1 - 0.54, 0.62), (0.03, 0.12, 0.03))
        m.cyl("g_black", (sx_, y1 - 0.1, 1.8), 0.15, 0.18, sides=10, r1=0.13)
    m.box("t_wood", (-14.0, y1 - 0.3, 2.6), (2.0, 0.04, 0.3))
    text(m, "MOUNTED UNIT", -14.0, y1 - 0.33, 2.6, 0.1, "g_gold", depth=0.005)
    for k in range(6):                                            # lockers
        m.box("t_iron", (-8.0 + k * 0.55, y1 - 0.3, 1.0), (0.5, 0.45, 2.0))
        m.box("g_black", (-8.0 + k * 0.55 + 0.15, y1 - 0.54, 1.1), (0.04, 0.02, 0.15))
    m.box("t_white", (x1 - 0.4, -6.0, 0.55), (0.4, 0.4, 1.1))                # water cooler
    m.cyl("t_blue", (x1 - 0.4, -6.0, 1.1), 0.16, 0.45, sides=10)
    m.box("t_wood", (x1 - 0.4, -4.5, 0.5), (0.6, 1.2, 1.0))                   # coffee counter
    m.box("g_black", (x1 - 0.4, -4.8, 1.2), (0.35, 0.3, 0.4))
    for k in range(3):
        m.cyl("t_white", (x1 - 0.4, -4.2 + k * 0.15, 1.0), 0.04, 0.1, sides=8)
    for s, mt in ((-1, "t_blue"), (1, "t_red")):                             # flags beside the front desk
        m.cyl("g_gold", (s * 5.0, -2.5, 0.0), 0.03, 2.6, sides=6)
        m.box(mt, (s * 5.0 + 0.45, -2.5, 2.2), (0.85, 0.02, 0.55))
    for k in range(3):
        m.box("t_white", (x0 + 0.11, -1.0 + k * 0.7, 1.7), (0.01, 0.5, 0.65))
        m.box(("g_leather", "t_wood", "g_black")[k], (x0 + 0.12, -1.0 + k * 0.7, 1.78), (0.01, 0.34, 0.26))
    m.box("t_blue", (0, -1.97, 2.55), (0.6, 0.05, 0.6))                        # badge over the desk
    m.cyl("g_gold", (0, -2.0, 2.55), 0.25, 0.03, sides=6, rot=RXq(90))
    return 36, 26, 12.4


def fire_truck(m, x, y, z, rot=0.0, label="ENGINE ONE"):
    """A red fire engine nose to the door (-y): a cab with a raked windscreen, a body of roller lockers over a
    chassis, a pump panel, a ladder with rails, light bar, bumper, lamps, mirrors and wheels in arches."""
    def wheel(wx, wy):
        m.cyl("g_black", (wx, wy, z + 0.55), 0.55, 0.38, sides=18, rot=RY(90) @ Matrix.Translation((0, 0, -0.19)))
        sgn = 1 if wx > x else -1
        m.cyl("t_iron", (wx + sgn * 0.2, wy, z + 0.55), 0.3, 0.03, sides=14, rot=RY(90) @ Matrix.Translation((0, 0, -0.015)))
        m.cyl("t_white", (wx + sgn * 0.22, wy, z + 0.55), 0.1, 0.03, sides=10, rot=RY(90) @ Matrix.Translation((0, 0, -0.015)))
    m.box("g_black", (x, y - 0.2, z + 0.62), (2.1, 8.2, 0.3))                  # chassis
    m.box("t_red", (x, y + 1.3, z + 1.75), (2.5, 5.4, 1.9))                    # body
    m.box("t_red", (x, y - 2.85, z + 1.45), (2.5, 2.3, 1.4))                   # cab, lower half
    m.box("t_red", (x, y - 2.6, z + 2.5), (2.5, 1.8, 0.75))                    # cab, upper half (set back)
    m.box("t_red", (x, y - 2.6, z + 2.92), (2.4, 1.7, 0.1))
    m.box("t_glass", (x, y - 3.6, z + 2.48), (2.2, 0.05, 0.7), rot=(math.radians(-16), 0, 0))   # raked windscreen
    m.box("t_red", (x, y - 3.72, z + 2.1), (2.5, 0.5, 0.12))
    for s in (-1, 1):
        m.box("t_glass", (x + s * 1.26, y - 2.6, z + 2.5), (0.03, 1.3, 0.6))  # door windows
        m.box("g_black", (x + s * 1.26, y - 2.1, z + 1.6), (0.02, 0.03, 1.5))  # door seam
        m.box("t_iron", (x + s * 1.28, y - 2.25, z + 1.75), (0.04, 0.18, 0.05))   # handle
        m.box("t_iron", (x + s * 1.5, y - 3.55, z + 2.6), (0.25, 0.05, 0.4))   # mirror
        m.beam("t_iron", (x + s * 1.25, y - 3.5, z + 2.5), (x + s * 1.45, y - 3.55, z + 2.6), 0.03)
        for wy in (-2.9, 1.5, 2.9):
            wheel(x + s * 1.08, y + wy)
            m.box("g_black", (x + s * 1.26, y + wy, z + 1.15), (0.04, 1.3, 0.12))   # arch lip
        for k in range(3):                                                # roller lockers down the side
            ly = y - 0.6 + k * 1.75
            m.box("t_iron", (x + s * 1.26, ly, z + 1.9), (0.03, 1.5, 1.2))
            for q in range(6):
                m.box("g_black", (x + s * 1.275, ly, z + 1.4 + q * 0.2), (0.01, 1.5, 0.02))
            m.box("t_white", (x + s * 1.28, ly, z + 1.33), (0.02, 0.5, 0.04))
        m.box("t_white", (x + s * 1.265, y - 0.3, z + 1.05), (0.02, 8.0, 0.14))     # white stripe along the sill
        m.box("g_gold", (x + s * 1.265, y - 0.3, z + 0.94), (0.02, 8.0, 0.05))
        m.box("g_orange", (x + s * 1.18, y - 4.02, z + 1.25), (0.14, 0.04, 0.22))
        m.box("t_red", (x + s * 0.95, y + 4.02, z + 1.3), (0.35, 0.04, 0.3))       # tail lamps
        for q in range(2):                                               # the ladder's side rails
            m.box("t_iron", (x + s * 0.42, y + 0.9, z + 2.84 + q * 0.14), (0.06, 6.6, 0.06))
    m.box("t_iron", (x, y - 4.0, z + 1.55), (1.3, 0.05, 0.5))                  # grille
    for q in range(5):
        m.box("g_black", (x, y - 4.03, z + 1.36 + q * 0.1), (1.2, 0.02, 0.03))
    m.box("t_iron", (x, y - 4.12, z + 0.82), (2.6, 0.3, 0.28))                 # chrome bumper
    # the cab front was a flat red slab in the stills: the company name, chrome headlamp rings, corner trims and a
    # black rubber strip along the bumper's top
    text(m, label, x, y - 4.03, z + 1.98, 0.17, "t_white", depth=0.01)
    for s in (-1, 1):
        m.cyl("t_iron", (x + s * 0.9, y - 4.0, z + 1.25), 0.17, 0.06, sides=14, rot=RXq(90))
        m.cyl("lamp_bulb", (x + s * 0.9, y - 4.04, z + 1.25), 0.13, 0.03, sides=14, rot=RXq(90))
        m.box("g_black", (x + s * 1.24, y - 4.0, z + 1.45), (0.04, 0.04, 1.4))
    m.box("g_black", (x, y - 4.12, z + 0.97), (2.6, 0.3, 0.03))
    m.box("t_white", (x, y - 4.28, z + 0.82), (0.9, 0.02, 0.2))                # number plate
    for q in range(17):                                                   # ladder rungs
        m.box("t_iron", (x, y - 2.2 + q * 0.4, z + 2.9), (0.8, 0.05, 0.05))
    m.box("t_iron", (x, y + 4.05, z + 0.75), (2.4, 0.4, 0.08))                 # rear step
    m.box("t_iron", (x, y + 4.02, z + 1.9), (1.6, 0.04, 1.3))                  # rear roller door
    m.cyl("t_iron", (x - 0.6, y + 3.4, z + 2.72), 0.35, 0.5, sides=14, rot=RY(90))   # hose reel
    m.cyl("g_tan", (x - 0.6, y + 3.4, z + 2.72), 0.28, 0.4, sides=14, rot=RY(90) @ Matrix.Translation((0, 0, 0.05)))
    m.box("t_iron", (x + 1.27, y - 1.45, z + 1.8), (0.03, 0.5, 1.2))           # pump panel with gauges
    for q in range(4):
        m.cyl("t_white", (x + 1.29, y - 1.57 + (q % 2) * 0.24, z + 2.1 - (q // 2) * 0.3), 0.08, 0.02, sides=10, rot=RY(90))
    m.box("t_iron", (x, y - 2.8, z + 3.02), (1.7, 0.3, 0.06))                  # light bar
    for s in (-1, 1):
        m.box("t_red" if s < 0 else "t_blue", (x + s * 0.5, y - 2.8, z + 3.1), (0.6, 0.26, 0.14))
    m.box("lamp_bulb", (x, y - 2.8, z + 3.1), (0.3, 0.24, 0.12))


def lawn(m, x, y, w, d, trees=(), curb="t_ashlar", z=0.0):
    """A mown lawn in a stone curb, centre (x, y), with real trees (dx, dy, kind, size) growing in it (B1558)."""
    m.box(curb, (x, y, z + 0.07), (w, d, 0.14))
    m.box("t_lawn", (x, y, z + 0.09), (w - 0.4, d - 0.4, 0.16))
    for k, (dx, dy, kind, sz) in enumerate(trees):
        shade_tree(x + dx, y + dy, kind, sz, yaw=k * 77.0)


def flower_round(m, x, y, z, r, seed=0):
    """A round stone-curbed bed: a clipped shrub in the middle and two rings of flowers (B1558)."""
    annulus(m, "t_ashlar", x, y, r - 0.22, r, z, z + 0.42, n=28)
    m.cyl("g_soil", (x, y, z), r - 0.2, 0.34, sides=28)
    bush(m, x, y, z + 0.3, r * 0.36)
    for ring, n in ((0.78, 18), (0.55, 12)):
        for k in range(n):
            a = 2 * math.pi * (k + 0.5 * (ring < 0.7)) / n
            bloom(m, x + math.cos(a) * r * ring, y + math.sin(a) * r * ring, z + 0.34, 0.28 + 0.06 * (k % 3),
                  ("t_red", "t_white", "g_gold", "t_plaster_rose")[(k + seed) % 4], k * 50.0)


def wall_lantern(m, x, y, z, base=0.0):
    """An iron lantern on a bracket on a front wall (facing -y at y) that lights the ground under it after dark."""
    m.box("t_iron", (x, y - 0.04, z), (0.16, 0.08, 0.4))
    m.beam("t_iron", (x, y - 0.05, z + 0.12), (x, y - 0.34, z + 0.2), 0.035)
    m.cyl("t_iron", (x, y - 0.34, z + 0.14), 0.15, 0.1, sides=8, r1=0.03)
    m.cyl("lamp_glass", (x, y - 0.34, z - 0.2), 0.08, 0.34, sides=8, r1=0.13)
    m.cyl("t_iron", (x, y - 0.34, z - 0.24), 0.1, 0.05, sides=8)
    night_lamp(x, y - 0.5, base, z - base)


def fire_outside(m):
    """The Fire Station from the street: brick piers, a carved name board, windows, a hose tower and a drive (B1558)."""
    yf = -7.0
    for x in (-13.95, -4.5, 4.5, 13.95):                                  # brick piers with stone feet and caps, a lantern on each
        m.box("t_brick", (x, yf - 0.14, 5.0), (1.0, 0.36, 9.6))
        m.box("t_ashlar", (x, yf - 0.18, 0.45), (1.12, 0.48, 0.9))
        m.box("t_ashlar", (x, yf - 0.18, 9.5), (1.12, 0.48, 0.3))
        wall_lantern(m, x, yf - 0.32, 3.7)
    for x in (-9.0, 0.0, 9.0):                                            # each bay: a stone lintel with a keystone, glazed panes in the raised door
        m.box("t_ashlar", (x, yf - 0.1, 5.62), (7.3, 0.36, 0.62))
        m.prism("t_ashlar", [(x - 0.28, 5.3), (x + 0.28, 5.3), (x + 0.42, 6.15), (x - 0.42, 6.15)], 'y', yf - 0.36, yf - 0.02)
    m.box("t_ashlar", (0, yf - 0.1, 7.85), (7.9, 0.24, 1.75))               # the name board, between the middle piers
    m.box("t_red", (0, yf - 0.24, 7.85), (7.5, 0.1, 1.4))
    text(m, "FIRE STATION", 0, yf - 0.31, 7.85, 0.95, "t_white", depth=0.05)
    for x in (-9.2, 9.2):
        windows(m, 'y', yf, x - 3.4, x + 3.4, 6.6, 9.1, 2, 1, 2.0, 1.7)
    m.box("t_ashlar", (0, 3, 10.0), (30.7, 20.7, 0.7))                     # cornice, then a stepped gable with the badge
    m.box("t_ashlar", (0, 3, 9.55), (30.3, 20.3, 0.34))
    m.box("t_brick", (0, yf + 0.3, 11.0), (11.0, 0.6, 1.4))
    m.box("t_ashlar", (0, yf + 0.3, 11.78), (11.3, 0.8, 0.18))
    m.box("t_brick", (0, yf + 0.3, 12.5), (5.6, 0.6, 1.4))
    m.box("t_ashlar", (0, yf + 0.3, 13.28), (5.9, 0.8, 0.18))
    m.cyl("t_ashlar", (0, yf + 0.06, 11.85), 1.05, 0.14, sides=40, rot=RX(90))
    m.cyl("t_red", (0, yf - 0.06, 11.85), 0.88, 0.05, sides=40, rot=RX(90))
    for a in (45, 135):
        th, dy = math.radians(a), 0.03 * (a > 90)
        m.beam("t_goldleaf", (-0.66 * math.cos(th), yf - 0.13 - dy, 11.85 - 0.66 * math.sin(th)), (0.66 * math.cos(th), yf - 0.13 - dy, 11.85 + 0.66 * math.sin(th)), 0.2)
    m.cyl("t_goldleaf", (0, yf - 0.24, 11.85), 0.32, 0.1, sides=28, rot=RX(90))
    for sx in (-1, 1):                                                    # tall windows down the sides, a brick course between
        windows(m, 'x', sx * 15.0, -5.6, 11.6, 1.0, 4.3, 5, 1, 1.5, 2.3)
        windows(m, 'x', sx * 15.0, -5.6, 11.6, 6.0, 9.0, 5, 1, 1.5, 2.0)
        m.box("t_ashlar", (sx * 15.04, 3, 5.2), (0.16, 20.0, 0.28))
        m.box("t_ashlar", (sx * 15.05, 3, 0.35), (0.2, 20.1, 0.7))
    windows(m, 'y', 13.0, -14.0, 14.0, 5.9, 9.0, 8, 1, 1.5, 2.0)
    m.box("t_ashlar", (0, 13.05, 0.35), (30.1, 0.2, 0.7))
    m.box("t_ashlar", (0, 13.05, 5.2), (30.1, 0.2, 0.28))                  # B1610: the back had one row of windows over a blank wall
    for x in (-14.4, -10.6, -7.0, -3.5, 0.0, 3.5, 7.0, 10.6, 14.4):         # brick piers
        m.box("t_brick", (x, 13.1, 5.1), (0.9, 0.24, 8.6))
        m.box("t_ashlar", (x, 13.14, 0.45), (1.02, 0.36, 0.9))
    for x in (-12.5, -8.8, -5.25, 5.25, 8.8, 12.5):
        tall_window(m, 'x', 13.0, 1, x, 1.5, 1.6, 2.5, trim="t_ashlar", bars=(2, 3))
    roller_door(m, -1.75, 13.08, 2.4, 3.2)
    service_door(m, 1.75, 13.08, mat="t_red")
    for s in (-1, 1):
        downpipe(m, s * 10.6, 13.2, 9.3)
    # the hose drying tower: louvers, a clock, stone corners and a copper cap
    tx, ty = 12.0, 10.0
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_ashlar", (tx + sx * 2.42, ty + sy * 2.42, 14.2), (0.5, 0.5, 7.8))
    for z_ in (13.2, 18.2):
        m.box("t_ashlar", (tx, ty, z_), (5.5, 5.5, 0.32))
    for sg, ax in ((-1, 'y'), (1, 'y'), (-1, 'x'), (1, 'x')):
        for q in range(-1, 2):
            for k in range(7):
                o, u = sg * 2.55, q * 1.15
                c = (tx + u, ty + o, 11.0 + k * 0.28) if ax == 'y' else (tx + o, ty + u, 11.0 + k * 0.28)
                m.box("t_trim", c, (0.85, 0.12, 0.09) if ax == 'y' else (0.12, 0.85, 0.09))
    for sg, rt in ((-1, RX(90)), (1, RX(-90))):
        m.cyl("t_trim", (tx, ty + sg * 2.5, 15.7), 1.3, 0.12, sides=40, rot=rt)
        m.cyl("t_white", (tx, ty + sg * 2.62, 15.7), 1.12, 0.03, sides=40, rot=rt)
        m.box("g_black", (tx, ty + sg * 2.68, 16.1), (0.08, 0.03, 0.8))
        m.box("g_black", (tx + 0.24, ty + sg * 2.68, 15.7), (0.5, 0.03, 0.08))
        for q in range(12):
            a = math.pi * q / 6
            m.box("g_black", (tx + 0.94 * math.sin(a), ty + sg * 2.67, 15.7 + 0.94 * math.cos(a)), (0.07, 0.02, 0.07))
    m.cyl("t_roof_green", (tx, ty, 18.36), 4.1, 2.7, sides=4, r1=0.05, rot=Matrix.Rotation(math.radians(45), 4, 'Z'))
    m.cyl("t_iron", (tx, ty, 21.0), 0.05, 1.6, sides=8, r1=0.02)
    ball(m, "t_goldleaf", tx, ty, 21.3, 0.2, sides=12)
    # the drive: three concrete lanes edged in yellow, a keep-clear box, lawns with trees, a hydrant, the flag
    for x in (-9.0, 0.0, 9.0):
        m.box("c_pave", (x, -15.0, 0.02), (6.4, 15.9, 0.04))
        for e in (-1, 1):
            m.box("g_gold", (x + e * 3.05, -15.0, 0.045), (0.14, 15.9, 0.012))
    for q in range(12):
        m.box("g_gold", (-13.75 + q * 2.5, -21.6, 0.028), (0.22, 1.9, 0.04), rot=(0, 0, math.radians(-40)))
    for sx in (-1, 1):
        lawn(m, sx * 21.5, -5.0, 11.0, 34.0, [(1.5 * sx, -10.0, "TreeA", 0.6), (-0.5 * sx, 1.0, "TreeA", 0.72), (1.0 * sx, 11.5, "TreeA", 0.64)])
        for k in range(5):
            bush(m, sx * 16.9, -4.0 + k * 3.4, 0.15, 0.75)
        benches(m, sx * 21.0, -20.4, 0.17, 1)
    stripe_flag(m, -17.6, -14.0, 9.0, ("g_gold", "t_red", "g_gold"), z=0.15)
    m.cyl("t_red", (17.4, -20.6, 0.15), 0.17, 0.12, sides=16)               # the hydrant
    smooth_lathe(m, "t_red", [(Vector((17.4, -20.6, z_)), r_) for z_, r_ in ((0.25, 0.13), (0.7, 0.13), (0.72, 0.17), (0.78, 0.17), (0.86, 0.12), (0.93, 0.0))], sides=16)
    for e in (-1, 1):
        rod(m, "t_steel", (17.4, -20.6, 0.55), (17.4 + e * 0.24, -20.6, 0.55), 0.06, sides=10)
    rod(m, "t_steel", (17.4, -20.6, 0.5), (17.4, -20.86, 0.5), 0.08, sides=10)


@landmark("LmFire", "Fire Station")
def lm_fire_in(m):
    bays = [(-9.0, 6.5, 5.2), (0.0, 6.5, 5.2), (9.0, 6.5, 5.2)]
    x0, x1, y0, y1 = hall(m, "LmFire", 30, 20, 0.0, 9.5, bays, outer="t_brick", inner="t_brick", floor="c_concrete",
                          ceil="t_ceiling", T=0.5, cy=3.0, top=0.5, door_frame="t_ashlar",
                          lamps=[(-6, 1.0, 7.5), (6, 1.0, 7.5), (0, 10.0, 3.0)])
    for x, _, _ in bays:
        m.cyl("t_red", (x - 3.25, -6.7, 4.9), 0.3, 6.5, sides=16, rot=RY(90))     # rolled-up doors
    m.box("t_brick", (12, 10, 9), (5, 5, 18))
    fire_outside(m)
    m.box("c_asphalt", (0, -15, -0.05), (30, 16, 0.12))
    for k, (x, _, _) in enumerate(bays):                          # three engines, a gear wall, the pole, a day room
        fire_truck(m, x, -0.5, 0.0, label=("ENGINE ONE", "ENGINE TWO", "LADDER ONE")[k])
        m.box("g_gold", (x, -5.0, 0.02), (0.12, 3.0, 0.01))
    for k in range(10):
        kx = -13.0 + k * 1.5
        m.box("t_iron", (kx, y1 - 0.3, 1.0), (0.04, 0.4, 2.0))
        m.box("g_gold", (kx + 0.6, y1 - 0.35, 1.3), (0.7, 0.35, 0.9))          # turnout coats
        m.cyl("g_black", (kx + 0.6, y1 - 0.35, 2.0), 0.18, 0.22, sides=10)      # helmets
        m.box("g_black", (kx + 0.6, y1 - 0.4, 0.2), (0.5, 0.3, 0.4))           # boots
    m.cyl("g_gold", (-4.5, 8.5, 0.0), 0.05, 9.5, sides=8)                   # the brass pole
    m.cyl("g_black", (-4.5, 8.5, 0.0), 0.6, 0.15, sides=14)
    table(m, 5.0, 9.5, 0.0, w=2.4, d=1.0, top="t_wood")
    for s in (-1, 1):
        for q in (-0.6, 0.6):
            chair(m, 5.0 + q, 9.5 + s * 0.8, 0.0, rot=math.pi if s < 0 else 0.0)
    m.box("t_white", (x1 - 0.4, 4.5, 0.45), (0.6, 3.0, 0.9))               # kitchen counter
    for x in (-6, 6):
        pendant(m, x, 1.0, 9.5, drop=1.4, shade="t_iron")
    # realism pass: engine numbers, hoses and ladders on the walls, extinguishers, a bell, a duty board, a dog bed
    # words, not digits (text() has no digits), and the end board clear of the side wall (B1445: it ran into it)
    for x, word in ((-8.0, "ENGINE ONE"), (0.0, "LADDER TWO"), (8.0, "ENGINE THREE")):
        m.box("t_red", (x, y1 - 0.06, 6.0), (3.4, 0.05, 0.55))
        text(m, word, x, y1 - 0.1, 6.0, 0.28, "t_white", depth=0.01)
    for sx in (-1, 1):
        for k in range(3):                                        # rolled hoses
            m.cyl("t_red", (sx * (x1 - 0.2), -3.0 + k * 1.2, 1.6), 0.45, 0.25, sides=14, rot=RY(90))
            m.cyl("g_black", (sx * (x1 - 0.2), -3.0 + k * 1.2, 1.6), 0.12, 0.27, sides=8, rot=RY(90))
        for z in (3.0, 3.6):                                      # ladders hung on the walls
            m.box("g_gold", (sx * (x1 - 0.15), 2.5, z), (0.06, 6.0, 0.07))
        for q in range(12):
            m.box("g_gold", (sx * (x1 - 0.15), -0.25 + q * 0.5, 3.3), (0.04, 0.04, 0.6))
        m.cyl("t_red", (sx * (x1 - 0.25), -5.5, 0.9), 0.1, 0.5, sides=10)  # extinguishers
        m.cyl("g_black", (sx * (x1 - 0.25), -5.5, 1.4), 0.03, 0.12, sides=6)
    m.cyl("g_gold", (-12.0, 8.0, 2.5), 0.35, 0.5, sides=14, r1=0.18)        # brass bell
    m.box("t_wood", (-12.0, 8.0, 3.05), (0.6, 0.1, 0.1))
    m.box("g_black", (2.0, y1 - 0.06, 1.7), (1.8, 0.04, 1.1))               # duty board
    for q in range(4):
        m.box("t_white", (2.0, y1 - 0.09, 2.0 - q * 0.22), (1.4, 0.01, 0.05))
    m.box("t_wood", (8.5, 9.0, 0.08), (1.1, 0.8, 0.16))                      # station dog's bed
    m.box("t_red", (8.5, 9.0, 0.17), (0.9, 0.6, 0.05))
    sofa(m, 2.0, 11.5, 0.0, rot=0.0, w=2.0, mat="t_blue")
    # second pass: steel beams across the apparatus floor with joists between, painted bay lines and a trench drain
    # down each bay, wheel chocks, a hose drying rack on the back wall and caged work lamps on the side walls
    for k in range(5):
        by = y0 + 1.0 + k * (y1 - y0 - 2.0) / 4
        m.box("t_iron", (0, by, 9.5 - 0.25), (x1 - x0 - 0.1, 0.25, 0.5))
        m.box("t_iron", (0, by, 9.5 - 0.47), (x1 - x0 - 0.1, 0.45, 0.05))
    for k in range(13):
        m.box("t_iron", (x0 + 1.0 + k * (x1 - x0 - 2.0) / 12, (y0 + y1) / 2, 9.5 - 0.08), (0.12, y1 - y0 - 0.2, 0.14))
    for x, _, _ in bays:
        for sx in (-1, 1):
            m.box("g_gold", (x + sx * 2.1, -1.5, 0.012), (0.14, 11.0, 0.006))
        m.box("g_black", (x, -1.5, 0.012), (0.3, 8.0, 0.006))
        for q in range(16):
            m.box("t_iron", (x, -5.4 + q * 0.5, 0.017), (0.28, 0.04, 0.005))
        for sx in (-1, 1):
            m.box("g_gold", (x + sx * 1.0, 3.6, 0.1), (0.25, 0.35, 0.2), rot=(math.radians(20), 0, 0))
    for k in range(6):                                                    # hose drying rack
        m.beam("t_iron", (-13.5 + k * 0.5, y1 - 0.25, 4.5), (-13.5 + k * 0.5, y1 - 0.25, 8.5), 0.03)
        m.box("t_red", (-13.5 + k * 0.5, y1 - 0.32, 6.2), (0.12, 0.04, 3.4))
    m.box("t_iron", (-12.25, y1 - 0.25, 8.5), (3.0, 0.1, 0.1))
    for sx in (-1, 1):
        for wy in (-4.0, 1.0, 6.0):
            m.box("t_iron", (sx * (x1 - 0.12), wy, 6.4), (0.15, 0.25, 0.25))
            m.cyl("lamp_bulb", (sx * (x1 - 0.35), wy, 6.25), 0.12, 0.25, sides=10)
    return 54, 46, 22.5


def hospital_bed(m, x, y, z, sx, cover="t_blue"):
    """A ward bed, 2.0 x 0.95 along x with its head at sx: casters, a lift frame, a mattress raised at the head, a
    pillow, a tucked blanket with a turned-down sheet, wooden end boards and steel side rails (B1487)."""
    for u in (-0.8, 0.8):
        for v in (-0.36, 0.36):
            m.cyl("t_steel", (x + u, y + v - 0.02, z + 0.06), 0.06, 0.04, sides=12, rot=RXq(-90))
            m.cyl("t_steel", (x + u, y + v, z + 0.08), 0.02, 0.16, sides=8)
        m.box("t_steel", (x + u * 0.55, y, z + 0.35), (0.08, 0.3, 0.24))
    m.box("t_steel", (x, y, z + 0.24), (1.75, 0.78, 0.05))
    m.box("t_steel", (x, y, z + 0.48), (1.94, 0.88, 0.05))
    th = math.radians(18)
    m.box("t_white", (x - sx * 0.36, y, z + 0.575), (1.24, 0.9, 0.14))
    hx, hz = 0.24 + 0.36 * math.cos(th), 0.575 + 0.36 * math.sin(th)
    m.box("t_white", (x + sx * hx, y, z + hz), (0.76, 0.9, 0.14), rot=(0, -sx * th, 0))
    m.box("t_white", (x + sx * (hx + 0.1), y, z + hz + 0.15), (0.36, 0.6, 0.11), rot=(0, -sx * th, 0))
    m.box(cover, (x - sx * 0.42, y, z + 0.655), (1.1, 0.95, 0.03))
    m.box("t_white", (x + sx * 0.05, y, z + 0.665), (0.2, 0.955, 0.035))
    for v in (-1, 1):
        m.box(cover, (x - sx * 0.42, y + v * 0.465, z + 0.56), (1.1, 0.02, 0.2))
        for zz in (0.72, 0.86):
            m.beam("t_steel", (x + sx * 0.12, y + v * 0.5, z + zz), (x + sx * 0.75, y + v * 0.5, z + zz), 0.025)
        for u in (0.12, 0.43, 0.75):
            m.beam("t_steel", (x + sx * u, y + v * 0.5, z + 0.48), (x + sx * u, y + v * 0.5, z + 0.87), 0.022)
    for u, zc, hh in ((sx * 0.99, 0.76, 0.62), (-sx * 0.99, 0.64, 0.42)):
        m.box("t_wood", (x + u, y, z + zc), (0.035, 0.92, hh))
        m.box("t_steel", (x + u, y, z + zc + hh / 2 + 0.015), (0.05, 0.96, 0.03))


def hospital_outside(m):
    """The City Hospital from the street: a brick ward tower with a window to every room, a pale entrance wing, an
    ambulance bay, a roof pad and a garden to sit in (B1558)."""
    # the ward tower: brick, a stone foot, pale bands at the floors and corner piers
    m.box("t_brick", (-8, 6, 15), (28, 22, 30))
    m.box("t_ashlar", (-8, 6, 2.1), (28.3, 22.3, 4.2))
    m.box("t_trim", (-8, 6, 4.3), (28.6, 22.6, 0.3))
    fl = 3.55
    for k in range(1, 7):
        m.box("t_trim", (-8, 6, 4.6 + k * fl), (28.16, 22.16, 0.22))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_trim", (-8 + sx * 13.75, 6 + sy * 10.75, 17.2), (0.9, 0.9, 25.4))
    m.box("t_trim", (-8, 6, 30.1), (29.2, 23.2, 0.5))
    m.box("t_brick", (-8, 6, 30.7), (28.4, 22.4, 0.8))
    m.box("t_trim", (-8, 6, 31.16), (28.8, 22.8, 0.16))
    z0, z1 = 4.6, 4.6 + 7 * fl
    windows(m, 'y', -5.0, -21.2, -0.4, z0, z1, 7, 7, 1.9, 1.9)
    windows(m, 'y', -5.0, 0.2, 5.4, z0 + 3 * fl, z1, 2, 4, 1.9, 1.9)
    windows(m, 'y', 17.0, -21.2, 5.2, z0, z1, 9, 7, 1.9, 1.9)
    windows(m, 'x', -22.0, -4.2, 16.2, z0, z1, 7, 7, 1.9, 1.9)
    windows(m, 'x', 6.0, -4.2, 16.2, z0 + 3 * fl, z1, 7, 4, 1.9, 1.9)
    windows(m, 'x', -22.0, -3.6, 15.6, 1.0, 4.0, 6, 1, 1.6, 2.0)
    # the name in lit letters on the roof line, and the blue H every hospital hangs out
    m.box("t_blue", (-8, -4.9, 32.4), (19.0, 0.3, 2.3))
    for x in (-16, -8, 0):
        m.box("t_steel", (x, -4.4, 31.9), (0.2, 0.6, 1.6))
    text(m, "CITY HOSPITAL", -8, -5.08, 32.4, 1.45, "t_white", depth=0.06)
    m.box("t_blue", (-21.7, -6.35, 24.0), (0.3, 2.1, 2.3))
    m.box("t_steel", (-21.7, -5.4, 24.0), (0.12, 0.5, 1.4))
    for sg in (-1, 1):
        for e in (-0.5, 0.5):
            m.box("t_white", (-21.7 + sg * 0.17, -6.35 + e, 24.0), (0.06, 0.28, 1.6))
        m.box("t_white", (-21.7 + sg * 0.165, -6.35, 24.0), (0.05, 0.8, 0.28))
    # the roof pad: a white ring and H on gray, edge lights, a railed walk and a lift house
    m.box("c_concrete", (-8, 6, 31.0), (27.6, 21.6, 0.3))
    m.cyl("c_asphalt", (-10, 7, 31.1), 7.2, 0.45, sides=48)
    annulus(m, "t_white", -10, 7, 5.9, 6.3, 31.5, 31.58, n=48)
    for e in (-1, 1):
        m.box("t_white", (-10 + e * 1.5, 7, 31.56), (0.7, 5.0, 0.04))
    m.box("t_white", (-10, 7, 31.56), (2.4, 0.7, 0.04))
    for k in range(16):
        a = math.pi * k / 8
        ball(m, "lamp_bulb", -10 + math.cos(a) * 6.9, 7 + math.sin(a) * 6.9, 31.62, 0.12, sides=8)
    m.box("t_brick", (3.2, 12.5, 32.6), (4.6, 6.0, 3.2))
    m.box("t_trim", (3.2, 12.5, 34.28), (5.0, 6.4, 0.2))
    # the entrance wing: pale plaster over a stone foot, two rows of windows, a cornice
    m.box("t_trim", (12, 0, 4.8), (24.24, 30.24, 0.5))
    m.box("t_trim", (12, 0, 12.2), (25.0, 31.0, 0.5))
    m.box("t_plaster", (12, 0, 12.7), (24.3, 30.3, 0.6))
    m.box("t_trim", (12, 0, 13.05), (24.7, 30.7, 0.14))
    m.box("c_roof", (12, 0, 12.95), (23.6, 29.6, 0.16))
    for k in range(3):
        m.box("t_steel", (10 + k * 4.5, 6.0, 13.8), (2.6, 1.8, 1.4))
        m.cyl("t_iron", (10 + k * 4.5, 6.0, 14.5), 0.6, 0.08, sides=20)
    windows(m, 'y', -15.0, 0.6, 23.4, 5.4, 12.0, 7, 2, 2.0, 1.9)
    windows(m, 'y', 15.0, 6.6, 23.4, 5.4, 12.0, 5, 2, 2.0, 1.9)
    windows(m, 'x', 24.0, -14.0, 14.0, 5.4, 12.0, 8, 2, 2.0, 1.9)
    windows(m, 'x', 24.0, -14.0, 14.0, 1.1, 4.3, 8, 1, 2.0, 1.8)
    windows(m, 'x', 0.0, -14.4, -5.6, 5.4, 12.0, 3, 2, 1.8, 1.9, out=-1)
    windows(m, 'x', 0.0, -14.4, -5.6, 1.1, 4.3, 3, 1, 1.8, 1.8, out=-1)
    windows(m, 'y', -15.0, 0.6, 5.6, 1.1, 4.3, 2, 1, 1.6, 1.8)
    windows(m, 'y', -15.0, 18.0, 23.6, 1.1, 4.3, 2, 1, 1.8, 1.8)
    for xa, xb in ((-0.06, 6.9), (17.1, 24.1)):
        m.box("t_ashlar", ((xa + xb) / 2, -15.06, 0.4), (xb - xa, 0.18, 0.8))
    m.box("t_ashlar", (24.06, 0, 0.4), (0.18, 30.1, 0.8))
    m.box("t_ashlar", (15.0, 15.06, 0.4), (18.1, 0.18, 0.8))
    # glass either side of the open doors, in white frames, under a deep canopy on round columns
    wall_x(m, "t_glass", -15.05, 7.0, 17.0, 0.12, 3.9, 0.1, [(12.0, 2.9, 3.3)])
    for x in (7.0, 8.75, 10.45, 13.55, 15.25, 17.0):
        m.box("t_trim", (x, -15.1, 2.0), (0.14, 0.16, 3.9))
    m.box("t_trim", (12.0, -15.1, 3.95), (10.2, 0.18, 0.16))
    m.box("t_trim", (12, -17.7, 4.55), (17.0, 5.4, 0.5))
    m.box("t_blue", (12, -20.44, 4.55), (17.04, 0.08, 0.62))
    text(m, "MAIN ENTRANCE", 12, -20.5, 4.55, 0.42, "t_white", depth=0.03)
    for x in (4.6, 19.4):
        for y in (-19.6, -16.4):
            m.cyl("t_trim", (x, y, 0.1), 0.24, 4.25, sides=20)
            m.cyl("t_ashlar", (x, y, 0.1), 0.34, 0.5, sides=20)
    for x in (7.0, 12.0, 17.0):
        m.box("lamp_panel", (x, -17.8, 4.28), (1.4, 0.5, 0.05))
        night_lamp(x, -17.8, 0.1, 4.0, halo=False)
    # the ambulance bay on the tower's left: a red canopy over three roller doors, white bollards, a hatched drive
    m.box("c_asphalt", (-16.0, -11.55, 0.02), (11.0, 12.9, 0.05))           # wide under the canopy, one lane out to the street
    m.box("c_asphalt", (-18.1, -23.0, 0.02), (6.8, 10.0, 0.05))
    lawn(m, -12.4, -23.0, 4.0, 9.8)                                        # the street lamp stands in this one
    for q in range(8):
        m.box("g_gold", (-20.6 + q * 1.35, -10.6, 0.048), (0.2, 2.6, 0.016), rot=(0, 0, math.radians(-40)))
    m.box("t_trim", (-16.0, -7.4, 4.35), (11.0, 4.6, 0.4))
    m.box("t_red", (-16.0, -9.74, 4.35), (11.04, 0.1, 0.95))
    text(m, "EMERGENCY", -16.0, -9.81, 4.35, 0.62, "t_white", depth=0.04)
    for x in (-21.0, -11.0):
        m.cyl("t_trim", (x, -9.2, 0.04), 0.2, 4.1, sides=18)
        m.cyl("g_gold", (x, -9.2, 0.04), 0.28, 1.0, sides=18)
    for x in (-19.3, -16.0, -12.7):
        m.box("t_trim", (x, -5.22, 1.75), (3.0, 0.16, 3.5))
        for k in range(10):
            m.box("t_steel", (x, -5.32, 0.2 + k * 0.33), (2.7, 0.06, 0.29))
        m.box("lamp_panel", (x, -7.3, 4.13), (1.2, 0.4, 0.05))
    night_lamp(-16.0, -7.6, 0.04, 3.9, halo=False)
    for x in (-17.65, -14.35):
        m.cyl("t_white", (x, -6.0, 0.04), 0.1, 1.0, sides=14)
        m.cyl("t_red", (x, -6.0, 0.72), 0.105, 0.16, sides=14)
    # the garden between them, and a paved front
    m.box("c_pave", (12.0, -21.6, 0.04), (26.0, 13.0, 0.08))
    lawn(m, -5.6, -15.0, 9.0, 18.5, [(-2.9, -6.6, "TreeA", 0.56), (2.6, 6.2, "TreeA", 0.52)])
    m.cyl("c_pave", (-5.6, -15.6, 0.12), 3.7, 0.1, sides=36)
    flower_round(m, -5.6, -15.6, 0.2, 1.6, seed=1)
    m.box("c_pave", (-2.4, -15.6, 0.13), (3.2, 1.7, 0.12))
    benches(m, -5.6, -12.75, 0.22, 1)
    slab_bench(m, -5.6, -18.5, 0.22, 2.0)
    for k in range(5):
        bush(m, -9.2 + k * 1.75, -7.1, 0.15, 0.72)
    for x in (1.6, 22.4):
        m.box("t_ashlar", (x, -22.8, 0.45), (2.6, 2.6, 0.76))
        bush(m, x, -22.8, 0.75, 1.15)
    for x in (6.6, 17.4):
        benches(m, x, -23.6, 0.08, 1)
        college_lamp(m, x + (3.0 if x > 12 else -3.0), -26.6, 0.08)


@landmark("LmHospital", "City Hospital")
def lm_hospital_in(m):
    hospital_outside(m)
    x0, x1, y0, y1 = hall(m, "LmHospital", 18, 30, 0.0, 4.6, [(-3.0, 2.6, 3.0)], outer="t_plaster", inner="t_white",
                          floor="t_floor_check", ceil="t_ceiling", T=0.4, cx=15.0, top=0.4,
                          lamps=[(14, -9.0, 3.8), (15, 2.0, 3.8), (15, 10.0, 3.6)])
    m.box("t_plaster", (12, 0, 5.0 + 3.5), (24, 30, 7.0))
    m.box("t_plaster", (3, -10, 2.5), (6, 10, 5.0))
    tile_floor(m, x0, x1, y0, y1, 0.02, step=0.6, mat="t_white", grout="t_wall_sage")   # pale vinyl tiles
    # inside: reception and waiting room, a pharmacy, then a ward of beds behind curtains and an exam room
    desk(m, 18.0, -9.5, 0.0, w=4.0, d=0.8, h=1.1, mat="t_white", top="t_wood", screens=2)
    for r in range(2):
        for k in range(6):
            chair(m, 8.0 + k * 0.6, -12.5 + r * 1.6, 0.0, rot=math.pi if r == 0 else 0.0, mat="t_blue")
    plant(m, 7.0, -14.0, 0.0, 1.0)
    m.box("t_white", (x1 - 0.6, -3.5, 0.55), (0.8, 4.0, 1.1))               # pharmacy counter
    shelves(m, x1 - 0.25, -3.5, 1.2, w=4.0, h=1.8, axis='y', seed=261, n=4)
    m.box("t_green", (x1 - 0.06, -3.5, 3.4), (0.04, 3.0, 0.6))
    wall_x(m, "t_white", -0.5, x0, x1, 0.0, 4.6, 0.2, [(10.0, 2.2, 2.8), (19.0, 2.2, 2.8)])
    wall_x(m, "t_white", 8.5, x0, x1, 0.0, 4.6, 0.2, [(15.0, 2.2, 2.8)])
    # B1487: the ward was slabs on dark blocks in a bare white room, with curtain rails hanging on nothing
    for k in range(4):                                            # ward: beds along both walls, curtain tracks
        for sx, bx, xw in ((-1, x0 + 1.25, x0), (1, x1 - 1.25, x1)):
            by = 1.5 + k * 1.8
            hospital_bed(m, bx, by, 0.0, sx, "t_blue" if (k + sx) % 2 else "t_wall_sage")
            m.box("t_wood", (xw - sx * 0.03, by, 1.55), (0.04, 1.3, 0.7))                  # headwall: panel, light, outlets
            m.box("lamp_panel", (xw - sx * 0.09, by, 1.78), (0.08, 0.7, 0.07))
            m.box("t_steel", (xw - sx * 0.06, by, 1.38), (0.03, 1.1, 0.09))
            for q in range(4):
                m.box("t_white", (xw - sx * 0.08, by - 0.42 + q * 0.28, 1.38), (0.012, 0.08, 0.06))
            m.box("t_wood", (bx + sx * 0.9, by + 0.64, 0.36), (0.4, 0.26, 0.68))           # bedside cabinet
            m.box("t_trim", (bx + sx * 0.9, by + 0.64, 0.715), (0.44, 0.3, 0.03))
            m.box("t_wood_old", (bx + sx * 0.695, by + 0.64, 0.48), (0.012, 0.22, 0.02))
            m.cyl("t_steel", (bx + sx * 0.9, by + 0.62, 0.73), 0.035, 0.11, sides=12, r1=0.04)
            ty = by - 0.9                                                                  # the track, on ceiling rods
            m.box("t_steel", (bx - sx * 0.02, ty, 2.5), (2.36, 0.05, 0.06))
            for u in (-1.0, 1.0):
                m.cyl("t_steel", (bx + u, ty, 2.5), 0.02, 2.08, sides=8)
            cloth = "t_wall_blue" if k % 2 else "t_wall_sage"
            for q in range(11):                                                            # heavy cloth in deep folds
                px, py = xw - sx * (0.17 + q * 0.084), ty + (0.022 if q % 2 else -0.022)
                m.cyl(cloth, (px, py, 0.3), 0.066, 2.1, sides=12, r1=0.05)
                m.cyl("t_steel", (px, ty, 2.39), 0.009, 0.09, sides=6)                     # its hook on the rail
            m.box(cloth, (xw - sx * 0.59, ty, 2.37), (0.93, 0.06, 0.09))                   # the stitched top band
            if k % 2:
                chair(m, bx - sx * 0.1, by + 0.9, 0.0, rot=-sx * math.pi / 2, mat="t_blue")
            else:                                                                          # drip stand
                ix, iy = bx + sx * 0.45, by - 0.64
                for a in range(5):
                    c_, s_ = math.cos(a * 1.2566), math.sin(a * 1.2566)
                    m.beam("t_steel", (ix, iy, 0.07), (ix + 0.13 * c_, iy + 0.13 * s_, 0.04), 0.02)
                m.cyl("t_steel", (ix, iy, 0.05), 0.013, 1.85, sides=8)
                m.box("t_steel", (ix, iy, 1.89), (0.24, 0.014, 0.014))
                m.box("t_pane", (ix + 0.1, iy, 1.75), (0.11, 0.04, 0.2))
                m.cyl("t_white", (ix + 0.1, iy, 1.2), 0.004, 0.46, sides=5)
    desk(m, 15.0, 3.6, 0.0, w=2.8, d=0.75, h=1.0, mat="t_wood", top="t_trim", screens=1)   # the nurses' station
    m.box("t_wall_sage", (15.0, 3.21, 0.5), (2.6, 0.03, 0.7))
    m.box("t_steel", (15.0, 3.21, 0.06), (2.8, 0.04, 0.12))
    text(m, "NURSES", 15.0, 3.18, 0.52, 0.24, "t_white", depth=0.01)
    chair(m, 14.4, 4.5, 0.0, rot=0.0, mat="t_blue")
    for q, mt in enumerate(("t_red", "t_blue", "t_green")):
        m.box(mt, (15.9 + q * 0.07, 3.7, 1.2), (0.05, 0.24, 0.3))                         # chart folders
    for sx, xw in ((-1, x0), (1, x1)):                                                     # sage dado round the ward
        m.box("t_wall_sage", (xw - sx * 0.012, 4.0, 0.6), (0.024, 8.8, 1.2))
    for yw, sg, gap in ((-0.4, 1, ((8.9, 11.1), (17.9, 20.1))), (8.4, -1, ((13.9, 16.1),))):
        a = x0
        for ga, gb in tuple(gap) + ((x1, x1),):
            m.box("t_wall_sage", ((a + ga) / 2, yw + sg * 0.012, 0.6), (ga - a, 0.024, 1.2))
            m.box("t_wood", ((a + ga) / 2, yw + sg * 0.03, 1.22), (ga - a, 0.05, 0.07))
            a = gb
    for k, px in enumerate((11.4, 18.6)):
        painting(m, px, 8.38, 2.2, 1.5, 1.0, axis='x', sgn=-1, seed=9 + k * 3, frame="t_wood")
    # exam room: a padded couch on a steel frame with a paper roll, a cabinet with doors, a sink with a tap
    for u in (-0.85, 0.85):
        for v in (-0.3, 0.3):
            m.cyl("t_steel", (15.0 + u, 12.0 + v, 0.0), 0.025, 0.62, sides=8)
    m.box("t_steel", (15.0, 12.0, 0.64), (1.96, 0.72, 0.05))
    m.box("t_steel", (15.0, 12.0, 0.2), (1.7, 0.6, 0.03))
    m.box("t_blue", (15.0, 12.0, 0.72), (2.0, 0.76, 0.11))
    m.box("t_white", (15.0, 12.0, 0.782), (1.98, 0.5, 0.012))
    m.cyl("t_white", (15.95, 11.75, 0.85), 0.055, 0.5, sides=12, rot=RXq(-90))
    m.box("t_white", (x1 - 0.4, 12.5, 0.9), (0.5, 2.0, 1.8))
    for q in range(4):
        m.box("t_trim", (x1 - 0.66, 11.75 + q * 0.5, 0.92), (0.02, 0.46, 1.62))
        m.box("t_steel", (x1 - 0.685, 11.75 + q * 0.5 + (0.17 if q % 2 == 0 else -0.17), 1.0), (0.02, 0.02, 0.18))
    m.box("t_white", (x0 + 0.35, 12.0, 0.42), (0.5, 0.8, 0.84))
    m.box("t_steel", (x0 + 0.35, 12.0, 0.86), (0.54, 0.84, 0.04))
    m.cyl("t_steel", (x0 + 0.16, 12.0, 0.88), 0.015, 0.24, sides=8)
    m.beam("t_steel", (x0 + 0.16, 12.0, 1.11), (x0 + 0.36, 12.0, 1.09), 0.025)
    for x, y in ((14, -9.0), (15, 2.0), (15, 10.0)):
        pendant(m, x, y, 4.6, drop=0.4, shade="t_white")
    # lobby detail (realism pass): a sage wainscot, signs, a TV and magazines, vending, wheelchairs, IV stands
    for sx, xx in ((-1, x0), (1, x1)):
        m.box("t_wall_sage", (xx - sx * 0.04, -8.0, 0.6), (0.03, 13.0, 1.2))
    for ua, ub in spans(6.5, 23.5, wall_doors('x', y0)):                      # B1452: not across the doors
        m.box("t_wall_sage", ((ua + ub) / 2, y0 + 0.04, 0.6), (ub - ua, 0.03, 1.2))
    for (x, y, s, word) in ((18.0, y0 + 0.06, 1, "RECEPTION"), (x1 - 0.06, -3.5, 0, "PHARMACY"), (10.0, -0.62, 0, "WARD")):
        if s:
            m.box("t_blue", (x, y, 3.4), (3.0, 0.04, 0.5)); text(m, word, x, y + 0.03, 3.4, 0.26, "t_white", depth=0.01)
        elif word == "WARD":
            m.box("t_blue", (x, y, 3.3), (2.2, 0.04, 0.45)); text(m, word, x, y - 0.03, 3.3, 0.24, "t_white", depth=0.01)
    m.box("g_black", (x0 + 0.08, -12.0, 2.4), (0.06, 1.4, 0.8))
    table(m, 11.0, -11.7, 0.0, w=0.8, d=0.5, h=0.45, top="t_wood")
    for k in range(3):
        m.box(("t_red", "t_blue", "t_white")[k], (10.8 + k * 0.2, -11.7, 0.47), (0.3, 0.22, 0.02))
    for k, mt in enumerate(("t_red", "t_blue")):
        m.box(mt, (x0 + 0.5, -6.0 + k * 1.0, 0.95), (0.8, 0.9, 1.9))
        m.box("t_glass", (x0 + 0.92, -6.0 + k * 1.0, 1.2), (0.04, 0.6, 0.9))
    for k in range(2):                                            # wheelchairs by the door
        wx = 9.0 + k * 0.8
        seat_at(wx, -14.25, 0.53, 0, 1, 0.5, 0.45, 0.53)              # B1491: backs to the wall, and you can sit
        m.box("t_blue", (wx, -14.3, 0.5), (0.5, 0.5, 0.06))
        m.box("t_blue", (wx, -14.55, 0.8), (0.5, 0.05, 0.5))
        for s in (-1, 1):
            m.cyl("g_black", (wx + s * 0.28, -14.3, 0.32), 0.3, 0.03, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    # second pass: suspended tile ceilings with lit panels in every room, wall handrails and corner guards, a
    # colored floor line from reception to the ward, a wall clock and two calm landscape prints in the waiting room
    for ya, yb in ((y0, -0.6), (-0.4, 8.4), (8.6, y1)):
        ceiling_grid(m, x0, x1, ya, yb, 4.6, step=1.2, lights=3)
    for sx, xx in ((-1, x0), (1, x1)):
        m.box("t_wood", (xx - sx * 0.08, (y0 + 8.4) / 2, 0.9), (0.05, 8.4 - y0 - 0.4, 0.08))
        for yy in (y0 + 0.15, -0.65, 8.35):
            m.box("t_iron", (xx - sx * 0.06, yy, 0.7), (0.04, 0.12, 1.4))
    m.box("t_green", (19.0, -2.85, 0.036), (0.25, 11.7, 0.006))        # above the tile layers (was hidden)
    m.box("t_blue", (21.0, -6.2, 0.036), (0.25, 5.2, 0.006))             # and a blue line to the pharmacy
    m.box("t_blue", (21.9, -3.7, 0.036), (2.0, 0.25, 0.006))
    m.box("t_wood", (18.0, -9.92, 0.92), (4.0, 0.04, 0.3))               # reception front: wood band, sage kick
    m.box("t_wall_sage", (18.0, -9.92, 0.1), (4.0, 0.04, 0.2))
    m.box("t_wood", (x1 - 0.6, -3.5, 1.12), (0.9, 4.1, 0.05))            # pharmacy counter top
    m.cyl("t_white", (16.0, -0.72, 3.4), 0.32, 0.04, sides=18, rot=RXq(90))
    m.box("g_black", (16.0, -0.78, 3.48), (0.03, 0.01, 0.2))
    m.box("g_black", (16.08, -0.78, 3.4), (0.16, 0.01, 0.03))
    for k, px in enumerate((7.4, 14.0)):
        painting(m, px, -0.62, 2.1, 1.4, 0.9, axis='x', sgn=-1, seed=3 + k * 3, frame="t_wood")
    return 54, 52, 35.0


# ---------------------------------------------------------------- Westgate Mall's shops (B1566, B1567, B1568)
SHOPS = {}                                          # shop counters that sell: landmarks.json "shopNames" and "shopsFlat"


def shop_point(name, x, y, z, hx, hy):
    """A shop that sells (B1568): the Shop button shows while you stand on its floor, hx and hy either side of (x, y), under
    this name (Economy.Store's lists)."""
    SHOPS.setdefault(CUR_LM[0], []).append((name, x, y, z, hx, hy))


# Counters that sell in the other landmarks (B1597): model -> (shop name, middle of the floor in front of the counter x, y,
# floor z, half its size across x and y). The names are the keys of Economy.Store's lists.
COUNTERS = {
    "LmMarketHall": [(f"Market Hall {w}", -20.0 + 8.0 * (k // 2), (-4.4, 4.4)[k % 2], 0.04, 2.6, 1.6)
                     for k, w in enumerate(("Fruit", "Vegetables", "Flowers", "Cheese", "Bread", "Fish", "Honey", "Eggs", "Spices", "Sausages"))]
                    + [("Market Hall Cafe", 20.6, 0.0, 0.04, 2.0, 3.2)],
    "LM_DeptStore": [("Hartwell Perfume", -5.6, -11.0, 0.0, 2.6, 5.4), ("Hartwell Jewelry", 5.6, -11.0, 0.0, 2.6, 5.4),
                     ("Hartwell Clothes", -16.5, -8.0, 0.0, 7.5, 9.0), ("Hartwell Clothes", 16.5, -8.0, 0.0, 7.5, 9.0),
                     ("Hartwell Shoes", -16.0, 8.5, 0.0, 8.0, 2.0), ("Hartwell Hats", 8.0, 8.5, 0.0, 5.0, 2.0),
                     ("Hartwell Gifts", 0.0, 4.0, 0.0, 2.8, 1.6), ("Hartwell Tea Room", 15.4, 15.4, 0.0, 8.8, 3.9)],
    "LM_OldTownHall": [("Old Horseshoe Tavern", 3.0, 3.6, 0.3, 3.6, 1.5)],
    "LM_ParkPavilion": [("Park Cafe", 2.0, 3.0, 0.6, 3.2, 1.5)],
    "LM_ArenaHall": [("Arena Cafe", 8.5, 4.9, 0.0, 3.2, 1.5)],
    "LM_Cinema": [("Cinema Refreshments", 0.0, -11.9, 0.0, 2.8, 1.5)],
    "LM_IceRink": [("Ice Rink Cocoa", 6.0, -16.5, 0.2, 1.3, 1.6)],
    "LM_CityPool": [("Pool Snack Bar", 0.0, 20.4, 0.2, 4.2, 1.4)],
    "LM_SportsCenter": [("Sports Center Snacks", -12.3, 6.2, 0.3, 1.3, 2.2)],
    "LM_TVTower": [("TV Tower Souvenirs", 4.7, 1.0, 1.0, 1.2, 2.6)],
    "LmStation": [("Station Newsstand", 16.0, -7.9, 0.0, 2.2, 1.4)],
    "LmBusDepot": [("Bus Terminal Coffee", 12.4, 21.9, 0.0, 1.8, 1.4)],
    "LmMuseum": [("Museum Gift Shop", 0.0, 13.8, 1.8, 7.0, 1.6)],
}


class MallShop:
    """One shop unit off the concourse: u runs from the shopfront to the back wall, v across the shop, z up."""
    def __init__(self, m, sx, yc, u0=8.15, depth=19.3, half=3.03, z=0.0):
        self.m, self.sx, self.yc, self.u0, self.D, self.H, self.z = m, sx, yc, u0, depth, half, z

    def at(self, u, v, z=0.0):
        return (self.sx * (self.u0 + u), self.yc + v, self.z + z)

    def box(self, mat, u, v, z, du, dv, dz):
        self.m.box(mat, self.at(u, v, z), (du, dv, dz))

    def cyl(self, mat, u, v, z, r, h, r1=None, sides=12):
        sides = min(sides, 6 if r < 0.06 else 8 if r < 0.12 else 12 if r < 0.3 else sides)       # small goods: few sides
        self.m.cyl(mat, self.at(u, v, z), r, h, sides=sides, **({} if r1 is None else {"r1": r1}))

    def beam(self, mat, a, b, w):
        self.m.beam(mat, self.at(*a), self.at(*b), w)

    def ball(self, mat, u, v, z, r, sides=12):
        sides = 6 if r < 0.06 else 8 if r < 0.16 else 10
        ball(self.m, mat, *self.at(u, v, z), r, sides=sides)

    def room(self, floor, wall, dado=None, trim="t_trim"):
        """The shop's own floor, wall color and skirting (or a panelled lower wall)."""
        self.box(floor, self.D / 2, 0, 0.022, self.D, 2 * self.H, 0.036)
        for v in (-self.H + 0.012, self.H - 0.012):
            self.box(wall, self.D / 2, v, 2.5, self.D, 0.024, 4.95)
            self.box(dado or trim, self.D / 2, v * 0.994, 0.55 if dado else 0.1, self.D, 0.03, 1.05 if dado else 0.14)
            if dado:
                self.box(trim, self.D / 2, v * 0.99, 1.1, self.D, 0.05, 0.06)
        self.box(wall, self.D - 0.02, 0, 2.5, 0.024, 2 * self.H, 4.95)
        self.box(dado or trim, self.D - 0.045, 0, 0.55 if dado else 0.1, 0.03, 2 * self.H, 1.05 if dado else 0.14)

    def till(self, u, v, body="t_wood_old", top="t_wood", w=1.8):
        self.m.box(body, self.at(u, v, 0.52), (0.6, w, 0.96))                                    # till counter
        self.box(top, u, v, 1.02, 0.72, w + 0.12, 0.05)
        self.box("t_steel", u, v + w * 0.25, 1.13, 0.34, 0.36, 0.16)
        self.box("t_white", u - 0.1, v + w * 0.25, 1.31, 0.03, 0.34, 0.22)
        self.box("lamp_glass", u + 0.085 - 0.17, v + w * 0.25, 1.31, 0.035, 0.3, 0.18)
        self.box("t_canvas", u, v - w * 0.25, 1.17, 0.2, 0.3, 0.24)                               # a paper bag

    def planks(self, side, u0, u1, zs, d=0.34, mat="t_wood", back=None):
        """Shelves along a side wall (side -1 or 1) or, with side 0, along the back wall from v = u0 to u1."""
        for z in zs:
            if side:
                self.box(mat, (u0 + u1) / 2, side * (self.H - 0.03 - d / 2), z, u1 - u0, d, 0.04)
            else:
                self.box(mat, self.D - 0.05 - d / 2, (u0 + u1) / 2, z, d, u1 - u0, 0.04)
        for e in (u0, u1) if side else ():
            self.box(mat, e, side * (self.H - 0.03 - d / 2), (zs[0] + zs[-1]) / 2, 0.04, d - 0.02, zs[-1] - zs[0] + 0.12)

    def along(self, side, u0, u1, step, d=0.34):
        """Places along such a shelf: (u, v, sign toward the room)."""
        n = int((u1 - u0) / step)
        for k in range(n):
            t = u0 + (k + 0.5) * (u1 - u0) / n
            yield (t, side * (self.H - 0.03 - d / 2)) if side else (self.D - 0.05 - d / 2, t)


def prints(S, us, z=3.5, w=1.7, h=1.05, seed=940):
    """Framed pictures up both side walls, over the goods."""
    for side in (-1, 1):
        for q, u in enumerate(us):
            painting(S.m, S.at(u, 0)[0], S.at(0, side * (S.H - 0.03))[1], z, w, h, axis='x', sgn=-side, seed=seed + q + 5 * (side > 0), frame="t_wood_old")


def mall_boots(S):
    prints(S, (4.0, 8.0, 12.0), z=3.3)
    S.room("t_wood", "g_cream", dado="t_wood_old")
    cols = ("g_leather", "g_tan", "t_wood_old", "g_black", "t_red")
    for side in (-1, 1):
        zs = (0.55, 1.15, 1.75)
        S.planks(side, 2.2, 13.8, zs)
        for j, z in enumerate(zs):
            for k, (u, v) in enumerate(S.along(side, 2.3, 13.7, 0.72)):
                mt = cols[(k // 2 + 2 * j + side) % 5]
                for e in (-0.1, 0.1):                                       # a pair: foot, heel, shaft and top band
                    S.box(mt, u + e, v - side * 0.03, z + 0.07, 0.1, 0.27, 0.09)
                    S.box("t_wood_old", u + e, v + side * 0.08, z + 0.03, 0.09, 0.08, 0.03)
                    S.cyl(mt, u + e, v + side * 0.06, z + 0.1, 0.05, 0.3 if j < 2 else 0.2, r1=0.062, sides=8)
    for u in (4.6, 8.8):                                                     # try-on benches on a rug, with mirrors
        S.box("t_red", u, 0, 0.044, 3.2, 1.7, 0.012)
        slab_bench(S.m, *S.at(u, 0), 2.2, fy=-1, mat="t_wood_old")
        S.box("t_wood_old", u + 2.1, 0, 0.36, 0.3, 0.62, 0.66)
        S.box("lamp_glass", u + 1.94, 0, 0.36, 0.03, 0.5, 0.5)
    for q in range(5):                                                       # boxes stacked at the back
        for j in range(5 - abs(q - 2)):
            S.box(("g_tan", "t_white", "t_canvas")[(q + j) % 3], S.D - 0.3, -2.3 + q * 0.62, 0.17 + j * 0.24, 0.36, 0.55, 0.22)
    S.till(15.6, 0.0)


def pony(S, u, v, z, s, mat, mane):
    """A plush pony on its feet, s metres tall at the ears."""
    for du in (-0.24, 0.24):
        for dv in (-0.1, 0.1):
            S.cyl(mat, u + du * s, v + dv * s, z, 0.07 * s, 0.42 * s, sides=8)
            S.cyl(mane, u + du * s, v + dv * s, z, 0.075 * s, 0.07 * s, sides=8)
    small = s < 0.5                                                          # a shelf-size one is a few plain shapes
    for q in () if small else (-0.2, 0.0, 0.2):
        S.ball(mat, u + q * s, v, z + 0.5 * s, 0.2 * s, sides=10)
    if small:
        S.ball(mat, u, v, z + 0.52 * s, 0.3 * s)
    S.beam(mat, (u + 0.24 * s, v, z + 0.55 * s), (u + 0.36 * s, v, z + 0.85 * s), 0.17 * s)
    S.ball(mat, u + 0.4 * s, v, z + 0.86 * s, 0.14 * s, sides=10)
    S.ball("g_cream", u + 0.52 * s, v, z + 0.81 * s, 0.09 * s, sides=8)
    for dv in () if small else (-0.07, 0.07):
        S.cyl(mat, u + 0.36 * s, v + dv * s, z + 0.95 * s, 0.035 * s, 0.1 * s, r1=0.005, sides=6)
        S.ball("t_iron", u + 0.5 * s, v + dv * 1.4 * s, z + 0.9 * s, 0.02 * s, sides=6)
    S.beam(mane, (u + 0.2 * s, v, z + 0.72 * s), (u + 0.32 * s, v, z + 1.0 * s), 0.07 * s)
    S.beam(mane, (u - 0.38 * s, v, z + 0.55 * s), (u - 0.48 * s, v, z + 0.2 * s), 0.07 * s)


def mall_toys(S):
    S.room("t_plaster", "t_wall_butter", dado="t_blue")
    bright = ("t_red", "t_blue", "t_green", "g_gold", "g_orange")
    for k, (u, v, r) in enumerate(((3.6, 1.2, 1.1), (6.6, -1.3, 1.2), (10.2, 1.1, 1.3), (13.4, -1.2, 1.1))):   # bright round rugs
        S.cyl(bright[k], u, v, 0.03, r, 0.022, sides=28)
    S.cyl("t_wood", 3.6, 1.2, 0.05, 0.85, 0.3, sides=24)                      # plush ponies on a round stand
    pony(S, 3.4, 1.45, 0.35, 0.9, "t_plaster_rose", "t_white")
    pony(S, 3.9, 0.9, 0.35, 0.6, "g_tan", "t_wood_old")
    S.cyl("t_wood", 6.6, -1.3, 0.05, 0.08, 0.5, sides=12)                     # a toy train running round a table
    S.cyl("t_green", 6.6, -1.3, 0.55, 1.05, 0.08, sides=28)
    annulus(S.m, "t_wood_old", *S.at(6.6, -1.3)[:2], 0.76, 0.86, 0.63, 0.65, n=28)
    for k in range(5):
        a = 0.55 * k
        S.box(("t_red", "t_blue", "g_gold", "t_green", "t_red")[k], 6.6 + 0.81 * math.cos(a), -1.3 + 0.81 * math.sin(a), 0.75, 0.2, 0.2, 0.17)
    S.cyl("t_iron", 7.41, -1.3, 0.83, 0.04, 0.12, sides=8)
    S.box("t_white", 6.6, -1.3, 0.76, 0.3, 0.4, 0.26)
    S.m.prism("t_roof_red", [(S.at(6.4, 0)[0], 0.89), (S.at(6.8, 0)[0], 0.89), (S.at(6.6, 0)[0], 1.08)], 'y', S.yc - 1.55, S.yc - 1.05)
    for j in range(4):                                                        # building blocks in a pyramid
        for q in range(4 - j):
            S.box(bright[(q + j) % 5], 10.2, 1.1 - 0.33 * (3 - j) / 2 + 0.33 * q, 0.2 + 0.3 * j, 0.29, 0.29, 0.29)
    pony(S, 13.4, -1.2, 0.19, 1.15, "t_white", "g_orange")                      # a rocking horse on its rockers
    for dv in (-0.16, 0.16):
        for q in range(6):
            a, b = -0.75 + 0.25 * q, -0.5 + 0.25 * q
            S.beam("t_red", (13.4 + a, -1.2 + dv, 0.08 + 0.2 * a * a), (13.4 + b, -1.2 + dv, 0.08 + 0.2 * b * b), 0.05)
    for side in (-1, 1):                                                      # cubbies with a different toy in each
        zs = (0.12, 0.72, 1.32, 1.92, 2.52)
        S.planks(side, 8.4 if side < 0 else 4.9, 16.2, zs, d=0.4, mat="t_white")
        for k in range(12 if side > 0 else 8):
            u0 = (4.9 if side > 0 else 8.4) + (k + 1) * (0.94 if side > 0 else 0.975)
            S.box("t_white", u0, side * (S.H - 0.23), 1.32, 0.04, 0.38, 2.4)
            for j in range(4):
                uu, vv, z, c = u0 - 0.47, side * (S.H - 0.23), zs[j] + 0.02, bright[(k + 2 * j) % 5]
                kind = (k + j) % 4
                if kind == 0:
                    S.ball(c, uu, vv, z + 0.2, 0.2)
                elif kind == 1:
                    S.box(c, uu, vv, z + 0.18, 0.6, 0.28, 0.36)
                    S.box("t_white", uu, vv - side * 0.145, z + 0.2, 0.4, 0.01, 0.2)
                elif kind == 2:
                    pony(S, uu - 0.05, vv, z, 0.42, ("g_tan", "t_white", "t_plaster_rose")[(k + j) % 3], c)
                else:
                    for q in range(3):
                        S.cyl(bright[(k + q) % 5], uu, vv, z + 0.12 * q, 0.17 - 0.045 * q, 0.12, sides=14)
    for k, (u, v) in enumerate(((2.8, -1.4), (5.2, 0.2), (8.4, 0.9), (11.8, -0.4), (14.8, 1.2))):   # kites on the ceiling
        S.m.prism(bright[k], [(S.at(u - 0.4, 0)[0], 3.9), (S.at(u, 0)[0], 4.4), (S.at(u + 0.4, 0)[0], 3.9), (S.at(u, 0)[0], 3.1)], 'y', S.yc + v, S.yc + v + 0.02)
        S.beam("t_white", (u, v + 0.01, 4.4), (u, v + 0.01, 4.98), 0.012)
        for q in range(3):
            S.box(bright[(k + q + 1) % 5], u, v + 0.01, 2.95 - 0.17 * q, 0.13, 0.015, 0.06)
    S.till(17.2, -0.6, body="t_red", top="t_white")


def shop_saddle(S, u, v, z, mat, pad, horn=False):
    """A saddle on its stand: a pad, a rounded seat between cantle and pommel, flaps and stirrups."""
    S.box("t_wood", u, v, z / 2, 0.1, 0.1, z)
    S.box("t_wood", u, v, 0.07, 0.5, 0.42, 0.06)
    rod(S.m, "t_wood", S.at(u - 0.36, v, z), S.at(u + 0.36, v, z), 0.09, 0.09, sides=12)
    S.box(pad, u, v, z + 0.1, 0.68, 0.32, 0.03)
    for e in (-1, 1):
        S.m.box(pad, S.at(u, v + e * 0.2, z - 0.05), (0.68, 0.025, 0.32), rot=(e * math.radians(14), 0, 0))
        S.m.box(mat, S.at(u, v + e * 0.225, z - 0.05), (0.42, 0.025, 0.4), rot=(e * math.radians(13), 0, 0))
        rod(S.m, mat, S.at(u, v + e * 0.17, z + 0.1), S.at(u, v + e * 0.28, z - 0.34), 0.013, 0.013, sides=5)
        S.box("t_steel", u, v + e * 0.285, z - 0.41, 0.12, 0.05, 0.02)
        for q in (-0.055, 0.055):
            S.box("t_steel", u + q, v + e * 0.285, z - 0.36, 0.014, 0.03, 0.1)
    rod(S.m, mat, S.at(u - 0.26, v, z + 0.14), S.at(u + 0.26, v, z + 0.14), 0.105, 0.105, sides=14)
    S.cyl(mat, u + 0.28, v, z + 0.09, 0.15, 0.21, r1=0.11, sides=14)
    S.cyl(mat, u - 0.27, v, z + 0.09, 0.11, 0.17, r1=0.07, sides=14)
    if horn:
        S.cyl(mat, u - 0.28, v, z + 0.25, 0.022, 0.09, sides=8)
        S.cyl(mat, u - 0.28, v, z + 0.33, 0.05, 0.025, sides=10)


def mall_saddlery(S):
    prints(S, (4.0, 8.0, 12.0), z=3.6, seed=960)
    S.room("t_wood_old", "t_wall_butter", dado="t_wood_old", trim="g_gold")
    S.box("t_green", 7.0, 0, 0.044, 10.0, 1.5, 0.012)
    for k, u in enumerate((3.2, 5.4, 7.6, 9.8)):
        for side in (-1, 1):
            shop_saddle(S, u, side * 1.35, 0.95, ("g_leather", "g_black", "g_tan", "t_wood_old")[(k + (side > 0)) % 4],
                        ("t_white", "t_blue", "t_red", "t_green")[(k + 2 * (side > 0)) % 4], horn=(k + (side > 0)) % 2 == 0)
    for side in (-1, 1):                                                       # bridles on brass hooks, halters between
        S.box("t_wood", 6.6, side * (S.H - 0.05), 2.35, 9.6, 0.05, 0.16)
        for k in range(12):
            u, v = 2.3 + k * 0.78, side * (S.H - 0.13)
            c = ("g_leather", "g_black", "g_tan", "t_blue")[(k + (side > 0)) % 4]
            S.box("g_gold", u, v + side * 0.03, 2.33, 0.04, 0.1, 0.04)
            for du in (-0.09, 0.09):
                S.beam(c, (u, v, 2.33), (u + du, v, 2.1), 0.022)
                S.beam(c, (u + du, v, 2.1), (u + du * 0.75, v, 1.62), 0.022)
                S.cyl("t_steel", u + du * 0.75, v, 1.58, 0.035, 0.012, sides=10)
            for z in (2.1, 1.82):
                S.box(c, u, v, z, 0.19, 0.024, 0.026)
            if k % 2:
                S.beam(c, (u - 0.07, v, 1.62), (u, v, 1.24), 0.016)
                S.beam(c, (u + 0.07, v, 1.62), (u, v, 1.24), 0.016)
    for side in (-1, 1):                                                       # folded rugs on oak rails
        for j in range(3):
            z = 0.7 + j * 0.55
            rod(S.m, "t_wood", S.at(12.2, side * 2.6, z), S.at(14.8, side * 2.6, z), 0.03, 0.03, sides=8)
            for q in range(4):
                c = ("t_red", "t_blue", "g_tan", "t_green", "t_plaster_rose")[(q + 2 * j + (side > 0)) % 5]
                for e in (-0.05, 0.05):
                    S.box(c, 12.55 + q * 0.62, side * 2.6 + e, z - 0.16, 0.54, 0.025, 0.36)
                S.box(c, 12.55 + q * 0.62, side * 2.6, z + 0.03, 0.54, 0.125, 0.025)
                S.box("t_white", 12.55 + q * 0.62, side * 2.6 - side * 0.066, z - 0.26, 0.545, 0.012, 0.04)
        for u in (12.15, 14.85):
            S.box("t_wood", u, side * 2.6, 0.92, 0.07, 0.3, 1.8)
    for q in range(7):                                                         # rosettes over the back shelf
        S.cyl("t_wood", S.D - 0.24, -2.4 + q * 0.8, 1.17, 0.02, 0.02, sides=6)
        c = ("t_red", "t_blue", "g_gold")[q % 3]
        for r, d in ((0.15, 0.0), (0.09, 0.02)):
            S.m.cyl(c if r > 0.1 else "t_white", S.at(S.D - 0.07 - d, -2.4 + q * 0.8, 2.5), r, 0.02, sides=16, rot=RY(90))
        for e in (-0.05, 0.05):
            S.box(c, S.D - 0.07, -2.4 + q * 0.8 + e, 2.27, 0.012, 0.06, 0.32)
    S.planks(0, -2.7, 2.7, (0.6, 1.15), d=0.4)
    for j, z in enumerate((0.62, 1.17)):                                       # tins, brushes and boots in rows
        for k, (u, v) in enumerate(S.along(0, -2.6, 2.6, 0.26)):
            if (k // 4 + j) % 2:
                S.cyl(("g_tan", "t_green", "t_red")[k // 4 % 3], u, v, z, 0.085, 0.15, sides=12)
                S.cyl("g_gold", u, v, z + 0.15, 0.088, 0.02, sides=12)
            else:
                S.box("t_wood", u, v, z + 0.07, 0.1, 0.2, 0.05)
                S.box("g_tan", u, v, z + 0.03, 0.09, 0.19, 0.05)
    S.till(16.6, 0.0)


def mall_books(S):
    prints(S, (4.7, 9.9), z=3.2, seed=970)
    S.room("t_weave_green", "g_cream", dado="t_wood_old")
    m = S.m
    for k, u in enumerate((3.4, 6.0, 8.6, 11.2)):                              # bookcases across the shop, an aisle down the middle
        for side in (-1, 1):
            x, y, _ = S.at(u, side * 1.95)
            for v in (0.93, 2.97):                                           # end boards, a board down the middle, shelves
                S.box("t_wood_old", u, side * v, 0.97, 0.9, 0.04, 1.88)
            S.box("t_wood_old", u, side * 1.95, 0.97, 0.03, 2.02, 1.88)
            for j in range(4):
                z = 0.12 + j * 0.45
                S.box("t_wood_old", u, side * 1.95, z, 0.88, 2.02, 0.035)
                for e in (-0.23, 0.23):                                       # books by their spines, with a gap here and there
                    for q in range(15):
                        r = (q * 7 + j * 5 + k * 3 + (e > 0) * 4 + side) % 11
                        if r == 10:
                            continue
                        h = 0.25 + 0.012 * r
                        S.box(("t_red", "t_blue", "g_tan", "t_green", "g_leather", "g_cream", "t_plaster_rose", "t_drum")[((q // 3) * 3 + j + k + r % 2) % 8],
                              u + e, side * (1.02 + q * 0.13), z + 0.018 + h / 2, 0.25, 0.1, h)
            S.box("t_wood_old", u, side * 1.95, 1.93, 0.98, 2.2, 0.06)
            S.box("t_green", u, side * 0.875, 1.6, 0.4, 0.02, 0.2)
    for j in range(3):                                                        # the tall case on the back wall
        S.planks(0, -3.0, 3.0, (0.12, 0.62, 1.12, 1.62, 2.12, 2.62), d=0.34, mat="t_wood_old") if j == 0 else None
    for j, z in enumerate((0.14, 0.64, 1.14, 1.64, 2.14)):
        for k, (u, v) in enumerate(S.along(0, -2.95, 2.95, 0.115)):
            h = 0.26 + 0.05 * ((k * 7 + j * 3) % 4)
            S.box(("t_red", "t_blue", "g_tan", "t_green", "g_leather", "g_cream", "t_plaster_rose")[(k * 5 + j * 2 + k // 9) % 7], u, v, z + h / 2, 0.22, 0.095, h)
    sofa(m, *S.at(14.0, -2.2), rot=math.pi, w=1.7, mat="g_leather")               # a reading corner under a lamp
    S.cyl("t_wood_old", 14.0, -0.95, 0.04, 0.34, 0.44, sides=18)
    S.box("t_red", 14.0, -0.95, 0.5, 0.2, 0.28, 0.05)
    S.box("t_blue", 14.03, -0.93, 0.55, 0.18, 0.26, 0.04)
    S.cyl("t_iron", 12.75, -2.6, 0.04, 0.15, 0.03, sides=14)
    S.cyl("t_iron", 12.75, -2.6, 0.06, 0.018, 1.5, sides=8)
    S.cyl("lamp_bulb", 12.75, -2.6, 1.5, 0.2, 0.24, r1=0.12, sides=16)
    S.box("t_wood", 14.6, 1.6, 0.42, 1.5, 0.9, 0.8)                             # new books laid out on a table
    for q in range(10):
        S.box(("t_red", "t_blue", "g_gold", "t_green")[q % 4], 14.05 + (q % 5) * 0.28, 1.38 + (q // 5) * 0.42, 0.85, 0.19, 0.27, 0.05 + 0.04 * (q % 3))
    S.till(17.0, 0.6)


def folded(S, u, v, z, mat, n, du=0.34, dv=0.42):
    for q in range(n):
        S.box(mat, u + 0.008 * (q % 2), v, z + 0.03 + q * 0.055, du, dv, 0.048)


def mall_shirts(S):
    S.room("t_wood", "g_cream")
    S.box("t_plaster_rose", S.D - 0.04, 0, 2.2, 0.02, 2 * S.H, 4.35)
    for k, u in enumerate((3.9, 7.0)):                                         # two islands of rails, and a stage of dress forms
        for side in (-1, 1):
            rack(S.m, *S.at(u, side * 1.75)[:2], 0.04, 2.2, seed=300 + k + 3 * side)
    S.cyl("t_white", 10.6, 0.0, 0.04, 1.25, 0.16, sides=32)
    S.cyl("g_gold", 10.6, 0.0, 0.17, 1.27, 0.03, sides=32)
    for k in range(3):
        a = 2.1 * k + 0.5
        mannequin(S.m, *S.at(10.6 + 0.7 * math.cos(a), 0.7 * math.sin(a))[:2], 0.2, ("t_plaster_rose", "t_blue", "t_green")[k], yaw=(math.pi / 2 if S.sx < 0 else -math.pi / 2), skirt=k != 1)
    for side in (-1, 1):                                                       # a rail along each wall with a shelf of folded knits over it
        S.beam("t_steel", (2.6, side * 2.72, 1.75), (9.2, side * 2.72, 1.75), 0.035)
        for q in range(4):
            S.box("t_steel", 2.6 + q * 2.2, side * 2.9, 1.75, 0.03, 0.4, 0.03)
        for q in range(44):
            c = ("t_white", "t_blue", "t_plaster_rose", "g_tan", "t_green", "t_red")[(q // 7 + (side > 0)) % 6]
            S.box(c, 2.75 + q * 0.148, side * 2.72, 1.32, 0.045, 0.42, 0.72)
        S.planks(side, 2.4, 9.4, (2.05,), d=0.4, mat="t_white")
        for q, (u, v) in enumerate(S.along(side, 2.5, 9.3, 0.55)):
            folded(S, u, v, 2.07, ("t_red", "g_cream", "t_blue", "t_green", "g_tan")[(q + (side > 0)) % 5], 2 + q % 3)
    for q in range(3):                                                         # fitting rooms with curtains, a mirror by them
        v0 = -2.95 + q * 1.3
        S.box("t_white", S.D - 0.85, v0 + 1.3, 1.15, 1.6, 0.06, 2.2)
        S.box("t_white", S.D - 1.65, v0 + 0.65, 2.28, 0.08, 1.3, 0.1)
        for e in range(6):
            S.cyl("t_plaster_rose", S.D - 1.65, v0 + 0.13 + e * 0.12, 0.12, 0.06, 2.1, sides=8)
    S.box("t_wood_old", 13.6, S.H - 0.09, 1.25, 1.0, 0.06, 2.1)
    S.box("lamp_glass", 13.6, S.H - 0.13, 1.25, 0.86, 0.03, 1.96)
    S.till(14.6, -1.6, body="t_white", top="t_wood")


def mall_jeans(S):
    S.room("c_concrete", "t_brick", trim="t_iron")
    blues = ("t_blue", "t_drum", "t_blue", "g_black", "t_drum")
    S.box("t_wood", 6.0, 0, 0.78, 4.2, 1.3, 0.08)                                # a long workbench of folded jeans
    for u in (4.1, 7.9):
        for v in (-0.5, 0.5):
            S.box("t_iron", u, v, 0.39, 0.08, 0.08, 0.7)
    S.box("t_iron", 6.0, 0, 0.22, 3.8, 0.05, 0.05)
    for q in range(9):
        for v in (-0.32, 0.32):
            folded(S, 4.25 + q * 0.44, v, 0.82, blues[(q + (v > 0)) % 5], 3 + (q * 5 + (v > 0)) % 4)
    for j in range(4):                                                         # a wall of cubbies in black pipe and planks
        S.planks(-1, 2.6, 14.2, (0.5 + j * 0.52,), d=0.42)
        for q, (u, v) in enumerate(S.along(-1, 2.7, 14.1, 0.6)):
            if j < 3 or q % 2:
                folded(S, u, v, 0.52 + j * 0.52, blues[(q // 3 + j) % 5], 3 + (q + j) % 4, du=0.42, dv=0.34)
    for u in (2.6, 5.5, 8.4, 11.3, 14.2):
        S.cyl("t_iron", u, -S.H + 0.42, 0.04, 0.03, 2.5, sides=8)
    S.beam("t_iron", (3.0, 2.62, 1.55), (10.0, 2.62, 1.55), 0.04)               # jeans hung by the waist
    for u in (3.0, 6.5, 10.0):
        S.cyl("t_iron", u, 2.62, 0.04, 0.025, 1.55, sides=8)
    for q in range(20):
        u, c = 3.2 + q * 0.34, blues[(q // 4) % 5]
        S.box(c, u, 2.62, 1.41, 0.07, 0.36, 0.2)
        for e in (-0.09, 0.09):
            S.box(c, u, 2.62 + e, 0.92, 0.06, 0.15, 0.82)
        S.box("g_leather", u - 0.038, 2.62, 1.49, 0.01, 0.36, 0.05)
    for q in range(3):                                                         # three pairs standing on crates
        u, v, c = 10.4 + q * 1.15, 0.2 - 0.5 * (q % 2), blues[q]
        S.box("t_wood", u, v, 0.24, 0.7, 0.7, 0.4)
        for e in (-0.1, 0.1):
            S.cyl(c, u, v + e, 0.46, 0.075, 0.78, r1=0.1, sides=12)
            S.box("t_white", u - 0.04, v + e, 0.46, 0.24, 0.1, 0.05)
        S.cyl(c, u, v, 1.2, 0.2, 0.24, r1=0.17, sides=14)
        S.cyl("g_leather", u, v, 1.4, 0.178, 0.05, sides=14)
    for q in range(3):
        S.box("t_iron", 4.0 + 2.0 * q, 0, 3.6, 0.03, 0.03, 2.7)
        S.cyl("t_iron", 4.0 + 2.0 * q, 0, 2.2, 0.24, 0.16, r1=0.06, sides=16)
        S.cyl("lamp_bulb", 4.0 + 2.0 * q, 0, 2.14, 0.09, 0.08, sides=10)
    S.till(15.8, 0.9, body="t_brick", top="t_wood")


def mall_gifts(S):
    S.room("t_wood", "t_plaster_rose", dado="t_white")
    for k, (u, v) in enumerate(((3.6, 1.3), (6.4, -1.3), (9.2, 1.3), (12.0, -1.3))):   # round tables in cloths, each with its own gifts
        S.cyl(("t_white", "t_blue", "g_cream", "t_green")[k], u, v, 0.05, 0.8, 0.72, r1=0.72, sides=24)
        S.cyl("t_white", u, v, 0.77, 0.74, 0.02, sides=24)
        for q in range(7):
            a, r = 0.9 * q, 0.5 if q else 0.0
            uu, vv = u + r * math.cos(a), v + r * math.sin(a)
            if k == 0:                                                       # snow globes
                S.cyl("t_wood_old", uu, vv, 0.79, 0.1, 0.07, sides=14)
                S.ball("t_pane", uu, vv, 0.95, 0.11, sides=14)
                S.box("t_white", uu, vv, 0.93, 0.05, 0.05, 0.12)
            elif k == 1:                                                     # wrapped boxes with ribbons
                h = 0.16 + 0.05 * (q % 3)
                S.box(("t_red", "g_gold", "t_green", "t_white")[q % 4], uu, vv, 0.79 + h / 2, 0.24, 0.24, h)
                S.box("t_white" if q % 4 < 3 else "t_red", uu, vv, 0.79 + h / 2, 0.05, 0.25, h + 0.012)
                S.box("t_white" if q % 4 < 3 else "t_red", uu, vv, 0.79 + h / 2, 0.25, 0.05, h + 0.012)
                S.ball("t_white" if q % 4 < 3 else "t_red", uu, vv, 0.82 + h, 0.05, sides=8)
            elif k == 2:                                                     # vases with flowers
                S.cyl(("t_blue", "t_green", "g_gold")[q % 3], uu, vv, 0.79, 0.05, 0.12, r1=0.09, sides=12)
                S.cyl(("t_blue", "t_green", "g_gold")[q % 3], uu, vv, 0.91, 0.09, 0.14, r1=0.035, sides=12)
                for e in range(3):
                    S.beam("t_green", (uu, vv, 1.03), (uu + 0.07 * math.cos(2.1 * e), vv + 0.07 * math.sin(2.1 * e), 1.25), 0.01)
                    S.ball(("t_red", "t_white", "g_orange")[(q + e) % 3], uu + 0.07 * math.cos(2.1 * e), vv + 0.07 * math.sin(2.1 * e), 1.27, 0.04, sides=8)
            else:                                                            # brass horses
                S.box("t_wood_old", uu, vv, 0.81, 0.24, 0.12, 0.04)
                pony(S, uu, vv, 0.83, 0.24, "g_gold", "g_gold")
    for side in (-1, 1):                                                       # glass cabinets lit from inside
        for q in range(4):
            u, v = 3.2 + q * 3.0, side * (S.H - 0.27)
            S.box("t_white", u, v, 0.3, 1.8, 0.42, 0.52)
            S.box("t_white", u, side * (S.H - 0.06), 1.45, 1.8, 0.04, 1.8)
            S.box("t_white", u, v, 2.38, 1.86, 0.46, 0.08)
            S.box("lamp_bulb", u, v, 2.33, 1.5, 0.06, 0.02)
            S.box("t_pane", u, side * (S.H - 0.47), 1.45, 1.76, 0.02, 1.76)
            for e in (-0.88, 0.88):
                S.box("g_gold", u + e, side * (S.H - 0.47), 1.45, 0.04, 0.04, 1.8)
            for z in (0.58, 1.15, 1.72):
                S.box("t_pane", u, v, z, 1.74, 0.36, 0.02)
                for e in range(5):
                    c = ("g_gold", "t_blue", "t_white", "t_red", "t_green")[(e + q + int(z * 2)) % 5]
                    uu = u - 0.68 + e * 0.34
                    if (e + q) % 2:
                        S.cyl(c, uu, v, z + 0.01, 0.07, 0.13, r1=0.1, sides=12)
                        S.cyl("t_white", uu, v, z + 0.14, 0.1, 0.02, sides=12)
                    else:
                        S.box(c, uu, v, z + 0.13, 0.2, 0.05, 0.24)
                        S.box("t_white", uu, v - side * 0.028, z + 0.13, 0.15, 0.01, 0.18)
    for q in range(3):
        painting(S.m, S.sx * (S.u0 + S.D - 0.03), S.yc - 1.9 + 1.9 * q, 2.3, 1.2, 0.9, axis='y', sgn=-S.sx, seed=910 + q)
    S.till(15.6, 0.0, body="t_white", top="g_gold")


def mall_phones(S):
    S.room("t_white", "t_white", trim="t_steel")
    for k, u in enumerate((4.0, 7.6, 11.2)):                                    # three long pale tables of phones on stands
        S.box("t_wood", u, 0, 0.92, 2.5, 1.05, 0.07)
        for e in (-1.05, 1.05):
            S.box("t_white", u + e, 0, 0.46, 0.08, 0.95, 0.86)
        for q in range(5):
            for v in (-0.3, 0.3):
                uu = u - 0.96 + q * 0.48
                S.box("t_steel", uu, v, 0.98, 0.1, 0.1, 0.05)
                if (k + q) % 5 == 4:                                         # a tablet among them
                    S.m.box("t_steel", S.at(uu, v, 1.12), (0.3, 0.02, 0.22), rot=((1 if v > 0 else -1) * math.radians(-22), 0, 0))
                    S.m.box("lamp_glass", S.at(uu, v * 1.05, 1.122), (0.27, 0.02, 0.19), rot=((1 if v > 0 else -1) * math.radians(-22), 0, 0))
                else:
                    S.m.box(("g_black", "t_blue", "t_red", "t_steel")[(q + k) % 4], S.at(uu, v, 1.09), (0.1, 0.02, 0.2), rot=((1 if v > 0 else -1) * math.radians(-22), 0, 0))
                    S.m.box("lamp_glass", S.at(uu, v * 1.05, 1.092), (0.086, 0.02, 0.18), rot=((1 if v > 0 else -1) * math.radians(-22), 0, 0))
        for e in (-0.6, 0.6):                                                # stools
            S.cyl("t_steel", u + e, 1.1, 0.04, 0.17, 0.03, sides=16)
            S.cyl("t_steel", u + e, 1.1, 0.06, 0.03, 0.58, sides=10)
            S.cyl("t_blue", u + e, 1.1, 0.64, 0.18, 0.06, sides=16)
            seat_at(*S.at(u + e, 1.1, 0.7), 0.0, -1.0, 0.36, 0.36, 0.66)
    for side in (-1, 1):                                                       # big lit pictures, and cases on pegs
        for q in range(3):
            u = 3.6 + q * 4.0
            S.box("t_steel", u, side * (S.H - 0.05), 2.3, 2.5, 0.05, 1.7)
            S.box("lamp_glass", u, side * (S.H - 0.08), 2.3, 2.4, 0.03, 1.6)
            c = ("t_blue", "g_orange", "t_green")[(q + (side > 0)) % 3]
            S.box("t_iron", u, side * (S.H - 0.1), 2.3, 0.72, 0.02, 1.36)
            S.box(c, u, side * (S.H - 0.112), 2.3, 0.64, 0.02, 1.24)
            for a in range(3):                                               # rows of little pictures on the screen
                for b in range(4):
                    S.box(("t_white", "g_gold", "t_plaster_rose", "t_white", "g_cream")[(a + 2 * b + q) % 5], u - 0.18 + a * 0.18, side * (S.H - 0.126), 1.9 + b * 0.24, 0.12, 0.02, 0.12)
            for j in range(2):
                for e in range(7):
                    S.box(("t_red", "t_blue", "t_green", "g_gold", "t_plaster_rose")[(e + q + 2 * j) % 5], u - 0.9 + e * 0.3, side * (S.H - 0.09), 0.72 + j * 0.42, 0.14, 0.05, 0.28)
    S.box("t_steel", S.D - 0.06, 0, 2.6, 0.05, 3.2, 1.6)
    S.box("lamp_glass", S.D - 0.09, 0, 2.6, 0.03, 3.1, 1.5)
    for q, h in enumerate((0.3, 0.5, 0.7, 0.95)):                               # signal bars on the big screen
        S.box("t_blue", S.D - 0.11, S.sx * (-0.6 + 0.4 * q), 2.05 + h / 2, 0.02, 0.26, h)
    S.till(15.2, 0.0, body="t_white", top="t_steel")


def mall_sports(S):
    S.room("t_wood", "t_white", dado="t_blue")
    S.cyl("t_blue", 11.0, 0, 0.03, 1.55, 0.02, sides=32)                         # a half court with a hoop at the back
    S.box("t_blue", 14.6, 0, 0.044, 6.6, 3.0, 0.012)
    for v in (-1.5, 1.5):
        S.box("t_white", 14.6, v, 0.047, 6.6, 0.06, 0.014)
    S.box("t_white", 11.3, 0, 0.047, 0.06, 3.0, 0.014)
    S.box("t_white", S.D - 0.75, 0, 3.4, 0.05, 1.7, 1.05)
    S.box("t_red", S.D - 0.785, 0, 3.22, 0.02, 0.6, 0.45)
    S.box("t_white", S.D - 0.795, 0, 3.22, 0.02, 0.5, 0.35)
    for v in (-0.4, 0.4):
        S.beam("t_steel", (S.D - 0.05, v, 3.4), (S.D - 0.74, v, 3.4), 0.06)
    annulus(S.m, "g_orange", *S.at(S.D - 1.05, 0)[:2], 0.21, 0.24, 3.0, 3.025, n=20)
    for q in range(10):
        a = 0.628 * q
        S.beam("t_white", (S.D - 1.05 + 0.22 * math.cos(a), 0.22 * math.sin(a), 3.0), (S.D - 1.05 + 0.13 * math.cos(a + 0.5), 0.13 * math.sin(a + 0.5), 2.62), 0.012)
    for k, u in enumerate((3.4, 6.0)):                                          # wire bins full of balls
        for v in (-1.7,):
            for du in (-0.55, 0.55):
                for dv in (-0.45, 0.45):
                    S.box("t_steel", u + du, v + dv, 0.55, 0.04, 0.04, 1.0)
            for z in (0.2, 0.62, 1.03):
                for dv in (-0.45, 0.45):
                    S.box("t_steel", u, v + dv, z, 1.1, 0.025, 0.025)
                for du in (-0.55, 0.55):
                    S.box("t_steel", u + du, v, z, 0.025, 0.9, 0.025)
            S.box("t_steel", u, v, 0.18, 1.1, 0.9, 0.03)
            for j in range(4):
                for q in range(12):
                    if j == 3 and q % 2:
                        continue
                    c = (("g_orange", "g_orange", "g_clay"), ("t_white", "t_red", "t_white"))[k][(q + j) % 3]
                    S.ball(c, u - 0.4 + (q % 4) * 0.265, v - 0.29 + (q // 4) * 0.29, 0.32 + 0.24 * j, 0.125, sides=10)
    S.planks(1, 2.4, 10.0, (0.4, 1.0, 1.6), d=0.4, mat="t_steel")                 # helmets, gloves and pads on steel
    for j, z in enumerate((0.42, 1.02, 1.62)):
        for q, (u, v) in enumerate(S.along(1, 2.5, 9.9, 0.48)):
            c = ("t_red", "t_blue", "t_white", "t_green", "g_gold")[(q // 2 + j) % 5]
            if j == 0:
                S.box(c, u, v, z + 0.13, 0.36, 0.26, 0.26)
                S.box("t_white", u, v - 0.14, z + 0.13, 0.24, 0.02, 0.1)
            elif j == 1:
                S.ball(c, u, v, z + 0.13, 0.13, sides=12)
                S.box("g_black", u, v - 0.12, z + 0.05, 0.2, 0.1, 0.03)
            else:
                S.cyl(c, u, v, z, 0.05, 0.28, sides=10)
                S.cyl("t_white", u, v, z + 0.28, 0.035, 0.05, sides=10)
    for q in range(9):                                                         # bats and racquets on the other wall
        u = 8.2 + q * 0.62
        if q % 2:
            rod(S.m, "t_wood", S.at(u, -S.H + 0.09, 1.2), S.at(u, -S.H + 0.09, 2.05), 0.02, 0.04, sides=8)
        else:
            S.m.cyl("t_red" if q % 4 else "t_blue", S.at(u, -S.H + 0.1, 1.95), 0.16, 0.03, sides=18, rot=RXq(90))
            S.m.cyl("t_white", S.at(u, -S.H + 0.118, 1.95), 0.135, 0.03, sides=18, rot=RXq(90))
            S.box("t_iron", u, -S.H + 0.09, 1.55, 0.035, 0.03, 0.5)
    S.box("t_iron", 10.7, -S.H + 0.05, 1.62, 6.0, 0.03, 0.05)
    for side in (-1, 1):                                                       # team pennants on a line
        S.beam("t_white", (1.0, side * (S.H - 0.06), 3.9), (17.0, side * (S.H - 0.06), 3.9), 0.02)
        for q in range(16):
            u0, y_ = 1.4 + q, S.at(0, side * (S.H - 0.05))[1]
            S.m.prism(("t_red", "t_blue", "g_gold", "t_green")[q % 4], [(S.at(u0 - 0.35, 0)[0], 3.89), (S.at(u0 + 0.35, 0)[0], 3.89), (S.at(u0, 0)[0], 3.1)], 'y', y_ - 0.01, y_ + 0.01)
        S.box("t_blue" if side < 0 else "t_red", 4.6, side * (S.H - 0.02), 2.35, 3.2, 0.03, 1.0)
        S.box("t_white", 4.6, side * (S.H - 0.03), 2.35, 3.0, 0.03, 0.1)
    slab_bench(S.m, *S.at(9.0, 0.6), 1.6)
    S.till(13.6, 2.0, body="t_blue", top="t_white", w=1.6)


def shop_hat(S, u, v, z, mat, band, western=True):
    S.cyl(mat, u, v, z, 0.19 if western else 0.15, 0.015, sides=18)
    if western:
        for e in (-1, 1):
            S.m.box(mat, S.at(u, v + e * 0.165, z + 0.03), (0.26, 0.07, 0.012), rot=(e * math.radians(32), 0, 0))
    S.cyl(mat, u, v, z + 0.01, 0.1, 0.11, r1=0.08, sides=14)
    S.cyl(band, u, v, z + 0.015, 0.103, 0.028, sides=14)


def mall_hats(S):
    prints(S, (4.4, 9.4), z=3.7, seed=980)
    S.room("t_wood_old", "t_wall_court", dado="t_white")
    cols = ("g_tan", "g_black", "g_cream", "t_wood_old", "t_red", "g_leather")
    for side in (-1, 1):                                                       # hats on little shelves all the way up
        for j in range(3):
            z = 1.3 + j * 0.48
            S.planks(side, 2.2, 12.6, (z,), d=0.38, mat="t_white")
            for q, (u, v) in enumerate(S.along(side, 2.3, 12.5, 0.66, d=0.38)):
                shop_hat(S, u, v, z + 0.02, cols[(q + 2 * j + (side > 0)) % 6], "t_wood_old" if q % 3 else "g_gold", western=(q + j) % 4 != 0)
    for u in (4.0, 7.2):                                                        # hat trees
        S.cyl("t_wood", u, 0.0, 0.04, 0.32, 0.04, sides=18)
        S.cyl("t_wood", u, 0.0, 0.06, 0.03, 1.8, sides=10)
        for j in range(3):
            for q in range(4):
                a = 1.571 * q + 0.5 * j
                du, dv, z = 0.34 * math.cos(a), 0.34 * math.sin(a), 0.8 + 0.42 * j
                S.beam("t_wood", (u, 0, z - 0.08), (u + du, dv, z), 0.025)
                shop_hat(S, u + du, dv, z, cols[(q + j) % 6], "g_gold" if q % 2 else "t_wood_old", western=q % 2 == 0)
    S.box("t_wood_old", 10.6, 0, 0.46, 1.5, 0.9, 0.84)                             # a dressing table with a mirror
    S.box("g_gold", 11.0, 0, 1.35, 0.05, 0.8, 0.9)
    S.box("lamp_glass", 10.97, 0, 1.35, 0.03, 0.7, 0.8)
    shop_hat(S, 10.3, 0.2, 0.89, "g_cream", "t_red")
    for q in range(6):                                                         # hat boxes
        S.cyl(("t_plaster_rose", "t_white", "t_blue")[q % 3], S.D - 0.45, -2.4 + (q % 3) * 0.62 + 0.1 * (q // 3), 0.04 + 0.3 * (q // 3), 0.26, 0.28, sides=20)
        S.cyl("g_gold", S.D - 0.45, -2.4 + (q % 3) * 0.62 + 0.1 * (q // 3), 0.26 + 0.3 * (q // 3), 0.268, 0.03, sides=20)
    S.till(15.0, 0.4, body="t_wood", top="t_white")


MALL_LAYOUT = {"BOOTS": mall_boots, "TOYS": mall_toys, "SADDLERY": mall_saddlery, "BOOKS": mall_books, "SHIRTS": mall_shirts,
               "JEANS": mall_jeans, "GIFTS": mall_gifts, "PHONES": mall_phones, "SPORTS": mall_sports, "HATS": mall_hats}


def mall_upper(S, kind):
    """A small upper shop: its counter in the window, and its own goods on the back wall (B1566)."""
    wall, wood = {"CANDLES": ("g_cream", "t_wood"), "TEA": ("t_green", "t_wood_old"), "PHOTO": ("t_white", "t_steel"), "ART": ("t_white", "t_wood"),
                  "TREATS": ("t_wall_butter", "t_wood"), "CAFE": ("t_wall_blue", "t_wood"), "MUSIC": ("t_red", "t_wood_old"), "OPTICS": ("t_white", "t_steel"),
                  "SWEETS": ("t_plaster_rose", "t_white"), "CARDS": ("g_cream", "t_white")}[kind]
    S.box(wall, S.D - 0.012, 0, 1.6, 0.024, 2 * S.H, 3.15)
    S.m.box(wood, S.at(0.36, -0.9, 0.5), (0.4, 1.4, 0.96))                                      # upper till
    S.box("t_trim", 0.36, -0.9, 1.0, 0.5, 1.5, 0.04)
    S.box("t_steel", 0.36, -0.5, 1.1, 0.3, 0.3, 0.16)
    bright = ("t_red", "t_blue", "t_green", "g_gold", "g_orange", "t_plaster_rose")
    if kind == "ART":
        for q in range(4):
            painting(S.m, S.at(S.D - 0.03, 0)[0], S.yc - 2.3 + q * 1.5, S.z + 1.7, 1.15, 0.9 if q % 2 else 1.3, axis='y', sgn=-S.sx, seed=930 + q, frame="t_wood")
        return
    if kind == "MUSIC":                                                       # guitars and fiddles on the wall
        for q in range(7):
            v, c = -2.5 + q * 0.83, ("t_wood", "g_orange", "g_black", "t_wood_old")[q % 4]
            for z, r in ((1.05, 0.2), (1.34, 0.15)):
                S.m.cyl(c, S.at(S.D - (0.13 if S.sx > 0 else 0.03), v, z), r, 0.1, sides=18, rot=RY(90))
            S.m.cyl("g_black", S.at(S.D - (0.14 if S.sx > 0 else 0.135), v, 1.24), 0.05, 0.012, sides=12, rot=RY(90))
            S.box("t_wood_old", S.D - 0.12, v, 1.8, 0.035, 0.06, 0.8)
            S.box("g_black", S.D - 0.12, v, 2.25, 0.04, 0.09, 0.16)
        return
    S.planks(0, -2.75, 2.75, (0.12, 0.6, 1.08, 1.56, 2.04), d=0.34, mat=wood)
    for j, z in enumerate((0.14, 0.62, 1.1, 1.58)):
        for k, (u, v) in enumerate(S.along(0, -2.7, 2.7, 0.3 if kind in ("CANDLES", "TEA", "SWEETS", "CARDS") else 0.42)):
            c = bright[(k + 2 * j) % 6]
            if kind == "CANDLES":
                h = 0.12 + 0.07 * ((k + j) % 3)
                S.cyl(("g_cream", "t_plaster_rose", "t_white", "t_red")[(k + j) % 4], u, v, z, 0.055, h, sides=12)
                S.cyl("lamp_bulb", u, v, z + h, 0.014, 0.05, r1=0.002, sides=6)
            elif kind == "TEA":
                S.cyl(c, u, v, z, 0.08, 0.2, sides=14)
                S.cyl("g_gold", u, v, z + 0.2, 0.083, 0.03, sides=14)
                S.box("t_white", u - 0.075, v, z + 0.1, 0.02, 0.09, 0.09)
            elif kind == "SWEETS":
                S.cyl(c, u, v, z, 0.09, 0.19, sides=14)
                S.cyl("t_pane", u, v, z, 0.1, 0.25, sides=14)
                S.cyl("t_steel", u, v, z + 0.25, 0.08, 0.04, sides=14)
            elif kind == "CARDS":
                S.m.box(c, S.at(u - 0.05, v, z + 0.14), (0.015, 0.18, 0.25))
                S.box("t_white", u - 0.062, v, z + 0.16, 0.012, 0.1, 0.1)
            elif kind == "PHOTO":
                if (k + j) % 3 == 0:                                          # a camera
                    S.box("g_black", u, v, z + 0.09, 0.12, 0.22, 0.15)
                    S.m.cyl("t_steel", S.at(u - (0.14 if S.sx > 0 else 0.06), v, z + 0.09), 0.055, 0.08, sides=14, rot=RY(90))
                    S.box("t_steel", u, v, z + 0.18, 0.08, 0.08, 0.04)
                else:
                    S.box("t_wood_old", u, v, z + 0.15, 0.03, 0.3, 0.28)
                    S.box("t_white", u - 0.017, v, z + 0.15, 0.01, 0.25, 0.23)
                    S.box(c, u - 0.023, v, z + 0.13, 0.01, 0.19, 0.12)
            elif kind == "TREATS":                                           # sacks and tins for horses
                if (k + j) % 2:
                    S.box("g_tan", u, v, z + 0.15, 0.2, 0.3, 0.3)
                    S.box("t_white", u - 0.105, v, z + 0.16, 0.01, 0.2, 0.16)
                    S.box("t_red", u, v, z + 0.31, 0.12, 0.2, 0.03)
                else:
                    S.cyl(c, u, v, z, 0.13, 0.24, sides=14)
                    S.cyl("t_white", u, v, z + 0.24, 0.133, 0.03, sides=14)
            elif kind == "CAFE":
                if j < 2:
                    for e in (-0.09, 0.09):
                        S.cyl("t_white", u, v + e, z, 0.04, 0.09, r1=0.055, sides=12)
                        S.cyl("t_white", u, v + e, z - 0.005, 0.075, 0.012, sides=12)
                else:
                    S.box(("g_tan", "t_wood_old", "t_green")[k % 3], u, v, z + 0.15, 0.13, 0.22, 0.3)
            else:                                                            # OPTICS: glasses on stands, and binoculars
                if (k + j) % 3 == 0:
                    for e in (-0.05, 0.05):
                        S.m.cyl("g_black", S.at(u - 0.1, v + e, z + 0.07), 0.042, 0.18, sides=7, rot=RY(90))
                else:
                    S.box("t_steel", u, v, z + 0.07, 0.03, 0.03, 0.14)
                    for e in (-0.06, 0.06):
                        S.m.cyl(("g_black", "t_red", "t_wood_old")[k % 3], S.at(u - 0.03, v + e, z + 0.16), 0.05, 0.012, sides=8, rot=RY(90))
                        S.m.cyl("t_blue", S.at(u - 0.035, v + e, z + 0.16), 0.04, 0.02, sides=8, rot=RY(90))
    if kind == "CAFE":                                                        # the coffee machine on the counter
        S.box("t_steel", 0.36, -1.25, 1.22, 0.36, 0.5, 0.4)
        S.box("g_black", 0.17, -1.25, 1.2, 0.02, 0.4, 0.14)


@landmark("LmMall", "Westgate Mall")
def lm_mall_in(m):
    quick_mesh(m)
    doors = [(0.0, 4.0, 3.4), (-6.0, 2.4, 3.0), (6.0, 2.4, 3.0)]
    x0, x1, y0, y1 = hall(m, "LmMall", 56, 44, 0.0, 11.5, doors, outer="t_ashlar", inner="t_wall_butter",
                          floor="t_plaster", ceil="t_hall_ceiling", T=0.5, cy=4.0, top=0.5,
                          lamps=[(0, -8.0, 9.0), (0, 8.0, 9.0), (0, 20.0, 7.0), (-10.5, 4.0, 8.6), (10.5, 4.0, 8.6), (0.0, -15.0, 4.5)])
    # big pale stone tiles with fine grout lines and a darker border, instead of the checkerboard every hall had
    for k in range(1, int((x1 - x0) / 1.6)):
        m.box("t_trim", (x0 + k * 1.6, (y0 + y1) / 2, 0.022), (0.03, y1 - y0, 0.004))
    for k in range(1, int((y1 - y0) / 1.6)):
        m.box("t_trim", (0, y0 + k * 1.6, 0.022), (x1 - x0, 0.03, 0.004))
    medallion(m, 0, -14.5, 0.0, 2.8)                                     # B1033: an inlaid stone compass by the doors
    m.box("c_concrete", (0, 4, 12.25), (56.6, 44.6, 0.5))
    wall_x(m, "t_glass", -18.3, -9.0, 9.0, 0.0, 14.0, 0.6, [(x, dw + 0.2, dh + 0.2) for x, dw, dh in doors])
    for sx in (-1, 1):                                            # the glass lantern over the atrium
        m.box("t_pane", (sx * 9.0, -14, 13.25), (0.1, 9.0, 1.5))
    m.box("t_pane", (0, -9.5, 13.25), (18.0, 0.1, 1.5))
    _P(m, "t_pane", (0, -14, 14), 18, 10, 3)
    mall_outside(m)                                                        # B1604
    for k in range(4):
        m.box("t_pane", (-18 + 12 * k, 12, 12.9), (6, 18, 1.2))
    # inside: a concourse between two rows of shops with lit name boards, a fountain, benches, palms and a food court
    SX, Y0, Y1, N = 8.0, -12.0, 20.0, 5
    step = (Y1 - Y0) / N
    signs = ("t_red", "t_blue", "t_green", "g_orange", "t_plaster_rose")
    names = (("BOOTS", "TOYS", "SADDLERY", "BOOKS", "SHIRTS"), ("JEANS", "GIFTS", "PHONES", "SPORTS", "HATS"))
    for sx in (-1, 1):
        ctr = [Y0 + (k + 0.5) * step for k in range(N)]
        # B1566: a window either side of each door, down to a low bulkhead (they were panes on a blank wall)
        wall_y(m, "t_wall_butter", sx * SX, Y0, Y1, 0.0, 0.55, 0.3, [(y, 3.0, 3.4) for y in ctr])
        wall_y(m, "t_wall_butter", sx * SX, Y0, Y1, 0.55, 5.0, 0.3, sorted([(y, 3.0, 2.85) for y in ctr] + [(y + e * 2.2, 1.2, 1.88) for y in ctr for e in (-1, 1)]))
        wall_x(m, "t_wall_butter", Y0, min(sx * SX, sx * (x1 - 0.01)), max(sx * SX, sx * (x1 - 0.01)), 0.0, 5.0, 0.3)
        wall_x(m, "t_wall_butter", Y1, min(sx * SX, sx * (x1 - 0.01)), max(sx * SX, sx * (x1 - 0.01)), 0.0, 5.0, 0.3)
        m.box("t_hall_ceiling", (sx * (SX + x1) / 2, (Y0 + Y1) / 2, 5.15), (x1 - SX, Y1 - Y0, 0.3))   # B1038: lit-looking
        for k in range(N):
            yc = ctr[k]
            if k:
                wall_x(m, "t_wall_butter", Y0 + k * step, min(sx * SX, sx * x1), max(sx * SX, sx * x1), 0.0, 5.0, 0.15)
            c = signs[(k + (sx > 0)) % 5]
            m.box("t_plaster", (sx * (SX - 0.2), Y0 + k * step, 2.5), (0.35, 0.5, 5.0))      # pilaster between shops
            for e in (-1, 1):                                                                # the shop windows
                yw = yc + e * 2.2
                m.box("t_pane", (sx * SX, yw, 1.49), (0.04, 1.2, 1.88))
                m.box("t_wood", (sx * (SX - 0.17), yw, 0.3), (0.05, 1.3, 0.5))
                for q in (-0.62, 0.62):
                    m.box("t_iron", (sx * (SX - 0.16), yw + q, 1.49), (0.06, 0.06, 1.94))
                for z in (0.55, 2.44):
                    m.box("t_iron", (sx * (SX - 0.16), yw, z), (0.06, 1.3, 0.06))
                m.box("lamp_bulb", (sx * (SX + 0.2), yw, 2.47), (0.06, 0.9, 0.04))
            for q in (-1.53, 1.53):                                                          # the door's frame
                m.box("t_iron", (sx * (SX - 0.17), yc + q, 1.7), (0.06, 0.07, 3.4))
            m.box("t_iron", (sx * (SX - 0.17), yc, 3.43), (0.06, 3.13, 0.07))
            # B1567: the big board over the door carries the shop's name (it was blank)
            m.box("t_trim", (sx * (SX - 0.19), yc, 4.2), (0.08, 4.5, 0.94))
            m.box(c, (sx * (SX - 0.24), yc, 4.2), (0.08, 4.34, 0.78))
            text_yaw(m, names[sx > 0][k], sx * (SX - 0.29), yc, 4.2, 0.46, "t_white", yaw=-sx * math.pi / 2, depth=0.02)
            S = MallShop(m, sx, yc)
            MALL_LAYOUT[names[sx > 0][k]](S)
            shop_point("Westgate " + names[sx > 0][k].capitalize(), *S.at(S.D / 2, 0.0), S.D / 2 + 0.2, S.H + 0.1)
    # B1033: a tiered fountain in dressed stone with a moulded rim and a brass spout, instead of rough cobbles
    m.cyl("t_plaster", (0, 2.0, 0.0), 3.0, 0.5, sides=32)                  # basin wall
    shade_disc(m, 0, 2.0, 0.0, 3.0)
    room_shade(m, -SX, SX, Y0, Y1, 0.0, walls="ew")                       # B1038: dimmer along the shopfronts
    m.cyl("t_trim", (0, 2.0, 0.5), 3.12, 0.1, sides=32)                    # moulded rim
    m.cyl("t_water", (0, 2.0, 0.62), 2.8, 0.04, sides=32)                  # water above the rim's inner edge
    m.cyl("t_plaster", (0, 2.0, 0.6), 0.45, 1.3, sides=16, r1=0.3)         # tapering column
    m.cyl("t_trim", (0, 2.0, 1.9), 0.3, 0.1, sides=16, r1=1.1)             # upper bowl
    m.cyl("t_plaster", (0, 2.0, 2.0), 1.1, 0.12, sides=24)
    m.cyl("t_water", (0, 2.0, 2.1), 1.0, 0.04, sides=24)
    m.cyl("t_plaster", (0, 2.0, 2.1), 0.16, 0.5, sides=12, r1=0.1)
    m.cyl("g_gold", (0, 2.0, 2.6), 0.1, 0.18, sides=10, r1=0.03)           # brass spout
    m.cyl("t_water", (0, 2.0, 2.78), 0.04, 0.35, sides=8, r1=0.12)         # the jet
    for y in (-8.0, 12.0):
        benches(m, -3.5, y, 0.0, 2, gap=7.0)
    for y in (-14.0, -4.0, 8.0, 16.0):
        for sx in (-1, 1):
            plant(m, sx * 5.6, y, 0.0, 1.5)                                  # B1452: leaves clear of the shop doors
    for k in range(8):                                            # food court at the back
        cafe_set(m, -21.0 + k * 6.0, 21.7, 0.0)
    for k, mt in enumerate(("t_red", "t_green", "g_orange")):
        # B1568: the food counters stand off the wall, with a cook behind each, a menu and hot dishes on top
        fx_ = -14.0 + k * 14.0
        m.box("t_wood", (fx_, y1 - 1.75, 0.55), (6.0, 0.7, 1.1))                                      # food counter
        m.box("t_steel", (fx_, y1 - 1.75, 1.12), (6.1, 0.8, 0.05))
        for q in range(5):
            m.box("t_white", (fx_ - 2.4 + q * 0.8, y1 - 1.75, 1.16), (0.5, 0.34, 0.03))
            if k == 0:
                m.cyl("g_orange", (fx_ - 2.4 + q * 0.8, y1 - 1.75, 1.175), 0.16, 0.03, sides=16)
                for e in range(4):
                    m.cyl("t_red", (fx_ - 2.4 + q * 0.8 + 0.08 * math.cos(1.6 * e), y1 - 1.75 + 0.08 * math.sin(1.6 * e), 1.2), 0.03, 0.012, sides=8)
            elif k == 1:
                for e in (-0.14, 0.0, 0.14):
                    m.cyl("g_gold", (fx_ - 2.4 + q * 0.8 + e, y1 - 1.82, 1.235), 0.06, 0.14, sides=12, rot=RXq(-90))
                    m.box("t_green", (fx_ - 2.4 + q * 0.8 + e, y1 - 1.75, 1.29), (0.05, 0.12, 0.03))
            else:
                m.cyl("t_red", (fx_ - 2.4 + q * 0.8, y1 - 1.75, 1.175), 0.09, 0.11, sides=16, r1=0.15)
                m.cyl("g_cream", (fx_ - 2.4 + q * 0.8, y1 - 1.75, 1.27), 0.135, 0.02, sides=16)
        m.box("t_pane", (fx_, y1 - 2.08, 1.36), (5.8, 0.02, 0.44))
        for q in range(12):                                                   # a striped awning on brackets over the counter
            m.box(mt if q % 2 == 0 else "t_white", (fx_ - 2.86 + q * 0.52, y1 - 1.0, 3.0), (0.52, 2.0, 0.04), rot=(math.radians(16), 0, 0))
            m.box(mt if q % 2 == 0 else "t_white", (fx_ - 2.86 + q * 0.52, y1 - 1.95, 2.62), (0.52, 0.04, 0.24))
        for e in (-2.9, 0.0, 2.9):
            m.beam("t_iron", (fx_ + e, y1 - 0.02, 2.45), (fx_ + e, y1 - 1.7, 2.75), 0.04)
        for e in (-1.9, 1.9):                                                 # ovens and shelves of cups on the wall behind
            m.box("t_steel", (fx_ + e, y1 - 0.2, 0.5), (1.6, 0.36, 0.96))
            m.box("g_black", (fx_ + e, y1 - 0.39, 0.6), (1.2, 0.02, 0.5))
            m.box("t_wood", (fx_ + e, y1 - 0.14, 1.6), (1.8, 0.26, 0.04))
            for q in range(6):
                m.cyl(("t_white", mt)[q % 2], (fx_ + e - 0.7 + q * 0.28, y1 - 0.14, 1.615), 0.07, 0.16, sides=10, r1=0.09)
        m.box(mt, (fx_, y1 - 2.115, 0.6), (5.6, 0.03, 0.7))
        shop_point(("Westgate Pizza", "Westgate Tacos", "Westgate Noodles")[k], fx_, y1 - 3.2, 0.0, 3.2, 2.0)
        m.box(mt, (-14.0 + k * 14.0, y1 - 0.1, 3.95), (6.0, 0.1, 1.0))
    for y in (-8.0, 8.0):
        pendant(m, 0, y, 11.5, drop=4.0, shade="g_gold")
        glow(m, 0, y, 0.08, 3.4)                                            # B1038: a warm pool below each pendant
    # realism pass: hanging shop name boards, mannequins in the windows, a mall map, carts, bins and food-court menus
    for sx in (-1, 1):
        for k in range(N):
            yc = Y0 + (k + 0.5) * step
            bx = sx * (SX - 1.4)
            m.box("t_trim", (bx, yc - 2.75, 3.9), (2.3, 0.07, 0.65))
            m.box(signs[(k + (sx > 0)) % 5], (bx, yc - 2.75, 3.9), (2.2, 0.1, 0.55))
            for e in (-0.9, 0.9):
                m.beam("t_iron", (bx + e, yc - 2.75, 4.22), (bx + e, yc - 2.75, 5.0), 0.015)
            m.beam("t_iron", (sx * (SX + 0.15), yc - 2.75, 5.0), (bx - sx * 1.1, yc - 2.75, 5.0), 0.06)     # from an arm on the shopfront (B1551)
            for e in (-1, 1):                                          # B1567: the name on both faces of the hanging sign
                text_yaw(m, names[sx > 0][k], bx, yc - 2.75 + e * 0.06, 3.9, 0.28, "t_white", yaw=0.0 if e < 0 else math.pi, depth=0.012)
            if names[sx > 0][k] in ("SHIRTS", "JEANS", "HATS", "BOOTS"):
                for e in (-1, 1):
                    mannequin(m, sx * (SX + 0.75), yc + e * 2.2, 0.036, signs[(k + 2 + (e > 0)) % 5], yaw=-sx * math.pi / 2, skirt=(k + (e > 0)) % 2 == 0)
            for q in range(2):                                    # lit ceiling panels in each shop
                m.box("lamp_bulb", (sx * (SX + (x1 - SX) * (0.3 + 0.4 * q)), yc, 4.98), (1.2, 0.6, 0.03))
                glow_rect(m, sx * (SX + (x1 - SX) * (0.3 + 0.4 * q)), yc, 0.08, 2.6, 2.0, layers=4)
    for sx in (-1, 1):                                                    # light strips along the concourse ceiling
        m.box("lamp_bulb", (sx * 4.0, (Y0 + Y1) / 2, 11.48), (0.4, Y1 - Y0 - 2.0, 0.03))
        glow_rect(m, sx * 4.0, (Y0 + Y1) / 2, 0.08, 3.2, Y1 - Y0 - 2.0)   # B1038: the strips' light along the floor
    for sx in (-1, 1):                                                    # lit shop window glow
        for k in range(N):
            glow(m, sx * (SX - 1.1), Y0 + (k + 0.5) * step, 0.08, 1.8)    # light spilling out of each shop window
    m.box("t_iron", (-3.0, -15.0, 1.0), (1.4, 0.15, 2.0))                    # mall map
    m.box("t_white", (-3.0, -15.08, 1.2), (1.2, 0.02, 1.4))
    for q in range(6):
        m.box(signs[q % 5], (-3.4 + (q % 3) * 0.4, -15.1, 0.8 + (q // 3) * 0.6), (0.3, 0.02, 0.4))
    text(m, "YOU ARE HERE", -3.0, -15.1, 1.75, 0.08, "t_red", depth=0.005)
    for k, (cy_, mt) in enumerate(((-4.0, "t_blue"), (14.0, "t_red"))):    # kiosk carts in the concourse
        m.box("t_wood", (3.5, cy_, 0.55), (2.0, 1.0, 1.0))
        for e in (-0.9, 0.9):
            m.cyl("t_iron", (3.5 + e, cy_, 1.05), 0.03, 1.2, sides=6)
        m.box(mt, (3.5, cy_, 2.3), (2.4, 1.4, 0.08))
        display(m, 3.5, cy_, 0.0, 1.6, 0.8, seed=360 + k)
    for y in (-10.0, 6.0, 18.0):
        for sx in (-1, 1):
            m.cyl("g_black", (sx * 5.8, y, 0.0), 0.25, 0.8, sides=10)
    for k, word in enumerate(("PIZZA", "TACOS", "NOODLES")):
        text(m, word, -14.0 + k * 14.0, y1 - 0.16, 3.95, 0.5, "t_white", depth=0.01)
    # B1038: the tall end wall over the food court (Unity stills: a bare butter wall): the mall's name in brass on a
    # dark band, a big clock, and two tall windows of daylight in iron frames
    m.box("g_black", (0, y1 - 0.08, 9.9), (13.0, 0.1, 1.2))
    text(m, "WESTGATE MALL", 0, y1 - 0.15, 9.9, 0.7, "g_gold", depth=0.02)
    clock(m, "LmMall", (0, y1 - 0.1, 7.4), '-y', 1.1)
    for wx in (-9.0, 9.0):
        m.box("t_iron", (wx, y1 - 0.07, 7.6), (2.9, 0.04, 4.4))
        m.box("lamp_glass", (wx, y1 - 0.09, 7.6), (2.6, 0.03, 4.1))
        for q in range(3):
            m.box("t_iron", (wx - 0.87 + q * 0.87, y1 - 0.11, 7.6), (0.05, 0.03, 4.1))
        m.box("t_iron", (wx, y1 - 0.11, 8.3), (2.6, 0.03, 0.05))
        glow(m, wx, y1 - 0.06, 7.6, 3.2, axis='y', sgn=-1, layers=6)       # daylight on the wall round it
    # B1033: an upper level of shops over the ground-floor ones, seen from the concourse: a walkway on the shop roofs
    # behind a glass balustrade with a steel handrail, a fascia under its edge, and a row of glazed upper shopfronts
    # with lit name boards, shelves of goods and a ceiling of light panels; and a long skylight down the concourse
    UZ, UX, UD = 5.3, 4.5, 2.0                                            # upper floor, walkway width, shop depth
    unames = (("CANDLES", "TEA", "PHOTO", "ART", "TREATS"), ("CAFE", "MUSIC", "OPTICS", "SWEETS", "CARDS"))
    for sx in (-1, 1):
        ex = sx * SX                                                      # the walkway edge over the concourse
        m.box("t_trim", (ex - sx * 0.1, (Y0 + Y1) / 2, UZ - 0.25), (0.3, Y1 - Y0, 0.6))     # fascia
        m.box("t_pane", (ex + sx * 0.15, (Y0 + Y1) / 2, UZ + 0.55), (0.03, Y1 - Y0, 1.0))  # balustrade
        m.box("t_iron", (ex + sx * 0.15, (Y0 + Y1) / 2, UZ + 1.08), (0.08, Y1 - Y0, 0.06))
        for q in range(int((Y1 - Y0) / 2.0) + 1):
            m.box("t_iron", (ex + sx * 0.15, Y0 + q * 2.0, UZ + 0.53), (0.05, 0.05, 1.06))
        for yy in (Y1,):                                                  # glass end of the walkway (the front end opens
            m.box("t_pane", (ex + sx * UX / 2, yy, UZ + 0.55), (UX, 0.03, 1.0))
            m.box("t_iron", (ex + sx * UX / 2, yy, UZ + 1.08), (UX, 0.08, 0.06))   # onto the escalator landing)
        escalator(m, sx, SX, UX, UZ, Y0)
        fx = sx * (SX + UX)                                               # the upper shopfronts' wall
        # B1452: each upper shop has a real door (1.6 m, at the shop's right) beside a glazed window on a bulkhead;
        # the whole front used to be glass, so no one could walk in. The window is a short cut (under 1.9 m tall)
        # in the upper band of the wall, so the doorway check only looks at the door.
        dgaps = [(Y0 + (k + 0.5) * step + 1.3, 1.6, 3.0) for k in range(N)]
        wall_y(m, "t_wall_butter", fx, Y0, Y1, UZ, UZ + 0.5, 0.3, dgaps)
        wall_y(m, "t_wall_butter", fx, Y0, Y1, UZ + 0.5, 11.5, 0.3,
               [(g, w_, 2.5) for g, w_, h_ in dgaps] + [(Y0 + (k + 0.5) * step - 0.9, 2.6, 1.8) for k in range(N)])
        bx_ = sx * (SX + UX + UD)
        m.box("t_wall_butter", (bx_, (Y0 + Y1) / 2, UZ + 1.6), (0.2, Y1 - Y0, 3.2))
        m.box("t_hall_ceiling", (sx * (SX + UX + UD / 2), (Y0 + Y1) / 2, UZ + 3.3), (UD + 0.3, Y1 - Y0, 0.2))
        m.box("t_plaster", (sx * (SX + UX + UD / 2), (Y0 + Y1) / 2, UZ + 0.01), (UD, Y1 - Y0, 0.02))
        for k in range(N + 1):
            wall_y_y = Y0 + k * step
            m.box("t_wall_butter", (sx * (SX + UX + UD / 2), wall_y_y, UZ + 1.6), (UD, 0.15, 3.2))
        for k in range(N):
            yc = Y0 + (k + 0.5) * step
            mt = signs[(k + 3 + (sx > 0)) % 5]
            yw, yd = yc - 0.9, yc + 1.3                                   # window and door centres
            m.box("t_wood", (fx - sx * 0.17, yw, UZ + 0.25), (0.04, 2.6, 0.5))       # bulkhead facing
            m.box("t_pane", (fx, yw, UZ + 1.4), (0.04, 2.6, 1.8))
            for e in (-1.3, 0.0, 1.3):
                m.box("t_iron", (fx - sx * 0.03, yw + e, UZ + 1.4), (0.05, 0.06, 1.8))
            m.box("t_iron", (fx - sx * 0.03, yw, UZ + 2.3), (0.06, 2.7, 0.08))
            for e in (-0.8, 0.8):                                         # the door's iron frame
                m.box("t_iron", (fx - sx * 0.17, yd + e, UZ + 1.5), (0.06, 0.06, 3.0))
            m.box("t_iron", (fx - sx * 0.17, yd, UZ + 3.0), (0.06, 1.66, 0.08))
            m.box(mt, (fx - sx * 0.18, yc, UZ + 3.75), (0.08, 3.6, 0.7))
            text_yaw(m, unames[sx > 0][k], fx - sx * 0.22, yc, UZ + 3.75, 0.3, "t_white", yaw=-sx * math.pi / 2, depth=0.01)
            m.box("lamp_bulb", (sx * (SX + UX + UD / 2), yc, UZ + 3.19), (1.0, 2.4, 0.02))
            S = MallShop(m, sx, yc, u0=SX + UX + 0.15, depth=UD - 0.25, z=UZ + 0.02)
            mall_upper(S, unames[sx > 0][k])
            shop_point("Westgate " + unames[sx > 0][k].capitalize(), *S.at(-0.1, 0.0), 2.1, 2.9)
    for sx in (-1, 1):                                                    # the walkway: stone tiles, benches and palms
        xa, xb = sorted((sx * (SX + 0.05), sx * (SX + UX - 0.02)))
        tile_floor(m, xa, xb, Y0 + 3.0, Y1, UZ + 0.005, step=1.5)
        room_shade(m, xa, xb, Y0 + 3.0, Y1, UZ - 0.02, bands=(0.2, 0.5, 0.9, 1.4), walls=("e" if sx > 0 else "w"))
        for yy in (-5.0, 9.0):
            benches(m, sx * (SX + 1.0), yy, UZ, 1, axis='y')
        for yy in (-8.0, 2.0, 15.0):
            plant(m, sx * (SX + 0.9), yy, UZ, 1.1)
    # B1038: the upper walkway lit like a real gallery: brass pendants down the walkway with warm pools on its tiles,
    # light spilling out of each upper shop, plaster pilasters and a cornice on the tall wall above the shopfronts,
    # and a mall map stand at the far end of each walkway
    for sx in (-1, 1):
        wx = sx * (SX + UX / 2)
        for yy in (-6.0, 4.0, 14.0):
            pendant(m, wx, yy, 11.5, drop=11.5 - UZ - 3.4, shade="g_gold")
            m.cyl("lamp_bulb", (wx, yy, UZ + 3.12), 0.3, 0.03, sides=14)
            glow(m, wx, yy, UZ + 0.08, 2.6)
        fx = sx * (SX + UX)
        for k in range(N):
            glow(m, fx - sx * 0.9, Y0 + (k + 0.5) * step, UZ + 0.08, 1.5)
        for k in range(N + 1):
            m.box("t_plaster", (fx - sx * 0.12, Y0 + k * step, (UZ + 3.3 + 11.5) / 2), (0.24, 0.5, 11.5 - UZ - 3.3))
        for zc, hc in ((UZ + 4.35, 0.18), (11.25, 0.3)):
            m.box("t_trim", (fx - sx * 0.1, (Y0 + Y1) / 2, zc), (0.2, Y1 - Y0, hc))
        my = Y1 - 1.2                                                     # the mall map stand
        for e in (-0.5, 0.5):
            m.box("t_iron", (wx + e, my, UZ + 0.8), (0.06, 0.06, 1.6))
        m.box("t_wood", (wx, my, UZ + 1.45), (1.3, 0.1, 1.0))
        m.box("t_white", (wx, my - 0.055, UZ + 1.4), (1.1, 0.02, 0.75))
        text(m, "MALL MAP", wx, my - 0.07, UZ + 1.7, 0.12, "t_red", depth=0.01)
        for q in range(4):
            m.box(signs[(q + (sx > 0)) % 5], (wx - 0.3 + 0.2 * q, my - 0.07, UZ + 1.3 - 0.05 * (q % 2)), (0.16, 0.01, 0.3))
    m.box("lamp_glass", (0, (Y0 + Y1) / 2, 11.47), (5.0, Y1 - Y0, 0.02))     # the skylight down the concourse
    for q in range(int((Y1 - Y0) / 1.6) + 1):
        m.box("t_iron", (0, Y0 + q * 1.6, 11.44), (5.2, 0.08, 0.08))
    for e in (-2.6, 0.0, 2.6):
        m.box("t_iron", (e, (Y0 + Y1) / 2, 11.42), (0.14 if e else 0.08, Y1 - Y0, 0.14 if e else 0.08))
    return 56, 50, 17.0


@landmark("LmCourthouse", "Courthouse")
def lm_courthouse_in(m):
    m.box("t_ashlar", (0, 3, 1.0), (46, 30, 2.0))
    x0, x1, y0, y1 = hall(m, "LmCourthouse", 40, 24, 2.0, 13.6, [(0.0, 3.0, 5.0), (-7.0, 2.0, 3.6), (7.0, 2.0, 3.6)],
                          outer="t_plaster", inner="t_wall_court", floor="t_floor_check", ceil="t_ceiling", T=0.6, cy=4.0,   # B1485: civic slate-blue plaster, not the cathedral's stone
                          top=0.4, base="t_ashlar", lamps=[(0, 4, 9.0), (-13, 4, 6.0), (13, 4, 6.0)])
    courthouse_outside(m)                                                  # B1602
    Z = 2.0
    for sx in (-1, 1):
        wall_y(m, "t_wall_court", sx * 8.0, y0, y1, Z, Z + 13.6, 0.4, [(2.0, 2.4, 3.2), (10.0, 2.4, 3.2)])   # B1485 (was B1467 ashlar)
    # the hall: a statue of Justice on a plinth, benches
    m.box("t_plaster", (0, 6.0, Z + 0.6), (1.6, 1.6, 1.2))
    m.box("t_trim", (0, 6.0, Z + 1.22), (1.8, 1.8, 0.08))
    # the great hall dressed (Blender check: tall bare walls): wood panelling to 3 m with a rail, plaster pilasters,
    # a cornice, "HALL OF JUSTICE" in gold on the back wall, two tall windows of daylight and marble slab floors
    tile_floor(m, x0, x1, y0, y1, Z + 0.02, step=1.6, grout="t_wood_old", dots="g_black")   # stone over the whole hall
    for sx in (-1, 1):
        xi = sx * 7.78
        segs_ = [(y0, 0.8), (3.2, 8.8), (11.2, y1)]
        for ya, yb in segs_:                                       # B1485: tall dark walnut panelling to 4 m
            m.box("t_wood_old", (xi, (ya + yb) / 2, Z + 2.0), (0.04, yb - ya, 4.0))
            m.box("t_wood", (xi - sx * 0.03, (ya + yb) / 2, Z + 4.04), (0.08, yb - ya, 0.12))
            m.box("t_wood", (xi - sx * 0.025, (ya + yb) / 2, Z + 1.0), (0.05, yb - ya, 0.08))
            m.box("t_wood", (xi - sx * 0.025, (ya + yb) / 2, Z + 0.08), (0.05, yb - ya, 0.16))
            n_ = max(1, int(round((yb - ya) / 1.2)))
            for q in range(n_ + 1):
                m.box("t_wood", (xi - sx * 0.025, ya + (yb - ya) * q / n_, Z + 2.0), (0.05, 0.08, 4.0))
        for py in (-4.5, 6.0, 14.0):
            if y0 < py < y1:
                m.box("t_plaster", (sx * 7.6, py, Z + 6.8), (0.35, 0.7, 13.6))
        m.box("t_trim", (sx * 7.7, (y0 + y1) / 2, Z + 13.3), (0.3, y1 - y0, 0.4))
    m.box("t_wood_old", (0, y1 - 0.03, Z + 2.0), (15.6, 0.04, 4.0))          # B1485: back wall panelling to 4 m
    m.box("t_wood", (0, y1 - 0.06, Z + 4.04), (15.6, 0.08, 0.12))
    for zz, hh_ in ((1.0, 0.08), (0.08, 0.16)):
        m.box("t_wood", (0, y1 - 0.055, Z + zz), (15.6, 0.05, hh_))
    for q in range(14):
        m.box("t_wood", (-7.8 + q * 1.2, y1 - 0.055, Z + 2.0), (0.08, 0.05, 4.0))
    m.box("g_black", (0, y1 - 0.05, Z + 9.6), (9.0, 0.04, 1.0))
    text(m, "HALL OF JUSTICE", 0, y1 - 0.08, Z + 9.6, 0.62, "g_gold", depth=0.02)
    for wx in (-4.5, 4.5):
        m.box("t_trim", (wx, y1 - 0.05, Z + 6.6), (2.0, 0.04, 4.8))
        m.box("lamp_glass", (wx, y1 - 0.08, Z + 6.6), (1.7, 0.03, 4.5))
        m.box("t_trim", (wx, y1 - 0.1, Z + 6.6), (0.06, 0.03, 4.5))
    # B1289: Justice as a robed marble figure (she was a cylinder with a drum for a head and a gold bar in Unity
    # still run 51701679494): a smooth robe that flares to the plinth, shoulders, a head with a gold blindfold, one
    # arm raised with brass scales and the other holding a sword point down
    jz = Z + 1.26
    prof = [(0.0, 0.42), (0.1, 0.4), (0.5, 0.33), (0.95, 0.26), (1.2, 0.22), (1.45, 0.27), (1.6, 0.25), (1.7, 0.1),
            (1.78, 0.07), (1.84, 0.12), (1.98, 0.13), (2.1, 0.1), (2.16, 0.0)]
    fine = []
    for (h0, r0), (h1, r1) in zip(prof, prof[1:]):
        for q in range(3):
            t = q / 3
            fine.append((h0 + (h1 - h0) * t, r0 + (r1 - r0) * (1 - math.cos(math.pi * t)) / 2))
    fine.append(prof[-1])
    smooth_lathe(m, "t_white", [(Vector((0, 6.0, jz + h)), r) for h, r in fine], sides=28)
    m.cyl("g_gold", (0, 6.0, jz + 1.95), 0.135, 0.05, sides=20)                   # blindfold
    rod(m, "t_white", (0.22, 6.0, jz + 1.55), (0.42, 6.0, jz + 1.95), 0.06, 0.05, sides=10)    # raised arm
    rod(m, "t_white", (0.42, 6.0, jz + 1.95), (0.46, 6.0, jz + 2.3), 0.05, 0.04, sides=10)
    rod(m, "g_gold", (0.46, 6.0, jz + 2.32), (0.46, 6.0, jz + 2.42), 0.012, 0.012, sides=6)
    m.box("g_gold", (0.46, 6.0, jz + 2.42), (0.9, 0.03, 0.03))                    # the beam of the scales
    for e in (-1, 1):
        for q in (-1, 1):
            rod(m, "g_gold", (0.46 + e * 0.43, 6.0, jz + 2.42), (0.46 + e * 0.43 + q * 0.1, 6.0, jz + 2.12), 0.005, 0.005, sides=4)
        m.cyl("g_gold", (0.46 + e * 0.43, 6.0, jz + 2.08), 0.13, 0.04, sides=16, r1=0.1)   # pans
    rod(m, "t_white", (-0.22, 6.0, jz + 1.55), (-0.32, 6.0, jz + 1.05), 0.06, 0.05, sides=10)  # lowered arm
    rod(m, "g_gold", (-0.34, 6.0, jz + 1.2), (-0.34, 6.0, jz + 0.1), 0.025, 0.006, sides=6)    # sword blade
    m.box("g_gold", (-0.34, 6.0, jz + 1.08), (0.04, 0.22, 0.03))                  # its cross guard
    m.box("t_wood_old", (0, 6.0, Z + 0.05), (1.75, 1.75, 0.1))                    # plinth foot
    m.box("g_gold", (0, 6.0 - 0.81, Z + 0.7), (0.8, 0.01, 0.2))
    text(m, "JUSTICE", 0, 6.0 - 0.82, Z + 0.7, 0.11, "g_black", depth=0.005)
    benches(m, -3.0, -2.0, Z, 2, gap=6.0)
    runner(m, 0, 2.0, Z, 3.0, 14.0, field="t_blue")                        # B1485: woven blue, not the cathedral's red
    # B1488: the courtroom (right). It had floating bench seats, a front jury row hanging above the floor, a table
    # inside the jury box and a judge facing the wall. Now: pews each side of an aisle, a bar with a gate, counsel
    # tables, a jury box with a raised back row, a witness stand and a panelled bench under the seal
    cx0, yb = 8.2, y1 - 2.27
    for at_, ax, a0, a1, sg, gp in ((x1, 'y', y0, y1, -1, ()), (cx0, 'y', y0, y1, 1, ((2.0, 2.4), (10.0, 2.4))),
                                    (y1, 'x', cx0, x1, -1, ()), (y0, 'x', cx0, x1, 1, ())):
        wainscot(m, ax, at_, a0, a1, Z, h=2.65, sgn=sg, panel=1.2, gaps=gp)
    pews(m, 9.0, 11.8, -5.2, 5, Z, step=1.25)
    pews(m, 13.4, 18.9, -5.2, 5, Z, step=1.25)
    runner(m, 12.6, -1.3, Z, 1.3, 9.4, field="t_green", motif=False)
    for ra, rb in ((8.3, 11.9), (13.3, 19.2)):                       # the bar: turned balusters under a broad rail
        m.box("t_wood_old", ((ra + rb) / 2, 3.8, Z + 0.93), (rb - ra, 0.14, 0.07))
        m.box("t_wood_old", ((ra + rb) / 2, 3.8, Z + 0.1), (rb - ra, 0.1, 0.12))
        n_ = int((rb - ra) / 0.16)
        for q in range(n_ + 1):
            u = ra + 0.04 + (rb - ra - 0.08) * q / n_
            m.cyl("t_wood", (u, 3.8, Z + 0.16), 0.028, 0.37, sides=8, r1=0.018)
            m.cyl("t_wood", (u, 3.8, Z + 0.53), 0.018, 0.37, sides=8, r1=0.028)
    for u, sg in ((11.9, -1), (13.3, 1)):                            # gate posts, the two leaves swung open
        m.box("t_wood_old", (u, 3.8, Z + 0.54), (0.14, 0.16, 1.08))
        m.box("t_wood", (u, 4.2, Z + 0.55), (0.04, 0.62, 0.6))
        m.box("t_wood_old", (u, 4.2, Z + 0.88), (0.06, 0.66, 0.06))
    for tx in (10.4, 14.8):                                          # counsel tables, facing the bench
        table(m, tx, 6.6, Z, w=2.2, d=0.95, top="t_wood", legs="t_wood")
        for q in (-0.55, 0.55):
            chair(m, tx + q, 5.75, Z, rot=math.pi, mat="g_leather")
            m.box("t_white", (tx + q, 6.55, Z + 0.765), (0.22, 0.3, 0.012))
        m.cyl("g_gold", (tx, 6.8, Z + 0.76), 0.06, 0.02, sides=12)
        m.cyl("g_gold", (tx, 6.8, Z + 0.78), 0.012, 0.28, sides=8)
        m.cyl("t_green", (tx, 6.8, Z + 1.04), 0.13, 0.1, sides=14, r1=0.07)
    m.box("t_wood_old", (x1 - 0.75, 7.75, Z + 0.15), (1.5, 4.7, 0.3))                      # jury box: raised back row
    for r, (jx, jz) in enumerate(((x1 - 0.85, Z + 0.3), (x1 - 1.95, Z))):
        for q in range(6):
            chair(m, jx, 6.0 + q * 0.7, jz, rot=-math.pi / 2, mat="g_leather")
    m.box("t_wood_old", (x1 - 2.6, 7.75, Z + 0.46), (0.07, 4.7, 0.92))
    m.box("t_wood", (x1 - 2.6, 7.75, Z + 0.95), (0.2, 4.8, 0.06))
    for q in range(4):
        m.box("t_wood", (x1 - 2.645, 5.4 + 0.59 + q * 1.175, Z + 0.48), (0.025, 0.95, 0.58))
    m.box("t_wood_old", (x1 - 1.35, 5.4, Z + 0.46), (2.5, 0.07, 0.92))
    m.box("t_wood", (x1 - 1.35, 5.4, Z + 0.95), (2.6, 0.16, 0.06))
    m.box("t_wood_old", (10.4, 11.4, Z + 0.1), (1.5, 1.4, 0.2))                            # witness stand
    chair(m, 10.4, 11.5, Z + 0.2, rot=0.0, mat="g_leather")
    m.box("t_wood_old", (10.4, 10.74, Z + 0.62), (1.5, 0.07, 0.84))
    m.box("t_wood", (10.4, 10.695, Z + 0.62), (1.2, 0.025, 0.54))
    m.box("t_wood", (10.4, 10.74, Z + 1.07), (1.6, 0.2, 0.06))
    for u in (9.68, 11.12):
        m.box("t_wood_old", (u, 11.35, Z + 0.62), (0.07, 1.2, 0.84))
        m.box("t_wood", (u, 11.35, Z + 1.07), (0.14, 1.25, 0.06))
    m.box("t_wood_old", (14.0, y1 - 1.4, Z + 0.25), (8.0, 2.6, 0.5))                       # the dais, a step each end
    for u in (9.8, 18.2):
        m.box("t_wood_old", (u, y1 - 1.0, Z + 0.125), (0.4, 1.4, 0.25))
    m.box("t_wood_old", (14.0, y1 - 1.8, Z + 1.05), (5.0, 0.9, 1.6))                       # the judge's bench
    m.box("t_wood", (14.0, y1 - 1.83, Z + 1.88), (5.3, 1.1, 0.08))
    m.box("t_wood", (14.0, y1 - 2.29, Z + 1.79), (5.14, 0.1, 0.1))
    m.box("t_wood", (14.0, y1 - 2.29, Z + 0.62), (5.14, 0.1, 0.24))
    for q in range(6):
        m.box("t_wood", (11.56 + q * 0.976, y1 - 2.28, Z + 1.2), (0.13, 0.08, 1.1))
    for q in range(5):
        if q != 2:
            m.box("t_wood", (12.05 + q * 0.976, y1 - 2.265, Z + 1.22), (0.62, 0.04, 0.72))
    m.box("g_black", (14.0, y1 - 2.27, Z + 1.24), (0.8, 0.05, 0.3))
    text(m, "JUDGE", 14.0, y1 - 2.3, Z + 1.24, 0.2, "g_gold", depth=0.01)
    chair(m, 14.0, y1 - 0.75, Z + 0.5, rot=0.0, mat="g_leather")
    m.box("g_leather", (14.0, y1 - 0.51, Z + 1.35), (0.62, 0.09, 0.95))                    # its tall padded back
    m.box("t_wood_old", (14.0, y1 - 0.45, Z + 1.35), (0.72, 0.05, 1.08))
    m.cyl("t_wood", (14.75, y1 - 1.95, Z + 1.92), 0.09, 0.03, sides=14)                     # gavel on its block
    m.cyl("t_wood_old", (14.69, y1 - 1.95, Z + 1.99), 0.04, 0.13, sides=12, rot=RY(90))
    m.beam("t_wood_old", (14.75, y1 - 1.95, Z + 1.99), (14.93, y1 - 1.8, Z + 1.96), 0.022)
    m.box("g_leather", (13.2, y1 - 1.85, Z + 1.96), (0.3, 0.42, 0.08))
    m.cyl("g_gold", (14.0, y1 - 0.05, Z + 5.0), 0.95, 0.05, sides=36, rot=RXq(90))          # the seal: scales on blue
    m.cyl("t_blue", (14.0, y1 - 0.08, Z + 5.0), 0.84, 0.05, sides=36, rot=RXq(90))
    ys = y1 - 0.15
    m.beam("g_gold", (14.0, ys, Z + 4.5), (14.0, ys, Z + 5.5), 0.045)
    m.beam("g_gold", (13.55, ys, Z + 5.38), (14.45, ys, Z + 5.38), 0.04)
    m.box("g_gold", (14.0, ys, Z + 4.48), (0.46, 0.04, 0.06))
    for u in (-0.42, 0.42):
        for e in (-0.14, 0.14):
            m.beam("g_gold", (14.0 + u, ys, Z + 5.37), (14.0 + u + e, ys, Z + 4.98), 0.016)
        m.box("g_gold", (14.0 + u, ys, Z + 4.96), (0.34, 0.05, 0.05))
    for q in range(4):                                               # tall windows of daylight with glazing bars
        y = -4.0 + q * 5.0
        m.box("t_trim", (x1 - 0.04, y, Z + 6.0), (0.06, 1.8, 5.4))
        m.box("lamp_glass", (x1 - 0.07, y, Z + 6.0), (0.02, 1.5, 5.0))
        m.box("t_trim", (x1 - 0.09, y, Z + 6.0), (0.03, 0.06, 5.0))
        for zz in (4.75, 6.0, 7.25):
            m.box("t_trim", (x1 - 0.09, y, Z + zz), (0.03, 1.5, 0.05))
        m.box("t_trim", (x1 - 0.1, y, Z + 3.27), (0.2, 2.0, 0.08))
    for s, mt in ((-1, "t_blue"), (1, "t_red")):
        m.cyl("g_gold", (14.0 + s * 3.4, y1 - 0.6, Z + 0.5), 0.03, 2.8, sides=8)
        m.box(mt, (14.0 + s * 3.4 + 0.45, y1 - 0.6, Z + 2.8), (0.9, 0.02, 0.6))
    m.cyl("t_wood_old", (14.0, y1 - 0.05, Z + 7.6), 0.56, 0.05, sides=28, rot=RXq(90))
    m.cyl("t_white", (14.0, y1 - 0.08, Z + 7.6), 0.5, 0.04, sides=28, rot=RXq(90))
    for q in range(12):
        a = q * math.pi / 6
        m.box("g_black", (14.0 + 0.42 * math.sin(a), y1 - 0.13, Z + 7.6 + 0.42 * math.cos(a)), (0.035, 0.012, 0.06))
    m.beam("g_black", (14.0, y1 - 0.13, Z + 7.6), (14.0, y1 - 0.13, Z + 7.95), 0.025)
    m.beam("g_black", (14.0, y1 - 0.13, Z + 7.6), (13.8, y1 - 0.13, Z + 7.72), 0.03)
    for px in (11.0, 17.0):
        pendant(m, px, 4.0, Z + 13.6, drop=6.0, shade="g_gold")
    for k in range(3):                       # portraits of past judges in the hall (were blank canvases in Unity)
        painting(m, -8.0 + 0.24, -3.0 + k * 5.0, Z + 4.2, 1.0, 1.4, axis='y', sgn=1, seed=2 + 3 * k, frame="g_gold")
        if k:
            painting(m, 8.0 - 0.24, -3.0 + k * 5.0, Z + 4.2, 1.0, 1.4, axis='y', sgn=-1, seed=11 + 3 * k, frame="g_gold")
    for sx in (-1, 1):                       # a moulded band halfway up the tall plaster walls, and two flags
        m.box("t_trim", (sx * 7.74, (y0 + y1) / 2, Z + 7.4), (0.12, y1 - y0, 0.22))
        m.box("t_trim", (sx * 7.72, (y0 + y1) / 2, Z + 7.15), (0.08, y1 - y0, 0.08))
        m.cyl("g_gold", (sx * 3.2, y1 - 0.6, Z), 0.03, 3.0, sides=6)
        m.cyl("g_gold", (sx * 3.2, y1 - 0.6, Z + 3.0), 0.07, 0.12, sides=8)
        m.box(("t_blue", "t_red")[sx > 0], (sx * 3.2 + 0.48, y1 - 0.6, Z + 2.55), (0.9, 0.02, 0.6))
    # B1490: the clerk's office (left) was a plank counter that nobody stood at in a bare blue room. The counter now
    # runs the width of the room in front of the three clerks, with files behind it and a waiting side by the door
    wx1 = -8.2
    for at_, ax, a0, a1, sg, gp in ((x0, 'y', y0, y1, 1, ()), (wx1, 'y', y0, y1, -1, ((2.0, 2.4), (10.0, 2.4))),
                                    (y1, 'x', x0, wx1, -1, ()), (y0, 'x', x0, wx1, 1, ())):
        wainscot(m, ax, at_, a0, a1, Z, h=1.5, sgn=sg, panel=1.2, gaps=gp)
    cw = wx1 - x0 - 0.3
    ccx = (x0 + wx1) / 2
    m.box("t_wood_old", (ccx, 6.0, Z + 0.52), (cw, 0.7, 1.04))
    m.box("t_wood_old", (ccx, 5.68, Z + 0.07), (cw, 0.12, 0.14))
    m.box("t_plaster", (ccx, 5.96, Z + 1.07), (cw + 0.04, 0.92, 0.06))
    n_ = 9
    for q in range(n_):
        m.box("t_wood", (ccx - cw / 2 + (q + 0.5) * cw / n_, 5.635, Z + 0.58), (cw / n_ - 0.24, 0.03, 0.66))
    for wx, word in ((-16.0, "RECORDS"), (-12.5, "PERMITS"), (-9.0 - 0.25, "DEEDS")):       # a glazed window each
        w_ = 2.2 if wx < -10 else 1.7
        for u in (-w_ / 2, w_ / 2):
            m.box("t_wood_old", (wx + u, 6.0, Z + 1.75), (0.1, 0.12, 1.3))
        m.box("t_wood_old", (wx, 6.0, Z + 2.56), (w_ + 0.2, 0.16, 0.34))
        text(m, word, wx, 5.9, Z + 2.56, 0.17, "g_gold", depth=0.01)
        for u in (-1, 1):
            m.box("t_pane", (wx + u * (w_ / 4 + 0.13), 6.0, Z + 1.75), (w_ / 2 - 0.36, 0.02, 1.26))
        m.box("t_white", (wx + 0.05, 5.8, Z + 1.107), (0.22, 0.3, 0.012))
    for k in range(6):                                                                      # filing cabinets
        y = 8.9 + k * 0.72
        m.box("t_iron", (x0 + 0.42, y, Z + 0.72), (0.6, 0.66, 1.44))
        for q in range(4):
            m.box("t_steel", (x0 + 0.735, y, Z + 0.2 + q * 0.35), (0.03, 0.6, 0.31))
            m.box("g_gold", (x0 + 0.76, y, Z + 0.26 + q * 0.35), (0.025, 0.14, 0.03))
    for k in range(3):                                                                      # shelves of bound records
        shelves(m, -16.4 + k * 2.7, y1 - 0.35, Z, w=2.6, h=2.9, seed=40 + k, goods=False, mat="t_wood_old", n=6)
        for q in range(6):
            for b in range(17):
                hb = 0.3 + 0.05 * ((b * 7 + q * 3 + k) % 3)
                m.box(("g_leather", "t_green", "t_red", "g_leather", "t_blue")[(b // 4 + q + k) % 5],
                      (-16.4 + k * 2.7 - 1.12 + b * 0.14, y1 - 0.4, Z + 0.122 + q * 2.8 / 6 + hb / 2), (0.12, 0.26, hb))
    table(m, -13.6, 10.6, Z, w=2.6, d=1.2, top="t_wood", legs="t_wood")
    bankers_lamp(m, -13.6, 10.6, Z + 0.76)
    for q, u in enumerate((-0.75, 0.7)):
        m.box("t_white", (-13.6 + u, 10.5, Z + 0.767), (0.5, 0.36, 0.012))
        chair(m, -13.6 + u, 11.55, Z, rot=0.0, mat="g_leather")
    runner(m, -13.4, 3.7, Z, 9.6, 1.9, field="t_blue", motif=False)
    benches(m, -15.6, y0 + 0.75, Z, 2, gap=3.2)                                              # the waiting side
    table(m, -13.8, -1.2, Z, w=3.0, d=1.2, top="t_wood", legs="t_wood")
    bankers_lamp(m, -13.8, -1.2, Z + 0.76)
    for q in (-0.9, 0.9):
        for t in (-1, 1):
            chair(m, -13.8 + q, -1.2 + t * 0.95, Z, rot=0.0 if t > 0 else math.pi, mat="g_leather")
            m.box("t_white", (-13.8 + q, -1.2 + t * 0.32, Z + 0.767), (0.24, 0.32, 0.012))
    m.box("t_wood_old", (x0 + 0.05, 2.2, Z + 2.3), (0.06, 3.2, 1.3))                        # the notice board
    m.box("g_tan", (x0 + 0.09, 2.2, Z + 2.3), (0.03, 3.0, 1.1))
    for q in range(7):
        m.box("t_white", (x0 + 0.115, 0.95 + q * 0.42, Z + 2.3 + 0.18 * (1, -1, 0.5)[q % 3]), (0.01, 0.28, 0.38))
    for q in range(3):                                                                      # daylight windows
        y = -3.6 + q * 7.4
        m.box("t_trim", (x0 + 0.04, y, Z + 6.0), (0.06, 1.8, 5.0))
        m.box("lamp_glass", (x0 + 0.07, y, Z + 6.0), (0.02, 1.5, 4.6))
        m.box("t_trim", (x0 + 0.09, y, Z + 6.0), (0.03, 0.06, 4.6))
        for zz in (4.85, 6.0, 7.15):
            m.box("t_trim", (x0 + 0.09, y, Z + zz), (0.03, 1.5, 0.05))
        m.box("t_trim", (x0 + 0.1, y, Z + 3.47), (0.2, 2.0, 0.08))
    painting(m, -15.8, y0, Z + 3.4, 2.4, 1.6, axis='x', sgn=1, seed=3)
    painting(m, -11.8, y0, Z + 3.4, 2.4, 1.6, axis='x', sgn=1, seed=6)
    coffers(m, x0 + 0.5, -8.3, y0 + 0.5, y1 - 0.5, Z + 13.6, step=3.8, depth=0.5)
    for x in (0, -13, 13):
        pendant(m, x, 4.0, Z + 13.6, drop=4.0, shade="g_gold")
    # second pass: coffered ceilings with gilt bosses over the great hall and the courtroom
    coffers(m, -7.7, 7.7, y0 + 0.5, y1 - 0.5, Z + 13.6, step=3.8, depth=0.55, boss="g_gold")
    coffers(m, 8.3, x1 - 0.5, y0 + 0.5, y1 - 0.5, Z + 13.6, step=3.8, depth=0.5)
    return 46, 36, 33.5




def half_barrel(m, mat, length, r, z, cy=0.0, n=14, t=0.4, end=None):
    """A half-round roof along x over a hall (centre line at height z), as slabs you can see from inside too, with
    end gables of the given material."""
    for k in range(n):
        a = math.pi * (k + 0.5) / n
        m.box(mat, (0, cy + r * math.cos(a), z + r * math.sin(a)), (length, 2 * r * math.sin(math.pi / (2 * n)) + 0.05, t),
              rot=(a + math.pi / 2, 0, 0))
    if end:
        for sx in (-1, 1):
            m.prism(end, [(cy + r * math.cos(math.pi * q / n), z + r * math.sin(math.pi * q / n)) for q in range(n + 1)],
                    'x', sx * length / 2 - 0.15, sx * length / 2 + 0.15)


@landmark("LmOpera", "Opera House")
def lm_opera_in(m):
    m.box("t_ashlar", (0, 0, 1.5), (54, 40, 3))
    m.box("t_trim", (0, 0, 2.89), (54.3, 40.3, 0.14))
    grand_steps(m, 34.0, -20.0, 3.0, 11, "t_ashlar")
    opera_outside(m, 3.0)
    # the glass foyer in front of the shells (B760): box office, a bar, a cloakroom and a grand stair to a balcony
    Z = 3.0
    fd = [(-8.0, 2.4, 3.2), (0.0, 3.0, 3.4), (8.0, 2.4, 3.2)]
    x0, x1, y0, y1 = hall(m, "LmOpera", 36, 9, Z, 7.0, fd, outer="t_plaster_rose", inner="c_fac_glass", floor="t_floor_check",
                          ceil="t_white", T=0.3, cy=-14.5, top=0.4, base="t_stone", door_frame="g_gold",
                          lamps=[(-6, -15.2, 5.0), (6, -15.2, 5.0), (0, -12.0, 2.6)])
    m.box("t_wall_rose", (0, y1 - 0.03, Z + 3.5), (x1 - x0, 0.06, 7.0))
    tile_floor(m, x0, x1, y0, y1, Z + 0.02, step=1.5, grout="t_trim", dots="t_wood_old")   # marble; B1294 pale joints; B1486 walnut insets (black read as holes)
    runner(m, 0, -14.5, Z, 24.0, 2.9, field="t_red", border="t_wood_old", axis='x', motif_mat="t_wood_old",   # B1484: 2.9 m clears the slate insets at y0 + 6 (they showed as dark half-diamonds at its edge)
           inner_line=True)   # B1294: walnut border and lozenges outlined in gilt (black ones read as holes in Unity)
    # realism pass: a coffered ceiling with gilt bosses over the foyer and a panelled dado on the rose back wall
    coffers(m, x0, x1, y0, y1, Z + 7.0, step=3.0, depth=0.4, boss="g_gold")
    wainscot(m, 'x', y1 - 0.06, -10.0, 10.0, Z, h=1.1, sgn=-1, mat="t_trim", face="t_wall_rose", gaps=((-4.0, 2.0), (4.0, 2.0)))
    # B1268 (Unity still: two flat red slabs on bare rose plaster): the doors to the stalls are pairs of padded red
    # leather leaves in oak frames, studded in brass, with round windows, push plates and a moulded architrave;
    # pilasters, framed posters and brass sconces with lit globes stand between them under the balcony
    W_ = y1 - 0.06
    for x in (-4.0, 4.0):
        for e in (-1, 1):                                          # the architrave and its head
            m.box("t_trim", (x + e * 1.08, W_ - 0.05, Z + 1.4), (0.18, 0.1, 2.8))
        m.box("t_trim", (x, W_ - 0.05, Z + 2.88), (2.4, 0.1, 0.2))
        m.box("t_trim", (x, W_ - 0.08, Z + 3.03), (2.6, 0.16, 0.1))
        for e in (-1, 1):
            lx = x + e * 0.5
            m.box("t_wood", (lx, W_ - 0.03, Z + 1.39), (0.98, 0.06, 2.78))           # oak frame of the leaf
            m.box("t_red", (lx, W_ - 0.07, Z + 1.32), (0.78, 0.04, 2.4))            # padded leather
            for r in range(7):                                     # brass studs round the padding
                zz = Z + 0.18 + r * 0.38
                for u in (-0.36, 0.36):
                    m.cyl("g_gold", (lx + u, W_ - 0.09, zz), 0.018, 0.02, sides=6, rot=RXq(90))
            for q in range(4):
                uu = -0.27 + q * 0.18
                for zz in (Z + 0.14, Z + 2.5):
                    m.cyl("g_gold", (lx + uu, W_ - 0.09, zz), 0.018, 0.02, sides=6, rot=RXq(90))
            m.cyl("g_gold", (lx, W_ - 0.1, Z + 1.9), 0.2, 0.03, sides=16, rot=RXq(90))   # round window
            m.cyl("t_pane", (lx, W_ - 0.12, Z + 1.9), 0.16, 0.03, sides=16, rot=RXq(90))
            m.box("g_gold", (x + e * 0.12, W_ - 0.1, Z + 1.15), (0.1, 0.02, 0.42))        # push plates
        m.box("g_black", (x, W_ - 0.1, Z + 1.39), (0.03, 0.02, 2.78))                    # the meeting stiles' gap
    BAL_F = y1 - 2.42                                              # signs on the balcony front over each pair
    for x in (-4.0, 4.0):
        m.box("g_black", (x, BAL_F - 0.02, Z + 3.32), (1.6, 0.03, 0.26))
        text(m, "STALLS", x, BAL_F - 0.04, Z + 3.32, 0.16, "g_gold", depth=0.02)
    for x in (-8.6, 0.0, 8.6):                                     # pilasters with a base and a capital
        m.box("t_trim", (x, W_ - 0.09, Z + 2.15), (0.42, 0.18, 2.1))          # ivory paint (plain white glared in Unity)
        m.box("t_trim", (x, W_ - 0.11, Z + 3.08), (0.56, 0.22, 0.14))
        m.box("g_gold", (x, W_ - 0.19, Z + 2.98), (0.44, 0.02, 0.05))
    for k, x in enumerate((-7.05, 7.05, -10.2, 10.2)):               # posters for the season between the pilasters
        painting(m, x, W_, Z + 2.05, 1.0, 1.4, axis='x', sgn=-1, seed=1268 + k)
    for x in (-2.15, -5.6, 2.15, 5.6):
        m.box("g_gold", (x, W_ - 0.02, Z + 2.35), (0.14, 0.04, 0.3))
        m.beam("g_gold", (x, W_ - 0.04, Z + 2.3), (x, W_ - 0.3, Z + 2.42), 0.03)
        m.cyl("g_gold", (x, W_ - 0.3, Z + 2.42), 0.06, 0.06, sides=8)
        m.cyl("lamp_bulb", (x, W_ - 0.3, Z + 2.48), 0.09, 0.2, sides=10)
        glow(m, x, W_ - 0.01, Z + 2.5, 0.9, axis='y', sgn=-1)
    desk(m, -14.0, y0 + 2.2, Z, w=3.0, d=0.8, h=1.1, mat="t_wood", top="t_plaster", screens=1)
    m.box("g_black", (-14.0, y0 + 2.62, Z + 2.2), (3.0, 0.04, 0.6))
    text(m, "BOX OFFICE", -14.0, y0 + 2.6, Z + 2.2, 0.3, "g_gold", depth=0.02)
    m.box("t_wood", (14.0, -15.6, Z + 0.55), (0.8, 3.6, 1.1))                  # cloakroom counter
    m.box("t_plaster", (14.0, -15.6, Z + 1.13), (0.95, 3.7, 0.06))
    rack(m, 16.5, -15.6, Z, 3.0, seed=401, axis='y')
    # two curved-looking stone stairs up the side walls to the balcony bar along the back (B760 realism pass)
    BY = y1 - 1.2
    stair(m, x0 + 0.6, BY, Z, Z + 3.6, w=2.0, axis='x', sgn=1, mat="t_plaster", rail="g_gold")
    stair(m, x1 - 0.6, BY, Z, Z + 3.6, w=2.0, axis='x', sgn=-1, mat="t_plaster", rail="g_gold")
    m.box("t_wood", (0, y1 - 1.2, Z + 3.45), (22.4, 2.4, 0.3))                 # balcony along the back wall
    m.box("t_white", (0, y1 - 1.2, Z + 3.25), (22.4, 2.4, 0.1))
    for x in range(-10, 11, 2):
        m.cyl("g_gold", (x, y1 - 2.35, Z + 3.6), 0.04, 1.0, sides=6)
    m.box("g_gold", (0, y1 - 2.35, Z + 4.6), (21.2, 0.08, 0.08))
    for x in (-6.0, 6.0):                                                     # columns under the balcony
        m.cyl("t_white", (x, y1 - 2.2, Z), 0.25, 3.3, sides=12)
    m.box("t_wood", (0, y1 - 0.5, Z + 4.15), (6.0, 0.6, 1.1))                  # the balcony bar
    m.box("t_plaster", (0, y1 - 0.55, Z + 4.73), (6.1, 0.75, 0.06))
    for x in (-7.0, 7.0):
        cafe_set(m, x, y1 - 1.4, Z + 3.6)
    for sx in (-1, 1):
        for k in range(3):
            picture(m, sx * x1, -17.6 + k * 2.2, Z + 2.0, 1.0, 1.5, axis='y', mat=("t_sign", "t_canvas", "t_red")[k], sgn=-sx)
        sofa(m, sx * 11.0, -16.4, Z, rot=0.0, w=2.4, mat="t_red")
    for x in (-11.0, 11.0):
        plant(m, x, y0 + 0.8, Z, 1.3)
    for x in (-9.0, 0.0, 9.0):                                                # three gilt chandeliers
        pendant(m, x, -15.2, Z + 7.0, drop=1.4, shade="g_gold")
        for k in range(8):
            a = 2 * math.pi * k / 8
            m.cyl("lamp_bulb", (x + math.cos(a) * 0.9, -15.2 + math.sin(a) * 0.9, Z + 5.4), 0.08, 0.16, sides=6)
            m.beam("g_gold", (x, -15.2, Z + 5.5), (x + math.cos(a) * 0.9, -15.2 + math.sin(a) * 0.9, Z + 5.4), 0.03)
    return 54, 44, 27.0


def smooth_lathe(m, mat, rings, sides=24, **kw):
    """B1292: a lathe whose faces are smooth-shaded, so a statue or urn reads round instead of faceted (the FBX
    carries the smoothed normals)."""
    vs = m.lathe(mat, rings, sides=sides, **kw) or []
    for f in {f for v in vs for f in v.link_faces}:
        if len(f.verts) <= 4:                                       # the side bands, not the flat end caps
            f.smooth = True


def ball(m, mat, x, y, z, r, sides=16):
    """A round, smooth-shaded ball (B1518): planets, atoms and beads that used to be stacked drums and cubes."""
    n = max(5, sides // 2)
    rings = [((x, y, z - r * math.cos(math.pi * k / n)), max(0.01 * r, r * math.sin(math.pi * k / n))) for k in range(n + 1)]
    smooth_lathe(m, mat, rings, sides=sides)


def lounger(m, x, y, z, cloth):
    """A slatted wooden sun lounger on four legs with a raised back and a cushion, its foot toward +y; you can sit on
    it (B1517)."""
    for sx in (-1, 1):
        m.beam("t_wood", (x + sx * 0.32, y - 0.95, z + 0.32), (x + sx * 0.32, y + 0.95, z + 0.32), 0.06)
        for yy in (-0.8, 0.8):
            m.box("t_wood", (x + sx * 0.32, y + yy, z + 0.15), (0.06, 0.06, 0.3))
        m.beam("t_wood", (x + sx * 0.28, y - 0.25, z + 0.38), (x + sx * 0.28, y - 0.9, z + 0.85), 0.045)      # the back
        m.beam("t_wood", (x + sx * 0.28, y - 0.78, z + 0.32), (x + sx * 0.28, y - 0.7, z + 0.69), 0.04)
    for q in range(8):
        m.box("t_wood", (x, y - 0.18 + q * 0.155, z + 0.365), (0.7, 0.1, 0.03))
    for q in range(5):
        t = (q + 0.5) / 5
        m.box("t_wood", (x, y - 0.25 - 0.65 * t, z + 0.41 + 0.47 * t), (0.62, 0.1, 0.03), rot=(math.radians(-36), 0, 0))
    m.box(cloth, (x, y + 0.33, z + 0.415), (0.6, 1.2, 0.07))
    m.box(cloth, (x, y - 0.55, z + 0.67), (0.58, 0.76, 0.07), rot=(math.radians(-36), 0, 0))
    m.box("t_white", (x, y - 0.74, z + 0.86), (0.42, 0.2, 0.06), rot=(math.radians(-36), 0, 0))           # head pillow
    seat_at(x, y + 0.1, z + 0.45, 0.0, 1.0, 0.6, 0.5, 0.45)


def sunshade(m, x, y, z, mat):
    """A pool umbrella: a weighted stone foot, a wooden pole, eight ribs and a two-color canvas (B1517)."""
    m.cyl("c_concrete", (x, y, z), 0.28, 0.1, sides=16)
    m.cyl("t_wood", (x, y, z + 0.1), 0.032, 2.5, sides=10)
    pts = [(x + 1.45 * math.cos(math.pi * k / 4), y + 1.45 * math.sin(math.pi * k / 4), z + 2.1) for k in range(9)]
    for k in range(8):
        a, b = pts[k], pts[k + 1]
        for tip, flip in ((z + 2.62, False), (z + 2.59, True)):                                          # both sides of the cloth
            vs = [m.bm.verts.new(v) for v in ((a, b, (x, y, tip)) if not flip else (b, a, (x, y, tip)))]
            m.bm.faces.new(vs).material_index = m.slot(mat if k % 2 else "t_white")
        m.beam("t_wood", (x, y, z + 2.55), (a[0], a[1], z + 2.06), 0.02)
        m.box(mat if k % 2 else "t_white", ((a[0] + b[0]) / 2, (a[1] + b[1]) / 2, z + 2.03), (1.11, 0.015, 0.14),
              rot=(0, 0, math.pi * (k + 0.5) / 4 + math.pi / 2))                                           # the valance
    ball(m, "t_wood", x, y, z + 2.65, 0.05, sides=8)


def rail_fence(m, x0, y0, x1, y1, z, h=1.7):
    """An iron railing you can see through, from (x0, y0) to (x1, y1): posts, two rails and thin pickets (B1517)."""
    L = math.hypot(x1 - x0, y1 - y0)
    along = abs(x1 - x0) > abs(y1 - y0)
    n = max(1, round(L / 2.8))
    for k in range(n + 1):
        t = k / n
        m.box("t_iron", (x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, z + (h + 0.1) / 2), (0.08, 0.08, h + 0.1))
    for zz in (0.15, h - 0.12):
        m.box("t_iron", ((x0 + x1) / 2, (y0 + y1) / 2, z + zz), (L, 0.04, 0.05) if along else (0.04, L, 0.05))
    k = int(L / 0.24)
    for q in range(1, k):
        t = q / k
        m.box("t_iron", (x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, z + h / 2 + 0.04), (0.02, 0.02, h - 0.1))


def gallery_piece(m, x, y, z, k):
    """B1272: a sculpture on a gallery plinth (Unity stills: black and red sticks): 0 a marble bust, 1 a bronze
    ring on a foot, 2 a marble torso-like twist, 3 a bronze horse's head, 4 a tall bronze spindle, 5 a glazed urn."""
    V = Vector
    kind = k % 6
    if kind == 0:                                                  # a marble bust on a turned socle
        m.cyl("t_stone", (x, y, z), 0.16, 0.12, sides=14, r1=0.11)
        rings = [(V((x, y, z + 0.12)), 0.1), (V((x, y, z + 0.14)), 0.27), (V((x, y, z + 0.3)), 0.31), (V((x, y, z + 0.42)), 0.24),
                 (V((x, y, z + 0.47)), 0.1), (V((x, y, z + 0.53)), 0.09), (V((x, y, z + 0.58)), 0.14), (V((x, y, z + 0.68)), 0.165),
                 (V((x, y, z + 0.78)), 0.155), (V((x, y, z + 0.86)), 0.11), (V((x, y, z + 0.9)), 0.0)]
        smooth_lathe(m, "t_white", rings, sides=18)
        m.box("t_white", (x, y - 0.15, z + 0.7), (0.06, 0.06, 0.09))     # the nose
    elif kind == 1:                                                # a bronze ring standing on a block
        m.box("statue", (x, y, z + 0.06), (0.36, 0.2, 0.12))
        R, n = 0.5, 24
        pts = [(x + R * math.cos(2 * math.pi * i / n), y, z + 0.12 + R + R * math.sin(2 * math.pi * i / n) - 0.02) for i in range(n + 1)]
        for a_, b_ in zip(pts, pts[1:]):
            rod(m, "statue", a_, b_, 0.07, sides=8)
    elif kind == 2:                                                # a smooth marble standing form that leans a little
        prof = [(0.0, 0.2), (0.15, 0.18), (0.45, 0.24), (0.75, 0.17), (1.0, 0.12), (1.2, 0.16), (1.38, 0.13), (1.5, 0.06), (1.55, 0.0)]
        # B1288: many fine rings (smoothly eased between the profile points) and 30 sides, so the flat-shaded form
        # reads smooth instead of banded and faceted (Unity run 51723362761)
        fine = []
        for (h0, r0), (h1, r1) in zip(prof, prof[1:]):
            for q in range(4):
                t = q / 4
                e = (1 - math.cos(math.pi * t)) / 2
                fine.append((h0 + (h1 - h0) * t, r0 + (r1 - r0) * e))
        fine.append(prof[-1])
        smooth_lathe(m, "t_white", [(V((x + 0.06 * math.sin(h * 2.2), y, z + h)), r) for h, r in fine], sides=30)
    elif kind == 3:                                                # a bronze horse's head on a stem
        m.cyl("statue", (x, y, z), 0.05, 0.4, sides=8)
        rod(m, "statue", (x, y + 0.05, z + 0.4), (x, y - 0.05, z + 0.95), 0.17, 0.13, sides=12)          # neck
        rod(m, "statue", (x, y - 0.05, z + 0.95), (x, y - 0.5, z + 0.75), 0.13, 0.07, sides=12)          # head and muzzle
        for e in (-1, 1):
            rod(m, "statue", (x + e * 0.06, y + 0.02, z + 1.02), (x + e * 0.07, y + 0.04, z + 1.2), 0.035, 0.005, sides=6)   # ears
        for q in range(6):                                         # the mane down the crest
            t = q / 5
            rod(m, "statue", (x, y + 0.12 - 0.12 * t, z + 0.5 + 0.48 * t), (x, y + 0.2 - 0.1 * t, z + 0.44 + 0.46 * t), 0.04, 0.01, sides=6)
    elif kind == 4:                                                # a tall bronze spindle
        rings = [(V((x, y, z)), 0.16), (V((x, y, z + 0.05)), 0.06), (V((x, y, z + 0.4)), 0.14), (V((x, y, z + 0.9)), 0.2),
                 (V((x, y, z + 1.35)), 0.12), (V((x, y, z + 1.65)), 0.04), (V((x, y, z + 1.75)), 0.0)]
        smooth_lathe(m, "statue", rings, sides=16)
    else:                                                          # a big glazed urn
        rings = [(V((x, y, z)), 0.16), (V((x, y, z + 0.1)), 0.2), (V((x, y, z + 0.45)), 0.34), (V((x, y, z + 0.75)), 0.3),
                 (V((x, y, z + 0.92)), 0.14), (V((x, y, z + 1.0)), 0.17), (V((x, y, z + 1.04)), 0.15)]
        smooth_lathe(m, "t_blue", rings, sides=18, tip=False)
        m.cyl("g_gold", (x, y, z + 0.6), 0.335, 0.04, sides=18)


def gallery_outside(m):
    """The Art Gallery from the street: a white finned hall set askew on a stone base, a glass studio on top, a glazed
    front, and a sculpture garden (B1558)."""
    # the white upper hall, turned eight degrees, wrapped in fins, with a ribbon window along its front
    th = math.radians(8)
    c, s_ = math.cos(th), math.sin(th)
    P = lambda u, v, z: (-4 + u * c - v * s_, u * s_ + v * c, z)
    rot = (0, 0, th)
    m.box("t_white", (-4, 0, 11.05), (28, 20, 6), rot=rot)
    for z in (8.17, 13.95):
        m.box("t_trim", P(0, 0, z), (28.9, 20.9, 0.3), rot=rot)
    for sg in (-1, 1):
        for k in range(36):
            u = -13.7 + k * 27.4 / 35
            m.box("t_trim", P(u, sg * 10.18, 11.07), (0.12, 0.36, 5.5), rot=rot)
        for k in range(26):
            v = -9.7 + k * 19.4 / 25
            m.box("t_trim", P(sg * 14.18, v, 11.07), (0.36, 0.12, 5.5), rot=rot)
    m.box("t_glass", P(0, -10.02, 10.6), (27.0, 0.1, 1.9), rot=rot)
    for z in (9.6, 11.6):
        m.box("t_steel", P(0, -10.08, z), (27.4, 0.14, 0.1), rot=rot)
    # sawtooth north lights, then the glass studio
    for k in range(4):
        u = -11.5 + k * 3.4
        sl = m.slot("t_trim")
        for sg in (-1, 1):                                                # the closed ends and the upright back
            f = m.bm.faces.new([m.bm.verts.new(P(u + du, sg * 6.95, z)) for du, z in ((0.0, 14.0), (2.62, 14.0), (0.0, 16.0))[::-sg]])
            f.material_index = sl
            f.normal_update()
        m.box("t_trim", P(u, 0, 15.0), (0.12, 14.0, 1.96), rot=rot)
        L = math.hypot(2.6, 1.9)
        m.box("t_glass", P(u + 1.33, 0, 15.05), (L, 14.0, 0.12), rot=(0, math.atan2(1.9, 2.6), th))
        for sg in (-1, 1):
            m.beam("t_trim", P(u, sg * 7.0, 16.0), P(u + 2.6, sg * 7.0, 14.1), 0.16)
    m.box("c_fac_glass", (6, 8, 16.2), (16, 14, 4.2), rot=(0, 0, math.radians(-6)))
    for z in (14.05, 18.35):
        m.box("t_trim", (6, 8, z), (16.6, 14.6, 0.3), rot=(0, 0, math.radians(-6)))
    # the front: tall glass in steel frames either side of the doors, the name over them, a slim canopy
    m.box("t_trim", (0, 4, 7.78), (36.5, 26.5, 0.46))
    wall_x(m, "t_steel", -9.03, -12.3, 12.3, 0.1, 6.3, 0.06, [(0.0, 3.3, 3.35)])
    wall_x(m, "t_glass", -9.09, -12.1, 12.1, 0.4, 6.1, 0.08, [(0.0, 3.4, 3.3)])
    for k in range(13):
        x = -12.1 + k * 24.2 / 12
        if abs(x) > 1.8:
            m.box("t_steel", (x, -9.18, 3.25), (0.1, 0.16, 5.9))
    for z in (0.35, 4.1, 6.15):
        for sg in (-1, 1):
            m.box("t_steel", (sg * 6.95, -9.18, z), (10.4, 0.16, 0.1))
    m.box("t_red", (0, -9.3, 7.0), (11.6, 0.24, 1.2))
    text(m, "ART GALLERY", 0, -9.45, 7.0, 0.82, "t_white", depth=0.05)
    m.box("t_trim", (0, -11.4, 4.55), (9.0, 4.6, 0.24))
    for sg in (-1, 1):
        m.cyl("t_steel", (sg * 4.0, -13.2, 0.08), 0.09, 4.4, sides=14)
        m.beam("t_steel", (sg * 4.0, -13.2, 4.7), (sg * 4.0, -9.1, 6.4), 0.05)
        m.cyl("lamp_bulb", (sg * 2.4, -11.6, 4.38), 0.14, 0.06, sides=14)
        night_lamp(sg * 2.4, -11.6, 0.08, 4.2, halo=False)
        # the season's big posters on the stone, in steel frames
        painting(m, sg * 15.2, -9.02, 4.0, 3.6, 4.6, axis='x', sgn=-1, seed=5 + sg * 2, frame="t_steel")
    for sg in (-1, 1):                                                    # slit windows down the stone sides
        windows(m, 'x', sg * 18.0, -7.5, 15.5, 4.2, 7.0, 7, 1, 0.8, 2.2, frame="t_steel")
        m.box("t_iron", (sg * 18.03, 4, 0.2), (0.12, 26.1, 0.4))
    windows(m, 'y', 17.0, -16.5, 16.5, 4.2, 7.0, 9, 1, 0.8, 2.2, frame="t_steel")
    # the sculpture garden: a paved walk, a still pool with a bronze ring, a red steel arch piece, a marble form
    m.box("c_pave", (0, -17.5, 0.04), (54.0, 17.0, 0.08))
    px, py = -14.5, -18.5
    for a, b, w_, d_ in ((0, -3.35, 13.4, 0.5), (0, 3.35, 13.4, 0.5), (-6.45, 0, 0.5, 6.2), (6.45, 0, 0.5, 6.2)):
        m.box("t_ashlar", (px + a, py + b, 0.29), (w_, d_, 0.44))
    m.box("t_water", (px, py, 0.24), (12.5, 6.3, 0.34))
    m.box("t_ashlar", (px, py, 0.4), (2.4, 1.2, 0.7))
    n, Rr = 40, 2.1
    ring = [(px + Rr * math.sin(2 * math.pi * k / n), py + 0.35 * math.sin(4 * math.pi * k / n), 0.72 + 0.16 + Rr - Rr * math.cos(2 * math.pi * k / n)) for k in range(n + 1)]   # joined down on its stone
    sweep(m, "g_leather", [(q, 0.24 + 0.1 * math.sin(2 * math.pi * k / n), 0.24 + 0.1 * math.sin(2 * math.pi * k / n)) for k, q in enumerate(ring)], 14)
    lawn(m, 16.5, -18.5, 18.0, 11.0, [(6.8, 3.2, "TreeA", 0.6), (7.0, -3.2, "TreeA", 0.56)])
    for sx, r_, hh, yw in ((-1, 0.0, 3.6, 0.3), (0, 1.1, 2.6, 1.6), (1, 0.6, 4.4, -0.7)):
        cx, cy = 13.2 + sx * 0.7, -18.6 + r_ * 0.5
        dx, dy = math.cos(yw), math.sin(yw)
        path = [((cx + dx * 2.2 * math.cos(t), cy + dy * 2.2 * math.cos(t), 0.12 + hh * math.sin(t)), 0.24 - 0.1 * math.sin(t), 0.24 - 0.1 * math.sin(t)) for t in [math.pi * k / 24 for k in range(25)]]
        sweep(m, "t_red", path, 14)
    m.box("t_ashlar", (19.6, -18.8, 0.45), (1.3, 1.3, 0.7))
    prof = [(0.0, 0.42), (0.3, 0.4), (0.9, 0.56), (1.5, 0.4), (2.0, 0.28), (2.4, 0.38), (2.8, 0.3), (3.0, 0.14), (3.08, 0.0)]
    fine = []
    for (h0, r0), (h1, r1) in zip(prof, prof[1:]):
        for q in range(5):
            t = q / 5
            fine.append((h0 + (h1 - h0) * t, r0 + (r1 - r0) * (1 - math.cos(math.pi * t)) / 2))
    fine.append(prof[-1])
    smooth_lathe(m, "t_white", [(Vector((19.6 + 0.13 * math.sin(h * 1.3), -18.8, 0.8 + h)), r_) for h, r_ in fine], sides=32)
    for x, y in ((-14.5, -13.9), (-14.5, -23.4), (4.6, -16.0), (4.6, -21.0)):
        slab_bench(m, x, y, 0.08, 2.2, axis='x' if x < 0 else 'y')
    for x in (-5.4, 5.8):
        college_lamp(m, x, -24.4, 0.08)
    for sg in (-1, 1):
        lawn(m, sg * 22.8, 5.0, 8.0, 24.0, [(0.6 * sg, -7.5, "TreeA", 0.62), (-0.3 * sg, 1.5, "TreeA", 0.7), (0.5 * sg, 9.0, "TreeA", 0.6)])


@landmark("LmGallery", "Art Gallery")
def lm_gallery_in(m):
    x0, x1, y0, y1 = hall(m, "LmGallery", 36, 26, 0.0, 7.5, [(0.0, 3.0, 3.4)], outer="t_ashlar", inner="t_white",
                          floor="t_wood", ceil="t_white", T=0.4, cy=4.0, top=0.5,
                          lamps=[(-8, 0, 6.0), (8, 0, 6.0), (0, 10, 6.0)])
    gallery_outside(m)
    # white rooms: free-standing walls hung with paintings, sculptures on plinths, benches and a front desk
    import random as _r
    rr = _r.Random(17)
    cols = ("t_blue", "t_red", "g_orange", "t_green", "g_gold", "t_plaster_rose", "g_black", "t_canvas")
    for k, (wx, wy) in enumerate(((-8.0, 2.0), (8.0, 2.0), (-8.0, 10.0), (8.0, 10.0))):
        m.box("t_white", (wx, wy, 1.75), (6.0, 0.3, 3.5))
        for s in (-1, 1):
            for q in (-1.5, 1.5):
                w_, h_ = rr.uniform(1.0, 1.8), rr.uniform(0.8, 1.4)
                painting(m, wx + q, wy + s * 0.12, 1.8, w_, h_, axis='x', sgn=s, seed=k * 4 + int(q) + s + 7, frame="g_black")
                m.box("t_white", (wx + q + w_ / 2 + 0.25, wy + s * 0.17, 1.4), (0.2, 0.01, 0.14))
    for k in range(5):
        painting(m, -15.0 + k * 7.5, y1, 2.0, 2.6, 1.8, axis='x', sgn=-1, seed=30 + k)
    for sx in (-1, 1):
        for k in range(3):
            painting(m, sx * x1, -3.0 + k * 6.0, 2.0, 2.4, 1.6, axis='y', sgn=-sx, seed=40 + k + (sx > 0) * 3)
        for k in range(4):                                              # track lights along the walls
            m.box("t_iron", (sx * (x1 - 1.2), 4.0, 7.4), (0.08, 22.0, 0.08))
            m.cyl("g_black", (sx * (x1 - 1.2), -6.0 + k * 6.0, 7.1), 0.09, 0.3, sides=8)
    for k, (x, y) in enumerate(((0.0, 2.0), (0.0, 8.0), (-12.0, -4.0), (12.0, -4.0))):
        m.box("t_white", (x, y, 0.5), (1.0, 1.0, 1.0))
        m.box("t_wood_old", (x, y, 0.04), (1.08, 1.08, 0.08))                # B1288: a dark plinth foot and a cap
        m.box("t_trim", (x, y, 0.985), (1.06, 1.06, 0.04))
        gallery_piece(m, x, y, 1.0, k)                              # B1272: real sculpture shapes, not two sticks
    benches(m, -1.1, 5.0, 0.0, 1, gap=1.0)
    for x in (-15.0, -7.5, 0.0, 7.5, 15.0):                            # a rope barrier before the back wall
        m.cyl("g_gold", (x, y1 - 1.2, 0.0), 0.05, 0.95, sides=8)
    for x in (-11.25, -3.75, 3.75, 11.25):                             # B1282: velvet ropes that sag between posts
        pts = [(x - 3.7 + 7.4 * q / 6, y1 - 1.2, 0.9 - 0.22 * math.sin(math.pi * q / 6)) for q in range(7)]
        for a_, b_ in zip(pts, pts[1:]):
            rod(m, "t_red", a_, b_, 0.025, 0.025, sides=6)
    for x in (-15.0, -7.5, 0.0, 7.5, 15.0):
        m.cyl("g_gold", (x, y1 - 1.2, 0.95), 0.07, 0.08, sides=10)                # brass post tops
        m.cyl("g_gold", (x, y1 - 1.2, 0.0), 0.18, 0.04, sides=12)                 # weighted bases
    m.box("t_iron", (0, y1 - 0.5, 7.4), (32.0, 0.08, 0.08))
    for k in range(5):
        m.cyl("g_black", (-15.0 + k * 7.5, y1 - 0.5, 7.1), 0.09, 0.3, sides=8)
    desk(m, -12.0, -6.0, 0.0, w=2.6, d=0.7, h=1.05, mat="t_white", top="t_wood", screens=1)
    # B1282: the front desk's visitor side has a dark kick plinth, oak-framed panels and a brass name plate, and a
    # rack of gallery guides stands at its end (it read as a plain white box in Unity run 51714804560)
    m.box("g_black", (-12.0, -6.0 - 0.36, 0.06), (2.6, 0.03, 0.12))
    for q in range(3):
        px = -12.0 - 0.87 + q * 0.87
        m.box("t_wood_old", (px, -6.0 - 0.365, 0.6), (0.78, 0.02, 0.06))
        m.box("t_wood_old", (px, -6.0 - 0.365, 0.2), (0.78, 0.02, 0.06))
        for e in (-1, 1):
            m.box("t_wood_old", (px + e * 0.36, -6.0 - 0.365, 0.4), (0.06, 0.02, 0.34))
    m.box("g_gold", (-12.0, -6.0 - 0.37, 0.86), (0.9, 0.01, 0.14))
    text(m, "WELCOME", -12.0, -6.0 - 0.38, 0.86, 0.08, "g_black", depth=0.005)
    m.box("t_wood_old", (-10.3, -6.1, 0.55), (0.5, 0.3, 1.1))
    for q in range(3):
        m.box(("t_red", "t_blue", "t_white")[q], (-10.3, -6.27, 0.35 + q * 0.3), (0.42, 0.04, 0.24), rot=(math.radians(-8), 0, 0))
    # second pass: lay-lights in the white ceiling (frosted panels in deep frames), another bench, two more
    # sculptures on plinths and a gallery guide stand
    for i in range(3):
        for j in range(2):
            lx, ly = -10.0 + i * 10.0, 0.0 + j * 9.0
            m.box("t_white", (lx, ly, 7.5 - 0.25), (5.2, 4.2, 0.5))
            m.box("lamp_glass", (lx, ly, 7.5 - 0.52), (4.6, 3.6, 0.03))
            for q in (-1, 1):
                m.box("t_trim", (lx + q * 0.77, ly, 7.5 - 0.55), (0.05, 3.6, 0.05))
                m.box("t_trim", (lx, ly + q * 0.6, 7.5 - 0.55), (4.6, 0.05, 0.05))
    benches(m, -1.1, 12.0, 0.0, 1, gap=1.0)
    for k, (px, py) in enumerate(((-4.5, 9.0), (4.5, 9.0))):
        m.box("t_white", (px, py, 0.5), (0.8, 0.8, 1.0))
        gallery_piece(m, px, py, 1.0, 4 + k)
    m.box("t_iron", (2.5, -7.0, 0.55), (0.05, 0.05, 1.1))
    m.box("t_white", (2.5, -7.05, 1.15), (0.6, 0.03, 0.4), rot=(math.radians(-20), 0, 0))
    # third pass: a sign over the desk, baseboards on the hanging walls, a dark plinth band, and soft shade
    # under benches and plinths so they sit on the floor
    m.box("t_wood", (-12.0, -5.4, 3.1), (2.2, 0.06, 0.4))
    text(m, "WELCOME", -12.0, -5.44, 3.1, 0.22, "t_white", depth=0.01)
    for wx, wy in ((-8.0, 2.0), (8.0, 2.0), (-8.0, 10.0), (8.0, 10.0)):
        m.box("t_trim", (wx, wy, 0.06), (6.04, 0.34, 0.12))
    for x, y in ((0.0, 2.0), (0.0, 8.0), (-12.0, -4.0), (12.0, -4.0)):
        m.box("t_trim", (x, y, 0.05), (1.04, 1.04, 0.1))
        shade(m, x, y, 0.0, 1.0, 1.0, layers=3)
    for y in (5.0, 12.0):
        shade(m, 0.0, y, 0.0, 2.2, 0.6, layers=3)
    return 54, 48, 19.5


@landmark("LmConvention", "Convention Center")
def lm_convention_in(m):
    doors = [(0.0, 4.0, 3.4), (-10.0, 2.4, 3.0), (10.0, 2.4, 3.0)]
    x0, x1, y0, y1 = hall(m, "LmConvention", 56, 46, 0.0, 11.6, doors, outer="c_fac_glass", inner="t_wall_butter",
                          floor="t_plaster", ceil="t_ceiling", T=0.4, top=0.4,
                          lamps=[(-12, -6, 9.0), (12, -6, 9.0), (0, 12, 9.0)])
    for k in range(7):                                             # sawtooth roof lights
        y = -20 + 6.6 * k
        m.box("c_roof", (0, y, 12.6), (56, 3.4, 1.2))
        m.box("t_pane", (0, y + 1.9, 13.1), (56, 0.1, 2.2), rot=(math.radians(-25), 0, 0))
    convention_outside(m)                                                  # B1604
    # inside: registration, rows of exhibitor stands with panels and tables, a stage with chairs, a coffee bar
    desk(m, 0.0, -16.0, 0.0, w=8.0, d=0.9, h=1.05, mat="t_blue", top="t_white", screens=4)
    m.box("t_blue", (0.0, -12.5, 4.5), (10.0, 0.1, 1.4))
    text(m, "WELCOME", 0.0, -12.56, 4.5, 0.7, "t_white", depth=0.03)
    m.box("t_iron", (0.0, -12.5, 7.5), (0.05, 0.05, 4.6))
    panel = ("t_red", "t_green", "g_orange", "t_blue", "t_plaster_rose", "t_wall_sage")
    for i in range(4):
        for j in range(3):
            bx, by = -18.0 + i * 12.0, -6.0 + j * 7.0
            if abs(bx) < 7 and j == 2:
                continue
            m.box(panel[(i + j) % 6], (bx, by + 1.6, 1.4), (5.0, 0.1, 2.8))
            m.box(panel[(i + j + 2) % 6], (bx - 2.5, by, 1.4), (0.1, 3.2, 2.8))
            m.box("t_white", (bx, by + 1.58, 2.6), (3.0, 0.02, 0.5))
            table(m, bx, by - 0.4, 0.0, w=2.0, d=0.8, top="t_white", legs="t_iron")
            display(m, bx + 1.6, by + 0.8, 0.0, 1.0, 0.6, seed=410 + i * 3 + j)
            m.box(("t_blue", "t_red", "t_wall_gray", "t_green")[(i + 2 * j) % 4], (bx, by + 0.0, 0.015), (5.0, 3.2, 0.01))   # stand carpet
            m.box("g_black", (bx - 1.0, by + 1.52, 1.7), (1.4, 0.05, 0.85))          # a screen on the back panel
            m.box("t_sign", (bx - 1.0, by + 1.49, 1.7), (1.25, 0.01, 0.72))
            m.box("g_black", (bx, by + 1.6, 3.05), (5.0, 0.14, 0.5))               # the name fascia
            text(m, ("NORTH FARM", "SADDLE CO", "HAYWORKS", "TACK & CO", "EQUINE VET", "OAT MILL", "STABLE TECH",
                     "HOOF CARE", "RIDE WEAR", "FEED LAB", "BARN BUILD", "GROOM PRO")[i * 3 + j], bx, by + 1.52, 3.05, 0.26, "t_white", depth=0.02)
            m.box("t_steel", (bx + 2.2, by - 1.17, 0.05), (0.86, 0.22, 0.07))       # a roll-up banner in its steel foot
            m.cyl("t_steel", (bx + 2.2, by - 1.13, 0.05), 0.015, 2.05, sides=8)
            m.box("t_white", (bx + 2.2, by - 1.17, 1.09), (0.8, 0.02, 2.0))
            m.box(panel[(i + j + 4) % 6], (bx + 2.2, by - 1.185, 1.75), (0.8, 0.012, 0.66))
            m.box("t_sign", (bx + 2.2, by - 1.185, 1.05), (0.62, 0.012, 0.5))
            for q in range(4):
                m.box("t_iron", (bx + 2.2, by - 1.185, 0.7 - q * 0.1), (0.6 - 0.2 * (q == 3), 0.012, 0.035))
            m.box(panel[(i + j + 2) % 6], (bx, by - 0.815, 0.4), (2.04, 0.02, 0.72))      # the table's cloth, leaflets, a sample
            for sx in (-1, 1):
                m.box(panel[(i + j + 2) % 6], (bx + sx * 1.02, by - 0.4, 0.4), (0.02, 0.82, 0.72))
            for q in range(4):
                m.box(("t_white", "g_cream", "t_blue", "t_white")[q], (bx - 0.75 + q * 0.27, by - 0.5, 0.775 + 0.01 * (q % 3)), (0.2, 0.28, 0.03 + 0.02 * (q % 3)))
            m.cyl("t_steel", (bx + 0.6, by - 0.4, 0.76), 0.13, 0.2, sides=16, r1=0.17)
            for q in range(5):
                ball(m, ("t_red", "t_green")[(i + j) % 2], bx + 0.6 + 0.09 * math.cos(q * 1.26), by - 0.4 + 0.09 * math.sin(q * 1.26), 0.98, 0.055, sides=8)
            for q in (-0.5, 0.45):                                                  # two chairs for the exhibitors
                chair(m, bx + q, by + 0.55, 0.012, rot=0.0, mat="t_wood")
    for y in (-8.0, 2.0, 12.0):                                    # lighting trusses with spot lamps
        m.box("t_iron", (0, y, 9.6), (44.0, 0.4, 0.4))
        for x in range(-20, 21, 5):
            m.cyl("g_black", (x, y, 9.0), 0.18, 0.5, sides=8)
            m.cyl("lamp_bulb", (x, y, 8.98), 0.14, 0.03, sides=8)
        for x in (-20, 20):
            m.beam("t_iron", (x, y, 9.8), (x, y, 11.6), 0.04)
    for k in range(5):                                             # hanging banners over the aisles
        m.box(panel[k], (-20.0 + k * 10.0, -0.5, 7.4), (2.0, 0.04, 3.0))
        m.beam("t_iron", (-20.0 + k * 10.0, -0.5, 8.9), (-20.0 + k * 10.0, -0.5, 11.6), 0.02)
    m.box("t_wood", (-4.5, y1 - 4.5, 1.6), (0.7, 0.5, 1.2))                   # a lectern on the stage
    m.box("t_blue", (2.0, y1 - 0.26, 5.0), (10.0, 0.02, 5.0))               # the slide on the screen
    text(m, "HORSE EXPO", 2.0, y1 - 0.3, 6.0, 0.9, "t_white", depth=0.02)
    m.box("g_black", (0.0, y1 - 3.0, 0.5), (14.0, 6.0, 1.0))                # stage with a screen
    m.box("t_white", (0.0, y1 - 0.2, 5.0), (12.0, 0.1, 6.0))
    for r in range(4):
        for k in range(10):
            chair(m, -6.3 + k * 1.4, y1 - 9.0 - r * 1.2, 0.0, rot=0.0, mat="t_red")
    for k in range(3):
        cafe_set(m, x1 - 3.0, -12.0 + k * 3.0, 0.0)
    m.box("t_wood", (x1 - 0.6, -9.0, 0.55), (0.8, 6.0, 1.1))
    # second pass (B760 realism): an exhibition hall's bones, not a plain box: a polished concrete floor with saw-cut
    # joints, steel trusses on columns along the walls, a carpet runner from the doors to registration, exit signs
    tile_floor(m, x0, x1, y0, y1, 0.02, step=3.0)
    m.box("t_red", (0.0, (y0 + (-16.6)) / 2, 0.034), (3.0, -16.6 - y0 - 0.2, 0.01))
    for k in range(7):
        ty = y0 + 3.3 + k * (y1 - y0 - 6.6) / 6
        m.box("t_iron", (0, ty, 11.2), (x1 - x0 - 0.4, 0.25, 0.25))             # top chord
        m.box("t_iron", (0, ty, 10.2), (x1 - x0 - 0.4, 0.2, 0.2))               # bottom chord
        for q in range(14):
            xa = x0 + 0.4 + q * (x1 - x0 - 0.8) / 14
            xb = xa + (x1 - x0 - 0.8) / 14
            m.beam("t_iron", (xa, ty, 10.25), (xb, ty, 11.15), 0.06)              # web diagonals
        for xe in (x0 + 0.35, x1 - 0.35):
            m.box("t_iron", (xe, ty, 5.6), (0.4, 0.4, 11.2))                    # a column at each end
            m.box("t_plaster", (xe, ty, 0.5), (0.7, 0.7, 1.0))                  # its concrete plinth
    for (ex, ey) in ((-10.0, y0 + 0.25), (10.0, y0 + 0.25), (x0 + 0.25, 8.0), (x1 - 0.25, 8.0)):
        along_x = abs(ey - y0) < 1.0
        m.box("t_green", (ex, ey, 3.4), (1.0, 0.06, 0.32) if along_x else (0.06, 1.0, 0.32))
    for k in range(6):                                                             # acoustic panels high on the side walls
        py = y0 + 6.0 + k * 6.6
        for xe, sx in ((x0, 1), (x1, -1)):
            m.box("t_wall_gray", (xe + sx * 0.08, py, 7.0), (0.1, 4.0, 2.4))
    return 56, 56, 14.2


def science_panel(m, x, y, z, word, sgn):
    """A framed white exhibit panel on a wall along x (sgn: the side it hangs on), its heading over a raised diagram of
    the subject and lines of text (B1518: the panels were plain sheets of one color)."""
    f = lambda d: y + sgn * d
    m.box("t_wood", (x, f(0.03), z), (2.8, 0.06, 2.0))
    m.box("t_white", (x, f(0.065), z), (2.64, 0.02, 1.84))
    m.box("t_blue", (x, f(0.08), z + 0.72), (2.64, 0.02, 0.4))
    text(m, word, x, f(0.095), z + 0.72, 0.22, "t_white", depth=0.012, yaw=0.0 if sgn < 0 else math.pi)
    for q in range(5):                                            # the lines of print beside the picture
        m.box("t_iron", (x + 0.72, f(0.08), z + 0.3 - q * 0.2), (0.95 - 0.25 * (q % 3 == 2), 0.012, 0.045))
    cx, cz, d = x - 0.62, z - 0.12, f(0.085)
    turn = Matrix.Rotation(math.radians(90), 4, 'X')
    disc = lambda mat, u, v, r_, lift=0.0, n=24: m.cyl(mat, (cx + u, f(0.075 + lift) + 0.01, cz + v), r_, 0.02, sides=n, rot=turn)
    line = lambda mat, a, b, w=0.025: m.beam(mat, (cx + a[0], d, cz + a[1]), (cx + b[0], d, cz + b[1]), w)
    def loop(mat, rx, rz, tilt=0.0, n=28, w=0.02):
        pt = [(rx * math.cos(2 * math.pi * k / n) * math.cos(tilt) - rz * math.sin(2 * math.pi * k / n) * math.sin(tilt),
               rx * math.cos(2 * math.pi * k / n) * math.sin(tilt) + rz * math.sin(2 * math.pi * k / n) * math.cos(tilt)) for k in range(n + 1)]
        for a, b in zip(pt, pt[1:]):
            line(mat, a, b, w)
    if word == "ATOMS":
        for t in range(3):
            loop("t_blue", 0.55, 0.2, math.pi * t / 3)
        disc("t_red", 0, 0, 0.12, 0.01)
        for u, v in ((0.55, 0.0), (-0.28, 0.48), (-0.27, -0.47)):
            disc("g_orange", u, v, 0.05, 0.02)
    elif word == "MAGNETS":
        for t in (-1, 1):
            m.box(("t_blue", "t_red")[t > 0], (cx + t * 0.15, d, cz), (0.3, 0.03, 0.18))
            for k in range(3):
                loop("t_iron", 0.36 + 0.1 * k, 0.1 + 0.07 * k, 0.0, w=0.012) if t > 0 else None
    elif word == "LIGHT":
        line("g_gold", (-0.6, -0.1), (-0.12, 0.02), 0.03)
        for a, b in (((-0.3, -0.25), (0.3, -0.25)), ((-0.3, -0.25), (0.0, 0.3)), ((0.3, -0.25), (0.0, 0.3))):
            line("t_blue", a, b, 0.03)
        for k, mt in enumerate(("t_red", "g_orange", "g_gold", "t_green", "t_blue")):
            line(mt, (0.13, 0.04), (0.6, 0.16 - 0.1 * k), 0.028)
    elif word in ("ORBITS", "GRAVITY", "THE MOON"):
        disc({"ORBITS": "g_gold", "GRAVITY": "t_green", "THE MOON": "t_blue"}[word], 0, 0, {"ORBITS": 0.13}.get(word, 0.2), 0.01)
        for k in range(3 if word == "ORBITS" else 1):
            rr = 0.27 + 0.14 * k if word == "ORBITS" else 0.5
            loop("t_iron", rr, rr * 0.9, w=0.012)
            disc(("t_red", "t_blue", "g_orange")[k] if word == "ORBITS" else "g_cream", rr * math.cos(1.0 + 2 * k), rr * 0.9 * math.sin(1.0 + 2 * k), 0.055 + 0.01 * k, 0.02)
        if word == "GRAVITY":
            for t in range(4):
                a = math.pi * t / 2 + 0.6
                line("t_red", (0.45 * math.cos(a), 0.4 * math.sin(a)), (0.24 * math.cos(a), 0.22 * math.sin(a)), 0.03)
    elif word in ("WAVES", "SOUND"):
        for row, mt in enumerate(("t_blue", "t_red")):
            pts = [(-0.6 + 1.2 * k / 32, 0.2 - 0.42 * row + 0.14 * math.sin(k * (0.4 + 0.5 * row))) for k in range(33)]
            for a, b in zip(pts, pts[1:]):
                line(mt, a, b, 0.028)
    elif word == "GEARS":
        for u, v, r_, n, mt in ((-0.18, 0.05, 0.27, 12, "g_orange"), (0.27, -0.12, 0.17, 8, "t_blue")):
            disc(mt, u, v, r_, 0.0)
            for k in range(n):
                a = 2 * math.pi * k / n
                line(mt, (u + r_ * math.cos(a), v + r_ * math.sin(a)), (u + (r_ + 0.06) * math.cos(a), v + (r_ + 0.06) * math.sin(a)), 0.05)
            disc("t_white", u, v, 0.05, 0.012)
    else:                                                         # ELECTRICITY: a battery, a lamp and the wires between
        m.box("t_red", (cx - 0.35, d, cz - 0.3), (0.34, 0.03, 0.16))
        for a, b in (((-0.18, -0.3), (0.45, -0.3)), ((0.45, -0.3), (0.45, 0.1)), ((-0.52, -0.3), (-0.6, -0.3)), ((-0.6, -0.3), (-0.6, 0.3)),
                     ((-0.6, 0.3), (0.2, 0.3))):
            line("t_iron", a, b, 0.02)
        disc("g_gold", 0.38, 0.27, 0.17, 0.01)


def science_outside(m, cyx, R0):
    """The Science Center from the street: a ribbed white planetarium dome on a pale ring, a glazed wing, a rocket on
    its pad, an armillary sphere and sun panels (B1558)."""
    # the planetarium dome with steel seams, and its springing band
    H = 9.0
    prof = lambda t: (R0 * math.cos(t), 4.1 + H * math.sin(t))
    ts = [math.pi / 2 * k / 20 for k in range(21)]
    smooth_lathe(m, "t_trim", [(Vector((0, cyx, prof(t)[1])), max(0.02, prof(t)[0])) for t in ts], sides=64)
    for k in range(20):
        a = 2 * math.pi * k / 20
        pts = [Vector((math.cos(a) * prof(t)[0] * 1.003, cyx + math.sin(a) * prof(t)[0] * 1.003, prof(t)[1] + 0.01)) for t in [math.pi / 2 * q / 12 * 0.94 for q in range(13)]]
        for p_, q_ in zip(pts, pts[1:]):
            m.beam("t_steel", p_, q_, 0.09)
    for t in (0.42, 0.84, 1.2):
        r_, z_ = prof(t)
        for k in range(48):
            a, b = 2 * math.pi * k / 48, 2 * math.pi * (k + 1) / 48
            m.beam("t_steel", (math.cos(a) * r_, cyx + math.sin(a) * r_, z_), (math.cos(b) * r_, cyx + math.sin(b) * r_, z_), 0.07)
    for k in range(64):                                                   # the bands stop at the wing's wall, clear of the way through
        a = 2 * math.pi * (k + 0.5) / 64
        if cyx + (R0 + 0.35) * math.sin(a) > -2.25:
            continue
        for mat, r_, w_, z_, h_ in (("t_trim", R0 + 0.08, 0.54, 4.125, 0.35), ("t_blue", R0 + 0.0, 0.32, 3.7, 0.5)):
            m.box(mat, (math.cos(a) * r_, cyx + math.sin(a) * r_, z_), (w_, 2 * math.pi * (r_ + w_ / 2) / 64 + 0.005, h_), rot=(0, 0, a))
    m.cyl("t_goldleaf", (0, cyx, 13.0), 0.35, 0.35, sides=20, r1=0.1)
    ball(m, "t_goldleaf", 0, cyx, 13.7, 0.42, sides=18)
    for a in (0.5, 1.6, 2.7):                                             # little orbits round the finial
        n = 28
        pts = [Vector((1.05 * math.cos(2 * math.pi * k / n), 1.05 * math.sin(2 * math.pi * k / n) * math.cos(a), 1.05 * math.sin(2 * math.pi * k / n) * math.sin(a))) + Vector((0, cyx, 13.7)) for k in range(n + 1)]
        for p_, q_ in zip(pts, pts[1:]):
            rod(m, "t_steel", p_, q_, 0.035, sides=6)
    # the porch: a blue canopy with the name on it
    yp = cyx - R0
    m.box("t_trim", (0, yp - 1.2, 3.15), (9.4, 3.6, 0.3))
    for x in (-4.3, 4.3):
        m.cyl("t_steel", (x, yp - 2.6, 0.06), 0.13, 3.0, sides=16)
        m.cyl("lamp_bulb", (x * 0.5, yp - 1.4, 2.96), 0.14, 0.05, sides=14)
        night_lamp(x * 0.5, yp - 1.4, 0.06, 2.9, halo=False)
    m.box("t_blue", (0, yp - 2.9, 4.05), (11.4, 0.3, 1.6))
    for z in (3.22, 4.88):
        m.box("t_steel", (0, yp - 2.9, z), (11.6, 0.42, 0.1))
    for x in (-3.6, 3.6):
        m.beam("t_steel", (x, yp - 2.75, 4.6), (x, yp - 0.0, 3.6), 0.07)
    text(m, "SCIENCE CENTER", 0, yp - 3.08, 4.05, 0.74, "t_white", depth=0.05)
    # the wing: tall glazing in white frames between blue fins, a stone foot, a deep cornice
    m.box("t_trim", (0, 8, 9.8), (46.8, 20.8, 0.7))
    m.box("c_roof", (0, 8, 10.1), (45.6, 19.6, 0.2))
    for sg in (-1, 1):
        xa, xb = 10.6, 22.6
        m.box("t_glass", (sg * (xa + xb) / 2, -2.03, 5.0), (xb - xa, 0.1, 7.4))
        for k in range(7):
            x = sg * (xa + k * (xb - xa) / 6)
            m.box("t_blue" if k % 2 == 0 else "t_trim", (x, -2.22, 5.0), (0.16, 0.5 if k % 2 == 0 else 0.2, 7.7))
        for z in (1.25, 3.7, 6.2, 8.75):
            m.box("t_trim", (sg * (xa + xb) / 2, -2.12, z), (xb - xa, 0.16, 0.12))
        m.box("t_ashlar", (sg * 16.7, -2.08, 0.55), (12.7, 0.26, 1.1))
        windows(m, 'x', sg * 23.0, -0.8, 16.8, 1.6, 9.0, 5, 2, 2.2, 2.4)
        m.box("t_ashlar", (sg * 23.05, 8, 0.45), (0.24, 20.1, 0.9))
    windows(m, 'y', 18.0, -22.0, 22.0, 1.6, 9.0, 11, 2, 2.2, 2.4)
    m.box("t_ashlar", (0, 18.05, 0.45), (46.1, 0.24, 0.9))
    for k in range(6):                                                    # sun panels in rows on the roof
        for r_ in range(2):
            x, y = -18.0 + k * 4.4, 4.5 + r_ * 6.5
            if abs(x) < 24:
                m.box("t_glass", (x, y, 10.95), (3.6, 2.4, 0.08), rot=(math.radians(28), 0, 0))
                m.box("t_steel", (x, y, 10.88), (3.7, 2.5, 0.06), rot=(math.radians(28), 0, 0))
                for e in (-1.4, 1.4):
                    m.beam("t_steel", (x + e, y + 0.9, 10.15), (x + e, y + 0.9, 11.35), 0.07)
                    m.beam("t_steel", (x + e, y - 0.9, 10.15), (x + e, y - 0.9, 10.45), 0.07)
    # the plaza: paving, lawns, a rocket standing on its pad beside a red gantry
    m.box("c_pave", (0, -23.0, 0.03), (54.0, 10.0, 0.06))
    for sg in (-1, 1):
        lawn(m, sg * 19.6, -10.2, 14.6, 14.6, [(5.2 * sg, 4.4, "TreeA", 0.6), (5.2 * sg, -4.6, "TreeA", 0.56)])
        for k in range(6):
            bush(m, sg * (13.6 + k * 1.9), -3.6, 0.15, 0.7)
        benches(m, sg * 10.0, -25.4, 0.06, 1)
        college_lamp(m, sg * 14.0, -26.0, 0.06)
    rx, ry = -18.0, -11.0
    m.cyl("c_pave", (rx, ry, 0.1), 3.6, 0.2, sides=40)
    m.cyl("c_concrete", (rx, ry, 0.1), 1.7, 0.55, sides=32)
    V = lambda z: Vector((rx, ry, z))
    smooth_lathe(m, "t_steel", [(V(0.65), 0.75), (V(1.0), 0.62), (V(1.45), 0.42)], sides=28, tip=False)
    body = [(1.4, 0.86), (2.4, 0.95), (4.4, 1.0), (6.6, 0.98), (8.2, 0.88), (9.4, 0.72)]
    smooth_lathe(m, "t_trim", [(V(1.4), 0.4)] + [(V(z), r_) for z, r_ in body], sides=40, tip=False)
    smooth_lathe(m, "t_red", [(V(z), r_) for z, r_ in ((9.4, 0.72), (10.2, 0.54), (10.9, 0.33), (11.5, 0.12), (11.9, 0.03))], sides=40)
    m.cyl("t_steel", (rx, ry, 11.8), 0.035, 1.1, sides=8, r1=0.01)
    for z, r_ in ((1.5, 0.885), (4.4, 1.015), (6.6, 0.995), (9.35, 0.745)):
        m.cyl("t_steel", (rx, ry, z), r_, 0.08, sides=40)
    m.cyl("t_blue", (rx, ry, 4.95), 1.012, 0.75, sides=40)
    for z in (7.4, 8.4):
        m.cyl("t_steel", (rx, ry - 0.98 + (z - 7.4) * 0.12, z), 0.27, 0.12, sides=24, rot=RX(90))
        m.cyl("t_glass", (rx, ry - 1.06 + (z - 7.4) * 0.12, z), 0.2, 0.08, sides=24, rot=RX(90))
    sl = m.slot("t_red")
    for k in range(4):                                                    # swept fins that carry it
        a = math.pi / 4 + k * math.pi / 2
        cs, sn = math.cos(a), math.sin(a)
        out = [(0.86, 3.6), (0.86, 1.5), (1.5, 0.66), (1.75, 0.66), (1.62, 1.9)]
        for e in (-1, 1):
            vs = [m.bm.verts.new((rx + u * cs - e * 0.05 * sn, ry + u * sn + e * 0.05 * cs, z)) for u, z in out]
            f = m.bm.faces.new(vs if e < 0 else vs[::-1])
            f.material_index = sl
            f.normal_update()
        for (u0, w0), (u1, w1) in zip(out, out[1:] + out[:1]):
            m.beam("t_red", (rx + u0 * cs, ry + u0 * sn, w0), (rx + u1 * cs, ry + u1 * sn, w1), 0.1)
    gx = rx + 2.5                                                         # the gantry: a braced tower and two arms
    for e in (-0.45, 0.45):
        for g in (-0.45, 0.45):
            m.beam("t_red", (gx + e, ry + g, 0.25), (gx + e, ry + g, 9.2), 0.09)
    for k in range(9):
        z = 0.4 + k * 1.08
        for g in (-0.45, 0.45):
            m.beam("t_red", (gx - 0.45, ry + g, z), (gx + 0.45, ry + g, z), 0.06)
            m.beam("t_red", (gx + g, ry - 0.45, z), (gx + g, ry + 0.45, z), 0.06)
            if k < 8:
                m.beam("t_red", (gx - 0.45, ry + g, z), (gx + 0.45, ry + g, z + 1.08), 0.045)
    for z in (4.72, 9.04):
        m.box("t_steel", (gx, ry, z), (1.1, 1.1, 0.06))
    m.box("t_steel", (gx - 1.0, ry, 4.72), (1.1, 0.4, 0.1))
    m.box("t_steel", (gx - 1.15, ry, 9.04), (1.35, 0.4, 0.1))
    # the armillary sphere: a bronze globe inside its rings on a stone drum, in a ring of flowers
    ax, ay = 18.0, -11.0
    m.cyl("c_pave", (ax, ay, 0.1), 3.6, 0.2, sides=40)
    annulus(m, "t_ashlar", ax, ay, 2.2, 2.45, 0.28, 0.66, n=36)
    m.cyl("g_soil", (ax, ay, 0.28), 2.25, 0.3, sides=36)
    for k in range(22):
        a = 2 * math.pi * k / 22
        bloom(m, ax + 1.75 * math.cos(a), ay + 1.75 * math.sin(a), 0.58, 0.3 + 0.05 * (k % 3), ("g_gold", "t_white", "t_red")[k % 3], k * 50.0)
    m.cyl("t_ashlar", (ax, ay, 0.28), 1.2, 0.8, sides=32)
    m.cyl("t_ashlar", (ax, ay, 1.08), 0.95, 0.3, sides=32, r1=0.5)
    m.cyl("statue", (ax, ay, 1.38), 0.16, 0.5, sides=16)
    zc, n = 3.55, 44
    C = Vector((ax, ay, zc))
    tilt = Matrix.Rotation(math.radians(23.5), 4, 'Y')
    for ring, (rr_, M_) in enumerate(((1.72, Matrix.Rotation(math.radians(90), 4, 'X')), (1.66, tilt), (1.6, tilt @ Matrix.Rotation(math.radians(90), 4, 'X') ), (1.6, tilt @ Matrix.Rotation(math.radians(90), 4, 'Y')))):
        pts = [C + (M_ @ Vector((rr_ * math.cos(2 * math.pi * k / n), rr_ * math.sin(2 * math.pi * k / n), 0))) for k in range(n + 1)]
        for p_, q_ in zip(pts, pts[1:]):
            rod(m, "statue" if ring % 2 == 0 else "t_goldleaf", p_, q_, 0.07 if ring < 2 else 0.05, sides=8)
    axis = tilt @ Vector((0, 0, 2.15))
    rod(m, "t_goldleaf", C - axis, C + axis, 0.045, sides=10)
    ball(m, "statue", ax, ay, zc, 0.62, sides=24)


@landmark("LmScience", "Science Center")
def lm_science_in(m):
    x0, x1, y0, y1 = hall(m, "LmScience", 46, 20, 0.0, 9.5, [(0.0, 11.0, 4.0)], outer="t_plaster", inner="t_white",
                          floor="t_floor_check", ceil="t_ceiling", T=0.4, cy=8.0, top=0.5,
                          lamps=[(-12, 8, 7.0), (12, 8, 7.0), (0, -10, 3.2)])
    # the round hall under the planetarium dome: a ring of wall panels open to the street and to the wing
    cyx, R = -10.0, 10.0
    yj = -2.0
    for k in range(20):
        a = 2 * math.pi * (k + 0.5) / 20
        px, py = math.cos(a) * (R - 0.25), cyx + math.sin(a) * (R - 0.25)
        if py > yj - 0.3:
            continue
        if k in (14, 15):                                         # the front doors (-y)
            m.box("t_ashlar", (px, py, 3.0), (0.5, 3.1, 2.0), rot=(0, 0, a))
            continue
        m.box("t_ashlar", (px, py, 2.0), (0.5, 3.1, 4.0), rot=(0, 0, a))
        # realism pass: a blue dado and lit exhibit posters on the round hall's bare gray panels
        ix, iy = math.cos(a) * (R - 0.53), cyx + math.sin(a) * (R - 0.53)
        m.box("t_blue", (ix, iy, 0.55), (0.04, 3.1, 1.1), rot=(0, 0, a))
        m.box("t_white", (ix - math.cos(a) * 0.01, iy - math.sin(a) * 0.01, 1.12), (0.04, 3.1, 0.06), rot=(0, 0, a))
        if k % 2 == 0:
            m.box("g_black", (ix, iy, 2.3), (0.04, 2.0, 1.3), rot=(0, 0, a))
            m.box(("g_orange", "t_green", "t_red", "g_tan")[(k // 2) % 4], (ix - math.cos(a) * 0.02, iy - math.sin(a) * 0.02, 2.3),
                  (0.03, 1.8, 1.1), rot=(0, 0, a))
            m.box("t_white", (ix - math.cos(a) * 0.03, iy - math.sin(a) * 0.03, 2.65), (0.02, 1.4, 0.16), rot=(0, 0, a))
            for q in range(4):                                    # lines of print, and a diagram disc beside them
                u = 0.36
                m.box("g_cream", (ix - math.cos(a) * 0.03 - math.sin(a) * u, iy - math.sin(a) * 0.03 + math.cos(a) * u, 2.4 - q * 0.16),
                      (0.02, 0.8 - 0.25 * (q == 3), 0.05), rot=(0, 0, a))
            u = -0.45
            for r_, mt, li in ((0.3, "g_cream", 0.03), (0.2, "t_blue", 0.045), (0.08, "g_gold", 0.06)):
                m.cyl(mt, (ix - math.cos(a) * li - math.sin(a) * u, iy - math.sin(a) * li + math.cos(a) * u, 2.18), r_, 0.015, sides=20,
                      rot=Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(math.radians(90), 4, 'Y'))
            m.box("lamp_bulb", (ix - math.cos(a) * 0.2, iy - math.sin(a) * 0.2, 3.1), (0.12, 1.6, 0.06), rot=(0, 0, a))
    ang = math.asin((yj - cyx) / R)
    pts = []
    for q in range(25):                                           # ceiling disc, cut along the wing's front wall
        t = (math.pi - ang) + (math.pi + 2 * ang) * q / 24
        pts.append((math.cos(t) * (R - 0.5), cyx + math.sin(t) * (R - 0.5), 3.9))
    m.cyl("t_ceiling", (0, cyx, 3.8), R - 0.5, 0.1, sides=32)       # the round hall's ceiling (a lip of it shows in the wing)
    round_terrazzo(m, 0, cyx, 0.0, R - 0.5, sides=32)
    science_outside(m, cyx, R)
    m.cyl("c_concrete", (0, cyx, 3.9), R, 0.2, sides=32)
    m.box("t_glass", (0, -2.1, 6.6), (9, 0.1, 4.0))
    m.cyl("t_trim", (16, 14, 10), 2.0, 4, sides=28)
    _DOME(m, "t_steel", (16, 14, 14), 2.3, 2.1, segs=32, rings=10)
    # exhibits: a rocket, a big globe, a pendulum, a plasma ball, a hanging plane, tables of experiments
    c_ = lambda zz: (-4.0, -13.0, zz)
    smooth_lathe(m, "t_white", [(c_(0.3), 0.55), (c_(0.9), 0.76), (c_(1.7), 0.8), (c_(2.4), 0.72)], sides=28, tip=False)
    smooth_lathe(m, "t_red", [(c_(2.4), 0.72), (c_(2.9), 0.55), (c_(3.35), 0.3), (c_(3.7), 0.05)], sides=28)
    m.cyl("t_steel", c_(0.05), 0.5, 0.27, sides=20, r1=0.36)                # the engine bell, a riveted band, a round window
    for zz in (0.95, 2.3):
        m.cyl("t_steel", c_(zz), 0.785 if zz < 1 else 0.755, 0.05, sides=28)
    m.cyl("t_steel", (-4.0, -13.68, 1.85), 0.24, 0.12, sides=20, rot=RXq(90))
    m.cyl("t_blue", (-4.0, -13.72, 1.85), 0.18, 0.12, sides=20, rot=RXq(90))
    for k in range(3):
        a = 2 * math.pi * k / 3
        m.box("t_red", (-4.0 + math.cos(a) * 0.9, -13.0 + math.sin(a) * 0.9, 0.6), (0.5, 0.08, 1.2), rot=(0, 0, a))
    m.cyl("t_wood", (4.0, -13.0, 0.0), 0.5, 0.8, sides=10)
    art_globe(m, (4.0, -13.0, 2.15), 1.3)
    m.cyl("t_plaster", (0.0, -8.5, 0.0), 1.6, 0.45, sides=24)       # the pendulum's pit: a dressed stone rim, a dark
    m.cyl("t_iron", (0.0, -8.5, 0.45), 1.35, 0.012, sides=24)        # dial with brass hour pins round its edge
    for q in range(24):
        a = 2 * math.pi * q / 24
        m.box("g_gold", (math.cos(a) * 1.22, -8.5 + math.sin(a) * 1.22, 0.5), (0.05, 0.05, 0.08 + 0.06 * (q % 6 == 0)))
    m.beam("t_iron", (0.0, -8.5, 3.85), (0.4, -8.5, 0.9), 0.02)
    m.cyl("g_gold", (0.4, -8.5, 0.6), 0.25, 0.4, sides=12)
    for k in range(5):
        tx = -16.0 + k * 8.0
        table(m, tx, 12.0, 0.0, w=2.4, d=1.2, top="t_white", legs="t_iron")
        m.cyl(("t_glass", "lamp_glass", "t_blue", "g_orange", "t_green")[k], (tx, 12.0, 0.75), 0.25, 0.5, sides=12)
    for x in (-15.0, -5.0, 5.0, 15.0):                             # industrial pendants over the wing
        pendant(m, x, 10.0, 9.5, drop=3.0, shade="t_iron")
    # a bright gallery: white walls over a blue dado, and pale tiles with blue grout in the wing
    tile_floor(m, x0, x1, yj + 0.1, y1, 0.02, step=1.0, mat="t_white", grout="t_wall_blue")
    m.box("t_blue", (0, y1 - 0.03, 0.6), (x1 - x0, 0.04, 1.2))
    for sx in (-1, 1):
        m.box("t_blue", (sx * (x1 - 0.03), (yj + y1) / 2, 0.6), (0.04, y1 - yj, 1.2))
    m.box("t_blue", (0, y1 - 0.06, 7.6), (14.0, 0.06, 1.2))                   # the gallery's name band
    text(m, "HOW THINGS WORK", 0, y1 - 0.1, 7.6, 0.7, "t_white", depth=0.03)
    for k in range(6):                                            # lit info panels along the back wall
        science_panel(m, -17.5 + k * 7.0, y1, 2.4, ("ATOMS", "MAGNETS", "LIGHT", "ORBITS", "WAVES", "GEARS")[k], -1)
    for sx in (-1, 1):
        m.box("t_blue", (sx * (5.9 + x1) / 2, y0 + 0.03, 0.6), (x1 - 5.9, 0.04, 1.2))
        m.box("t_white", (sx * (5.9 + x1) / 2, y0 + 0.04, 1.22), (x1 - 5.9, 0.06, 0.05))
    for k, px in enumerate((-19.5, -14.5, 14.5, 19.5)):           # and on the bare front wall of the wing
        science_panel(m, px, y0, 2.4, ("GRAVITY", "SOUND", "ELECTRICITY", "THE MOON")[k], 1)
    for q in range(28):                                           # a DNA helix you walk round
        a = q * 0.45
        for s in (0, math.pi):
            hx, hy, hz = -12.0 + math.cos(a + s) * 0.7, 5.0 + math.sin(a + s) * 0.7, 0.45 + q * 0.22
            ball(m, "t_red" if s else "t_blue", hx, hy, hz, 0.13, sides=12)
            if q < 27:                                            # the two strands, round tubes from ball to ball
                rod(m, "t_steel", (hx, hy, hz), (-12.0 + math.cos(a + 0.45 + s) * 0.7, 5.0 + math.sin(a + 0.45 + s) * 0.7, hz + 0.22), 0.045, sides=8)
            rod(m, ("g_gold", "t_green")[(q + (s > 0)) % 2], (hx, hy, hz), (-12.0, 5.0, hz), 0.035, sides=8)
    m.cyl("t_iron", (-12.0, 5.0, 0.0), 1.2, 0.3, sides=16)
    for k, (r, mt) in enumerate(((1.2, "g_orange"), (0.25, "t_stone"), (0.4, "g_gold"), (0.45, "t_blue"), (0.3, "t_red"), (0.9, "g_tan"))):
        px = 4.0 + k * 2.6                                        # planets hung in a row
        m.cyl("t_iron", (px, 4.0, 6.2 + r), 0.01, 9.5 - 6.2 - r, sides=4)
        ball(m, mt, px, 4.0, 6.2, r, sides=28 if r > 0.5 else 18)
        if k == 5:                                                # Saturn's rings
            m.cyl("g_cream", (px, 4.0, 6.19), r * 1.9, 0.02, sides=40)
    m.box("t_wood", (x1 - 0.6, 6.0, 0.9), (0.8, 8.0, 1.8))                    # a wall of push-button experiments
    for k in range(8):
        m.box("t_white", (x1 - 1.01, 2.6 + k * 1.0, 1.4), (0.02, 0.8, 0.5))          # a plate, a lamp over each button, print under it
        ball(m, "lamp_bulb", x1 - 1.03, 2.6 + k * 1.0 + 0.25, 1.52, 0.05, sides=10)
        for q in range(2):
            m.box("t_iron", (x1 - 1.025, 2.6 + k * 1.0, 1.24 - q * 0.05), (0.01, 0.6 - 0.2 * q, 0.02))
        m.cyl(("t_red", "g_orange", "t_green", "t_blue")[k % 4], (x1 - 1.08, 2.6 + k * 1.0, 1.4), 0.1, 0.08, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.box("t_white", (0.0, 8.0, 7.0), (6.0, 0.8, 0.3))                       # a plane hanging in the wing
    m.box("t_white", (0.0, 8.0, 7.0), (0.6, 4.0, 0.5))
    m.box("t_red", (0.0, 9.8, 7.6), (0.1, 0.6, 1.0))
    for x in (-6, 6):
        m.beam("t_iron", (x * 0.4, 8.0, 7.2), (x * 0.4, 8.0, 9.5), 0.02)
    desk(m, 10.0, 0.5, 0.0, w=3.0, d=0.8, h=1.05, mat="t_blue", top="t_white", screens=2)
    # second pass (the wing's west end was bare white): touch-screen kiosks, a ball-and-stick molecule on a plinth,
    # a magnet table, hanging sound baffles under the ceiling, colored floor rings round the exhibits and a bench
    for k in range(4):
        kx = -20.5 + k * 3.2
        m.box("t_blue", (kx, 15.5, 0.5), (0.9, 0.6, 1.0))
        m.box("g_black", (kx, 15.32, 1.2), (0.8, 0.06, 0.55), rot=(math.radians(-25), 0, 0))
        m.box("lamp_glass", (kx, 15.28, 1.2), (0.7, 0.02, 0.45), rot=(math.radians(-25), 0, 0))
    mx, my = -14.0, 6.0
    m.cyl("t_white", (mx, my, 0.0), 0.9, 0.8, sides=16)
    m.cyl("t_blue", (mx, my, 0.8), 0.92, 0.04, sides=16)
    atoms = [(0, 0, 2.2, "t_red", 0.32), (0.8, 0.3, 2.7, "t_white", 0.2), (-0.7, 0.4, 2.8, "t_white", 0.2),
             (0.1, -0.8, 2.6, "g_black", 0.26), (0.5, -1.2, 3.3, "t_white", 0.18), (-0.4, -0.2, 1.5, "t_blue", 0.26)]
    for x, y, z, mt, r in atoms:
        ball(m, mt, mx + x, my + y, z, r * 1.1, sides=20)
    for i in (1, 2, 3, 5):
        m.beam("t_iron", (mx, my, 2.2), (mx + atoms[i][0], my + atoms[i][1], atoms[i][2]), 0.05)
    m.beam("t_iron", (mx + 0.1, my - 0.8, 2.6), (mx + 0.5, my - 1.2, 3.3), 0.05)
    m.beam("t_iron", (mx - 0.4, my - 0.2, 0.84), (mx - 0.4, my - 0.2, 1.3), 0.05)
    table(m, -19.0, 4.0, 0.0, w=2.4, d=1.2, top="t_white", legs="t_iron")
    for q in range(6):
        m.box(("t_red", "t_iron")[q % 2], (-19.8 + q * 0.3, 4.0, 0.8), (0.18, 0.3, 0.06))
    for k in range(6):
        bx_ = -22.0 + k * 2.6
        m.box("t_white", (bx_, 8.0, 8.4), (0.06, 16.0, 1.0))
        for e in (-7.5, 7.5):
            m.beam("t_iron", (bx_, 8.0 + e, 8.9), (bx_, 8.0 + e, 9.5), 0.015)
    for (cx_, cy_, mt) in ((mx, my, "t_wall_blue"), (-19.0, 4.0, "g_orange")):
        m.box(mt, (cx_, cy_, 0.024), (2.8, 2.8, 0.006))
        m.box("t_white", (cx_, cy_, 0.026), (2.5, 2.5, 0.006))
    benches(m, -14.0, 11.0, 0.0, 1, gap=1.0)
    return 54, 46, 21.0


@landmark("LmTheater", "Grand Theater")
def lm_theater_in(m):
    # The foyer only (the theater thread's performance hall is a separate scene reached through the doors "to the
    # house" on the foyer's back wall, where its portal sits). Front doors stay open at street height.
    FD = [(-8.0, 4.0, 3.6), (0.0, 4.0, 3.6), (8.0, 4.0, 3.6)]
    x0, x1, y0, y1 = hall(m, "LmTheater", 34, 10.4, 0.0, 6.5, FD, outer="t_plaster_ochre", inner="t_wall_rose",
                          floor="t_floor_check", ceil="t_ceiling", T=0.4, cy=-9.0, top=0.5, door_frame="g_gold",
                          back=[(0.0, 4.0, 3.0)], lamps=[(-8, -9, 4.8), (8, -9, 4.8), (0, -6, 4.8)])
    m.box("t_plaster_ochre", (0, 12.0, 9.0), (34, 28, 18))                  # the house (solid; the show is elsewhere)
    m.box("t_plaster_ochre", (0, -9.0, 7.0 + 5.5), (34, 10.4, 11.0))         # above the foyer
    wall_x(m, "t_plaster_ochre", -2.9, -17.0, 17.0, 0.0, 7.0, 1.8, [(0.0, 4.0, 3.0)])
    m.box("t_red", (0, -2.06, 1.5), (4.0, 0.06, 3.0))                         # the house curtain behind the doors
    m.box("t_trim", (0, 6, 18.2), (34.6, 40.6, 0.6))
    wall_x(m, "t_plaster_ochre", -14.5, -17.0, 17.0, 0.0, 20.0, 1.4, [(x, w_ + 0.2, h_) for x, w_, h_ in FD])
    _COLS(m, "t_white", -12, 12, -15.8, 6.5, 11, 6, 0.45)
    m.box("t_white", (0, -15.8, 17.8), (28, 1.6, 0.8))
    m.box("g_black", (0, -18.2, 5.6), (24, 4.6, 1.4))                         # marquee with its bulbs
    # the marquee board (theater thread: it was the whole shop sign sheet smeared along the band): a lit white
    # board with black letters, as a real changeable-letter marquee, between two rows of bulbs
    m.box("sl_white", (0, -20.55, 5.6), (22, 0.08, 1.05))
    m.box("g_gold", (0, -20.56, 6.16), (22.2, 0.06, 0.06))
    m.box("g_gold", (0, -20.56, 5.04), (22.2, 0.06, 0.06))
    text(m, "GRAND THEATER", 0, -20.62, 5.83, 0.5, "g_black", depth=0.03, font="limelight")
    text(m, "HORSE SHOWS NIGHTLY", 0, -20.62, 5.29, 0.3, "t_red", depth=0.03, font="limelight")
    for k in range(23):
        m.box("lamp_bulb", (-11 + k, -20.56, 6.38), (0.18, 0.05, 0.18))
        m.box("lamp_bulb", (-11 + k, -20.56, 4.82), (0.18, 0.05, 0.18))
    m.box("t_red", (14, -16.0, 11), (1.2, 2.5, 12))                          # the upright sign
    for s in (-1, 1):                                                         # GRAND down both faces, bulb borders
        text(m, "GRAND", 14 + s * 0.65, -16.0, 11.0, 1.2, "t_white", vertical=True, depth=0.06, font="limelight",
             yaw=s * math.pi / 2)
        for z in range(6, 17):
            for e in (-1, 1):
                m.box("lamp_bulb", (14 + s * 0.62, -16.0 + e * 1.1, z), (0.05, 0.16, 0.16))
    for z in range(6, 17, 2):
        m.box("lamp_bulb", (14, -17.3, z), (0.9, 0.05, 0.25))
    # B1298 (theater thread: the front read flat tan with plain white pilasters in run 51732095033): a real theater
    # facade. Rusticated stone ground storey with a plinth, carved door surrounds and lit poster cases; a string
    # course; tall arched windows with keystones and little balconies behind the colonnade; column bases and
    # capitals; a dentil cornice, a balustraded parapet and a pediment over the centre. The marquee and its
    # lettering stay as they are (the sign thread owns them).
    FY = -14.5 - 0.7                                                       # the front face of the facade wall
    for ca, cb in ((-17.2, -10.5), (-5.5, -2.5), (2.5, 5.5), (10.5, 17.2)):   # plinth, broken at the doors (B1397:
        m.box("t_stone", ((ca + cb) / 2, FY - 0.12, 0.35), (cb - ca, 0.24, 0.7))  # a 0.7 m sill there barred the way in)
    for k in range(1, 9):                                                  # rusticated courses up to the string course
        zc = 0.7 + k * 0.62
        cuts = [(-17.0, 17.0)]
        if zc < 4.4:                                                       # broken at the door surrounds
            cuts = [(-17.0, -10.75), (-5.25, -2.75), (2.75, 5.25), (10.75, 17.0)]
        for ca, cb in cuts:
            m.box("t_trim", ((ca + cb) / 2, FY - 0.03, zc), (cb - ca, 0.06, 0.05))
    for k in range(-16, 17):                                               # staggered vertical joints
        for r in range(9):
            jx = k + (0.5 if r % 2 else 0.0)
            if abs(jx) < 17 and all(abs(jx - x) > 2.6 for x, _, _ in FD) and all(abs(jx - x) > 0.85 for x in (-4, 4, -13, 13)):
                m.box("t_trim", (jx, FY - 0.03, 1.01 + r * 0.62), (0.05, 0.06, 0.57))
    for x, dw, dh in FD:                                                   # carved stone door surrounds
        for e in (-1, 1):
            m.box("t_white", (x + e * (dw / 2 + 0.25), FY - 0.12, dh / 2 + 0.35), (0.5, 0.24, dh + 0.7))
        m.box("t_white", (x, FY - 0.15, dh + 0.55), (dw + 1.2, 0.3, 0.4))
        m.box("t_white", (x, FY - 0.08, dh + 0.85), (dw + 1.5, 0.16, 0.12))
    for x in (-4.0, 4.0, -13.0, 13.0):                                     # lit poster cases between the doors
        m.box("g_gold", (x, FY - 0.06, 2.0), (1.5, 0.12, 2.2))
        m.box("lamp_panel", (x, FY - 0.125, 2.0), (1.3, 0.02, 2.0))
        painting(m, x, FY - 0.13, 2.0, 1.1, 1.7, axis='x', sgn=-1, seed=1298 + int(x), frame="g_gold")
        m.box("t_pane", (x, FY - 0.16, 2.0), (1.32, 0.02, 2.02))
    m.box("t_white", (0, FY - 0.2, 6.75), (34.4, 0.4, 0.3))                # string course under the colonnade
    m.box("t_white", (0, FY - 0.1, 6.45), (34.2, 0.2, 0.12))
    for k in range(6):                                                     # column bases and capitals
        cx_ = -12 + k * 24 / 5
        m.box("t_white", (cx_, -15.8, 6.6), (1.2, 1.2, 0.2))
        m.cyl("t_white", (cx_, -15.8, 6.7), 0.56, 0.18, sides=16, r1=0.48)
        m.cyl("t_white", (cx_, -15.8, 16.9), 0.46, 0.25, sides=16, r1=0.62)
        m.box("t_white", (cx_, -15.8, 17.25), (1.4, 1.4, 0.18))
        for e in (-1, 1):                                                  # volutes
            m.cyl("t_white", (cx_ + e * 0.55, -16.45, 17.0), 0.14, 0.12, sides=10, rot=RXq(90))
    for k in range(5):                                                     # tall arched windows between the columns
        wx = -12 + (k + 0.5) * 24 / 5
        m.box("t_white", (wx, FY - 0.05, 11.4), (2.6, 0.1, 6.6))           # surround, up behind the voussoirs
        m.box("lamp_glass", (wx, FY - 0.11, 10.9), (2.0, 0.03, 5.0))
        head = [(wx + 1.0 * math.cos(math.pi * q / 16), 13.4 + 0.9 * math.sin(math.pi * q / 16)) for q in range(17)]
        m.prism("lamp_glass", head, 'y', FY - 0.125, FY - 0.095)        # the round head, one smooth piece of glass
        m.box("t_white", (wx, FY - 0.14, 14.45), (0.36, 0.16, 0.5))        # keystone
        for q in (-0.5, 0.0, 0.5):                                         # glazing bars
            m.box("t_white", (wx + q, FY - 0.13, 10.9), (0.05, 0.02, 5.0))
        m.box("t_white", (wx, FY - 0.13, 11.4), (2.0, 0.02, 0.05))
        m.box("t_white", (wx, FY - 0.45, 8.35), (2.4, 0.8, 0.15))          # a little balcony
        for q in range(9):
            m.cyl("t_white", (wx - 1.05 + q * 0.26, FY - 0.78, 8.42), 0.05, 0.75, sides=8)
        m.box("t_white", (wx, FY - 0.78, 9.2), (2.4, 0.14, 0.1))
    m.box("t_white", (0, -16.55, 18.4), (28.6, 1.3, 0.35))                 # cornice over the entablature
    for k in range(56):                                                    # dentils under it
        m.box("t_white", (-13.75 + k * 0.5, -17.05, 18.12), (0.22, 0.2, 0.2))
    m.box("t_white", (0, FY - 0.2, 19.8), (34.6, 0.4, 0.4))                # top cornice of the wall
    for k in range(48):                                                    # balustraded parapet on the wall top
        m.cyl("t_white", (-17.0 + 0.6 + k * 0.7, FY + 0.3, 20.0), 0.09, 0.85, sides=8, r1=0.06)
    m.box("t_white", (0, FY + 0.3, 20.93), (34.4, 0.5, 0.15))
    m.prism("t_white", [(-6.0, 21.0), (6.0, 21.0), (0.0, 23.5)], 'y', FY - 0.3, FY + 0.6)   # pediment
    m.prism("t_plaster_ochre", [(-5.2, 21.15), (5.2, 21.15), (0.0, 23.1)], 'y', FY - 0.32, FY - 0.2)
    m.cyl("g_gold", (0, FY - 0.36, 21.9), 0.6, 0.06, sides=24, rot=RXq(90))   # a gilt roundel
    m.cyl("t_plaster_ochre", (0, FY - 0.4, 21.9), 0.45, 0.06, sides=24, rot=RXq(90))
    theater_sides(m)                                                       # B1610
    # inside the foyer: the doors to the house, box office, a bar, posters, benches, palms and chandeliers
    for s in (-1, 1):
        m.box("g_gold", (s * 2.1, y1 - 0.04, 1.5), (0.16, 0.1, 3.0))
    m.box("g_gold", (0, y1 - 0.04, 3.1), (4.4, 0.1, 0.2))
    m.box("g_black", (0, y1 - 0.06, 3.7), (4.6, 0.04, 0.7))
    text(m, "TO THE HOUSE", 0, y1 - 0.09, 3.7, 0.4, "g_gold", depth=0.03)
    runner(m, 0, -9.0, 0.0, 4.0, 9.0, field="t_red", border="g_black")   # B1274: patterned, not flat
    desk(m, -12.5, y1 - 1.4, 0.0, w=3.4, d=0.8, h=1.1, mat="t_wood", top="t_plaster", screens=1)
    m.box("g_black", (-12.5, y1 - 0.07, 2.6), (3.4, 0.04, 0.8))
    text(m, "BOX OFFICE", -12.5, y1 - 0.1, 2.6, 0.36, "g_gold", depth=0.03)
    m.box("t_wood", (12.5, y1 - 1.2, 0.55), (5.0, 0.8, 1.1))                 # the bar
    m.box("t_plaster", (12.5, y1 - 1.25, 1.13), (5.1, 0.95, 0.06))
    shelves(m, 12.5, y1 - 0.25, 1.2, w=4.6, h=1.6, axis='x', seed=431, n=3)
    for sx in (-1, 1):
        for k in range(3):
            picture(m, sx * x1, -12.5 + k * 2.6, 2.2, 1.0, 1.5, axis='y', mat="t_sign", sgn=-sx)
        benches(m, sx * 7.5 - 1.1, -11.5, 0.0, 1)
        plant(m, sx * 4.0, y0 + 0.8, 0.0, 1.2)
    for x in (-8, 8):
        pendant(m, x, -9.0, 6.5, drop=1.0, shade="g_gold")
    # a picture-palace foyer: wood wainscot with a gilt rail, white pilasters, a gilt cornice, ceiling beams,
    # gilt-framed mirrors and show posters, wall sconces and velvet ropes beside the carpet (never on its center)
    for sx, xe in ((1, x0), (-1, x1)):
        m.box("t_wood", (xe + sx * 0.05, -9.0, 0.6), (0.08, y1 - y0 - 0.1, 1.2))
        m.box("g_gold", (xe + sx * 0.1, -9.0, 1.22), (0.05, y1 - y0 - 0.1, 0.06))
        m.box("g_gold", (xe + sx * 0.08, -9.0, 6.2), (0.14, y1 - y0 - 0.1, 0.22))
        for q in (-13.6, -4.6):
            m.box("t_white", (xe + sx * 0.12, q, 3.25), (0.22, 0.5, 6.5))
    for xa, xb in ((x0 + 0.1, -14.4), (-10.6, -2.4), (2.4, 9.8), (15.2, x1 - 0.1)):
        m.box("t_wood", ((xa + xb) / 2, y1 - 0.05, 0.6), (xb - xa, 0.08, 1.2))
        m.box("g_gold", ((xa + xb) / 2, y1 - 0.1, 1.22), (xb - xa, 0.05, 0.06))
    m.box("g_gold", (0, y1 - 0.08, 6.2), (x1 - x0 - 0.2, 0.14, 0.22))
    m.box("g_gold", (0, y0 + 0.08, 6.2), (x1 - x0 - 0.2, 0.14, 0.22))
    for px in (-9.9, -3.2, 3.2, 9.9):
        m.box("t_white", (px, y1 - 0.12, 3.05), (0.5, 0.22, 6.1))
        m.box("g_gold", (px, y1 - 0.14, 5.9), (0.7, 0.28, 0.3))
    for sx in (-1, 1):
        painting(m, sx * 6.5, y1, 2.9, 1.5, 2.1, axis='x', sgn=-1, seed=640 + sx)
        m.box("g_gold", (sx * 6.5, y1 - 0.02, 2.9), (1.8, 0.03, 2.4))
        for wx in (4.6, 8.4):                                           # sconces either side of the poster
            m.box("g_gold", (sx * wx, y1 - 0.12, 3.2), (0.08, 0.2, 0.3))
            m.cyl("lamp_bulb", (sx * wx, y1 - 0.26, 3.3), 0.09, 0.22, sides=10)
        m.box("g_gold", (sx * (x1 - 0.04), -4.2, 2.6), (0.04, 1.7, 3.0))    # a tall gilt mirror by the stairs
        m.box("t_pane", (sx * (x1 - 0.07), -4.2, 2.6), (0.03, 1.4, 2.7))
        for k in range(4):                                              # brass posts and velvet ropes
            py = -12.6 + k * 2.4
            m.cyl("g_gold", (sx * 2.5, py, 0.0), 0.05, 0.95, sides=10)
            m.cyl("g_gold", (sx * 2.5, py, 0.0), 0.16, 0.04, sides=12)
            m.cyl("g_gold", (sx * 2.5, py, 0.93), 0.08, 0.07, sides=10)
            if k < 3:
                m.beam("t_red", (sx * 2.5, py, 0.86), (sx * 2.5, py + 1.2, 0.7), 0.035)
                m.beam("t_red", (sx * 2.5, py + 1.2, 0.7), (sx * 2.5, py + 2.4, 0.86), 0.035)
    for bx in (-12.75, -4.25, 4.25, 12.75):                             # plaster beams across the ceiling
        m.box("t_white", (bx, -9.0, 6.36), (0.5, y1 - y0 - 0.1, 0.26))
    return 34, 46, 23.5


def city_bus(m, x, y, z, paint, num="12"):
    """A city bus along x with its nose at -x: a skirted body with a white roof, window pillars, two doors on the
    kerb side (+y), a raked windscreen, a lit route sign, bumpers, lamps, mirrors and wheels in arches."""
    L_, W_ = 12.0, 2.5
    m.box("g_black", (x, y, z + 0.5), (L_ - 0.6, W_ - 0.3, 0.3))             # chassis
    m.box(paint, (x, y, z + 1.15), (L_, W_, 1.1))                          # lower body
    m.box("t_white", (x, y, z + 1.72), (L_ + 0.02, W_ + 0.02, 0.08))         # waist stripe
    m.box("t_glass", (x + 0.2, y, z + 2.3), (L_ - 0.9, W_ - 0.04, 1.05))     # the glazed band
    m.box(paint, (x + L_ / 2 - 0.25, y, z + 2.3), (0.5, W_, 1.1))            # rear corner
    m.box("t_white", (x, y, z + 2.98), (L_, W_, 0.32))                     # roof
    m.box("t_white", (x + 1.0, y, z + 3.22), (4.0, 1.6, 0.18))               # air-con pod
    for s in (-1, 1):
        for q in range(8):                                                # window pillars
            m.box(paint, (x - L_ / 2 + 1.2 + q * 1.4, y + s * (W_ / 2 - 0.01), z + 2.3), (0.12, 0.03, 1.06))
        for wx in (-3.6, 3.9):
            m.cyl("g_black", (x + wx, y + s * 1.05, z + 0.52), 0.52, 0.34, sides=18, rot=RXq(90) @ Matrix.Translation((0, 0, -0.17)))
            m.cyl("t_iron", (x + wx, y + s * 1.24, z + 0.52), 0.28, 0.03, sides=12, rot=RXq(90) @ Matrix.Translation((0, 0, -0.015)))
            m.box("g_black", (x + wx, y + s * (W_ / 2 + 0.005), z + 1.1), (1.3, 0.02, 0.1))
        m.box("t_iron", (x - L_ / 2 - 0.12, y + s * 1.4, z + 2.5), (0.05, 0.22, 0.4))      # mirrors
        m.beam("t_iron", (x - L_ / 2 + 0.1, y + s * 1.25, z + 2.9), (x - L_ / 2 - 0.12, y + s * 1.4, z + 2.7), 0.03)
        m.box("lamp_bulb", (x - L_ / 2 - 0.02, y + s * 0.85, z + 0.95), (0.04, 0.4, 0.2))  # headlamps
        m.box("g_orange", (x - L_ / 2 - 0.02, y + s * 1.12, z + 0.95), (0.04, 0.12, 0.2))
        m.box("t_red", (x + L_ / 2 + 0.02, y + s * 0.95, z + 1.2), (0.04, 0.3, 0.4))       # tail lamps
    for dx in (-4.9, 0.4):                                               # two doors on the kerb side (+y)
        m.box("g_black", (x + dx, y + W_ / 2 + 0.015, z + 1.75), (1.3, 0.03, 2.3))
        for q in (-0.32, 0.32):
            m.box("t_glass", (x + dx + q, y + W_ / 2 + 0.035, z + 1.9), (0.56, 0.02, 1.7))
    m.box("t_glass", (x - L_ / 2 - 0.03, y, z + 2.25), (0.05, W_ - 0.3, 1.15), rot=(0, math.radians(6), 0))   # windscreen
    m.box("g_black", (x - L_ / 2 - 0.02, y, z + 3.0), (0.06, W_ - 0.5, 0.3))                # route sign
    m.box("g_orange", (x - L_ / 2 - 0.06, y - 0.5, z + 3.0), (0.02, 0.5, 0.2))
    m.box("lamp_bulb", (x - L_ / 2 - 0.06, y + 0.3, z + 3.0), (0.02, 0.9, 0.12))
    m.box("t_iron", (x - L_ / 2 - 0.1, y, z + 0.6), (0.2, W_ + 0.04, 0.25))                  # bumpers
    m.box("t_iron", (x + L_ / 2 + 0.1, y, z + 0.6), (0.2, W_ + 0.04, 0.25))
    m.box("t_white", (x - L_ / 2 - 0.21, y, z + 0.62), (0.02, 0.6, 0.16))                   # number plate
    m.box("t_glass", (x + L_ / 2 + 0.02, y, z + 2.35), (0.04, W_ - 0.5, 0.8))               # rear window
    m.box("g_black", (x + L_ / 2 + 0.02, y, z + 1.35), (0.04, 1.6, 0.6))                    # engine grille


@landmark("LmBusDepot", "Bus Terminal")
def lm_busdepot_in(m):
    m.box("c_asphalt", (0, 0, -0.05), (58, 58, 0.12))
    x0, x1, y0, y1 = hall(m, "LmBusDepot", 30, 12, 0.0, 7.6, [(0.0, 2.4, 3.0), (-8.0, 2.0, 2.8)], outer="t_brick",
                          inner="t_wall_butter", floor="t_floor_check", ceil="t_ceiling", T=0.4, cy=20.0, top=0.4,
                          lamps=[(-6, 20, 5.8), (6, 20, 5.8)])
    # warm the tall plain hall: big pale tiles, a wood dado with a rail, and a band of high windows of daylight
    tile_floor(m, x0, x1, y0, y1, 0.02, step=1.5)
    for sx in (-1, 1):
        m.box("t_wood", (sx * (x1 - 0.03), (y0 + y1) / 2, 0.6), (0.04, y1 - y0, 1.2))
        m.box("t_trim", (sx * (x1 - 0.06), (y0 + y1) / 2, 1.22), (0.06, y1 - y0, 0.06))
    m.box("t_wood", (0, y1 - 0.03, 0.6), (x1 - x0, 0.04, 1.2))
    m.box("t_trim", (0, y1 - 0.06, 1.22), (x1 - x0, 0.06, 0.06))
    for k in range(7):
        wx = -12.0 + k * 4.0
        m.box("t_trim", (wx, y1 - 0.04, 6.2), (3.0, 0.04, 1.5))
        m.box("lamp_glass", (wx, y1 - 0.07, 6.2), (2.7, 0.03, 1.2))
    m.box("c_concrete", (0, 20, 8.2), (30.5, 12.5, 0.5))
    m.box("t_ashlar", (0, 26.05, 0.4), (30.3, 0.3, 0.8))                   # B1610: the back and sides had no windows
    m.box("t_trim", (0, 26.04, 7.5), (30.3, 0.24, 0.4))
    for k in range(8):
        m.box("t_brick", (-14.5 + k * 29.0 / 7, 26.1, 3.8), (0.9, 0.3, 7.6))
    for k in range(7):
        x = -14.5 + (k + 0.5) * 29.0 / 7
        if k == 3:
            service_door(m, x, 26.2, mat="t_blue")
        else:
            tall_window(m, 'x', 26.0, 1, x, 1.7, 2.0, 2.6, bars=(3, 3))
        m.box("t_glass", (x, 26.02, 6.2), (2.7, 0.08, 1.2))
        for z in (5.55, 6.85):
            m.box("t_trim", (x, 26.07, z), (3.0, 0.18, 0.14))
        for q in (-1.4, -0.47, 0.47, 1.4):
            m.box("t_white", (x + q, 26.07, 6.2), (0.09, 0.14, 1.2))
    for s in (-1, 1):
        m.box("t_ashlar", (s * 14.62, 25.8, 0.42), (1.2, 1.0, 0.86))
        downpipe(m, s * (14.5 - 29.0 / 7), 26.22, 7.8)
    wall_x(m, "t_glass", 13.95, -10.0, 10.0, 0.6, 4.2, 0.1, [(0.0, 2.6, 2.6), (-8.0, 2.2, 2.4)])
    for k in range(4):
        y = -18 + 9 * k
        m.box("c_concrete", (0, y, 0.12), (40, 2.2, 0.24))
        m.box("g_gold", (0, y - 0.98, 0.245), (40, 0.12, 0.01))             # painted safety line at the kerb edge
        m.box("c_concrete", (0, y - 1.13, 0.12), (40, 0.06, 0.25))           # a raised kerb lip
        for x in range(-18, 19, 6):
            m.cyl("t_iron", (x, y, 0.2), 0.12, 3.6, sides=16)
            # B1295: a bolted base plate, a collar and a cross beam with brackets under the canopy (the posts
            # stood as bare black sticks into a striped sheet in Unity run 51701679494)
            m.box("t_steel", (x, y, 0.255), (0.42, 0.42, 0.03))
            for bx, by in ((-0.15, -0.15), (0.15, -0.15), (-0.15, 0.15), (0.15, 0.15)):
                m.cyl("t_steel", (x + bx, y + by, 0.27), 0.025, 0.03, sides=6)
            m.cyl("t_steel", (x, y, 0.27), 0.16, 0.1, sides=16, r1=0.13)
            m.box("t_iron", (x, y, 3.66), (0.2, 4.4, 0.18))
            for e in (-1, 1):
                rod(m, "t_iron", (x, y, 3.1), (x, y + e * 1.1, 3.6), 0.04, 0.04, sides=6)
        m.box("t_corr", (0, y, 3.9), (42, 4.6, 0.15))
        m.box("t_trim", (0, y, 3.81), (41.8, 4.5, 0.03))                   # a smooth painted soffit
        for e in (-1, 1):                                                  # fascia along both edges
            m.box("t_white", (0, y + e * 2.32, 3.86), (42.1, 0.08, 0.3))
        for x in (-15.0, -9.0, -3.0, 3.0, 9.0, 15.0):                       # strip lights under the canopy
            m.box("lamp_bulb", (x, y, 3.79), (2.4, 0.16, 0.03))
        for x in (-12, 0, 12):
            m.box("t_white", (x, y - 4.4, 0.02), (0.15, 6, 0.01))
        benches(m, -14.0, y, 0.24, 3, gap=14.0)
        if k != 2:                                                        # a bus waiting at the bay
            bx_ = (-9.0, 6.0, 0.0, 11.0)[k]
            by_ = y - 3.4
            city_bus(m, bx_, by_, 0.0, ("t_blue", "t_red", "t_green", "t_white")[k], ("12", "7", "31", "4")[k])
    # the waiting hall: ticket counter, benches, a departures board, vending machines and restroom doors
    m.box("t_wood", (8.0, y1 - 1.0, 0.55), (6.0, 0.8, 1.1))
    for k in range(3):
        m.box("t_pane", (6.0 + k * 2.0, y1 - 1.0, 1.6), (1.4, 0.04, 1.0))
    m.box("g_black", (-4.0, y1 - 0.08, 4.0), (8.0, 0.1, 1.8))
    for r in range(4):
        for c in range(9):
            m.box("lamp_bulb" if (r + c) % 4 else "g_orange", (-7.4 + c * 0.85, y1 - 0.14, 3.4 + r * 0.38), (0.6, 0.02, 0.2))
    for r in range(2):
        benches(m, -9.0, 18.5 + r * 2.2, 0.0, 4, gap=4.0)
    for k, mt in enumerate(("t_red", "t_blue")):
        m.box(mt, (x1 - 0.5, 17.0 + k * 1.2, 0.95), (0.8, 1.0, 1.9))
        m.box("t_pane", (x1 - 0.92, 17.0 + k * 1.2, 1.2), (0.04, 0.7, 0.9))     # clear glass (t_glass reads black)
    for k in range(2):
        m.box("t_wood", (x0 + 0.04, 22.0 + k * 1.6, 1.05), (0.06, 1.0, 2.1))
        m.box("t_white", (x0 + 0.08, 22.0 + k * 1.6, 2.3), (0.02, 0.4, 0.3))
    # realism pass: route signs over the counter and the board, a route map, a clock, luggage, posters, bins,
    # a coffee kiosk, and bay numbers with route boards out on the platforms
    m.box("t_blue", (8.0, y1 - 0.08, 2.9), (6.0, 0.06, 0.6))
    text(m, "TICKETS", 8.0, y1 - 0.12, 2.9, 0.32, "t_white", depth=0.01)
    m.box("t_blue", (-4.0, y1 - 0.08, 5.3), (8.0, 0.06, 0.5))
    text(m, "DEPARTURES", -4.0, y1 - 0.12, 5.3, 0.26, "t_white", depth=0.01)
    m.box("t_white", (0.5, y1 - 0.06, 2.2), (2.4, 0.04, 1.6))                 # route map
    for q, mt in enumerate(("t_red", "t_blue", "t_green", "g_orange")):
        m.box(mt, (0.5, y1 - 0.09, 1.7 + q * 0.32), (2.0, 0.01, 0.05), rot=(0, 0.2 * (q - 1.5), 0))
    m.cyl("t_white", (-12.0, y1 - 0.06, 5.0), 0.5, 0.04, sides=20, rot=RXq(90))
    m.box("g_black", (-12.0, y1 - 0.09, 5.1), (0.04, 0.02, 0.4))
    m.box("g_black", (-11.85, y1 - 0.09, 5.0), (0.3, 0.02, 0.04))
    for k in range(4):                                                    # suitcases by the benches
        m.box(("g_leather", "t_red", "t_blue", "g_black")[k], (-12.5 + k * 3.7, 17.6, 0.35), (0.45, 0.25, 0.7))
        m.box("g_black", (-12.5 + k * 3.7, 17.6, 0.78), (0.2, 0.04, 0.12))
    for k in range(3):
        painting(m, x0, 17.0 + k * 2.6, 2.6, 1.0, 1.4, axis='y', sgn=1, seed=600 + k * 3, frame="t_iron")
    for x in (-3.0, 3.0):
        m.cyl("g_black", (x, y0 + 0.6, 0.0), 0.25, 0.8, sides=10)
    m.box("t_wood", (x1 - 1.8, 23.5, 0.55), (2.2, 0.8, 1.1))                  # coffee kiosk
    m.box("g_black", (x1 - 1.4, 23.5, 1.3), (0.4, 0.35, 0.45))
    m.box("g_orange", (x1 - 1.8, 23.5, 2.6), (2.4, 1.0, 0.1))
    for k in range(4):
        y = -18 + 9 * k
        for i, x in enumerate((-12, 0, 12)):
            m.cyl("t_iron", (x - 2.0, y + 0.9, 0.24), 0.05, 2.8, sides=6)
            m.box("t_white", (x - 2.0, y + 0.88, 2.8), (2.1, 0.05, 0.7))       # B1295: a white frame round the sign
            m.box("t_blue", (x - 2.0, y + 0.88, 2.8), (1.96, 0.07, 0.56))
            # bay numbers as words: text() has no digits (they showed as gaps)
            text(m, "BAY  " + BAY_WORDS[k * 3 + i], x - 2.0, y + 0.835, 2.8, 0.22, "t_white", depth=0.012)
    # second pass: the plain ceiling gets steel beams with a lit strip between each pair, and painted ceiling
    # hangers for the departure signs
    for k in range(8):
        bx_ = x0 + 1.5 + k * (x1 - x0 - 3.0) / 7
        m.box("t_iron", (bx_, (y0 + y1) / 2, 7.6 - 0.22), (0.22, y1 - y0 - 0.1, 0.44))
        if k < 7:
            m.box("lamp_bulb", (bx_ + (x1 - x0 - 3.0) / 14, (y0 + y1) / 2, 7.6 - 0.03), (0.3, y1 - y0 - 2.0, 0.03))
    m.box("t_iron", (0, (y0 + y1) / 2, 7.6 - 0.1), (x1 - x0 - 0.1, 0.18, 0.2))
    # from outside (B1559): stone foot, piers and cornice on the brick hall, tall windows, its name and a clock on the
    # parapet, crossings and arrows on the bays, and a planted strip along the street
    yf = 13.97
    for a, b in ((-15.1, -10.1), (10.1, 15.1)):
        m.box("t_ashlar", ((a + b) / 2, yf - 0.03, 0.5), (b - a, 0.14, 1.0))
        windows(m, 'y', yf, a + 0.3, b - 0.3, 1.6, 6.6, 1, 1, 2.6, 4.6, frame="t_white", out=-1)
    windows(m, 'y', yf, -10.0, 10.0, 4.95, 7.0, 7, 1, 2.0, 1.7, frame="t_white", out=-1)
    m.box("t_ashlar", (0, yf - 0.1, 4.55), (20.6, 0.4, 0.4))
    for x in (-15.05, -10.2, 10.2, 15.05):
        m.box("t_ashlar", (x, yf - 0.1, 3.8), (0.7, 0.42, 7.6))
    for x in range(-9, 10, 3):
        if abs(x) > 1.4 and abs(x + 8) > 1.3:
            m.box("t_steel", (x, yf - 0.06, 2.4), (0.09, 0.12, 3.6))
    for x, w_ in ((0.0, 2.8), (-8.0, 2.4)):                                # frames and lights at the doors
        for e in (-1, 1):
            m.box("t_steel", (x + e * w_ / 2, yf - 0.08, 1.5), (0.12, 0.2, 3.0))
        m.box("t_steel", (x, yf - 0.08, 3.06), (w_ + 0.12, 0.2, 0.12))
    m.box("t_steel", (-3.0, yf - 1.0, 3.42), (16.0, 2.0, 0.16))             # a steel canopy over both doors
    m.box("t_blue", (-3.0, yf - 2.02, 3.42), (16.1, 0.06, 0.34))
    for x in range(-10, 5, 2):
        m.box("lamp_bulb", (x, yf - 1.0, 3.33), (0.9, 0.14, 0.03))
    for x in (-10.4, -4.0, 4.4):
        m.beam("t_steel", (x, yf - 1.8, 3.5), (x, yf - 0.05, 4.5), 0.06)
    m.box("t_ashlar", (0, 20.0, 7.85), (31.0, 13.0, 0.75))                  # the cornice, over the roof slab's edge
    m.box("t_trim", (0, 20.0, 8.28), (31.3, 13.3, 0.14))
    m.box("t_brick", (0, 14.0, 9.35), (18.0, 0.6, 2.0))
    m.box("t_ashlar", (0, 14.0, 10.43), (18.5, 0.9, 0.2))
    for sx in (-1, 1):
        m.box("t_ashlar", (sx * 9.1, 14.0, 9.45), (0.9, 0.86, 2.3))
        ball(m, "lamp_bulb", sx * 9.1, 14.0, 10.98, 0.36, sides=16)
    m.box("t_white", (-1.2, 13.68, 9.35), (14.6, 0.08, 1.56))
    m.box("t_blue", (-1.2, 13.64, 9.35), (14.3, 0.08, 1.3))
    text(m, "BUS TERMINAL", -1.2, 13.58, 9.35, 0.82, "t_white", depth=0.04)
    clock(m, "LmBusDepot", (7.35, 13.66, 9.35), "-y", 0.62)
    for sx in (-1, 1):                                                    # the side walls, with grass beside them
        xs = sx * 15.44
        m.box("t_ashlar", (xs, 20.0, 0.5), (0.14, 12.0, 1.0))
        windows(m, 'x', sx * 15.42, 15.0, 25.0, 1.9, 6.4, 3, 1, 1.9, 4.0, frame="t_white")
        lawn(m, sx * 22.6, 20.4, 11.6, 11.6, trees=((-2.6, -2.8, "TreeA", 0.6), (2.6, 2.6, "TreeA", 0.7)))
        flower_round(m, sx * 25.4, 17.4, 0.14, 1.3, seed=8 + sx)
        lawn(m, sx * 16.0, -27.2, 25.0, 3.0, trees=((-9.0, 0.0, "TreeA", 0.5), (0.0, 0.0, "TreeA", 0.55), (9.0, 0.0, "TreeA", 0.5)))
        for x in (6.0, 13.5, 20.5):
            bush(m, sx * x + 1.3, -27.2, 0.12, 0.55)
        college_lamp(m, sx * 2.9, -27.4, 0.01)
        night_lamp(sx * 2.9, -27.4, 0.01, 2.9)
        college_lamp(m, sx * 12.9, 12.0, 0.01)
        night_lamp(sx * 12.9, 12.0, 0.01, 2.9)
    for a, b in ((-25.6, -19.4), (-16.7, -10.4), (-7.7, -1.4), (1.3, 7.6), (10.3, 13.4)):  # the walk from the street to the doors
        n = int((b - a) / 0.95)
        for q in range(n):
            m.box("t_white", (-1.7, a + (q + 0.5) * (b - a) / n, 0.018), (2.3, 0.46, 0.012))
    for k in range(4):                                                    # arrows for the buses
        y = -22.4 + 9 * k
        for x in (-23.5, 22.0):
            m.box("t_white", (x, y, 0.016), (2.0, 0.16, 0.012))
            m.poly("t_white", [(x + 1.0, y - 0.45, 0.022), (x + 1.9, y, 0.022), (x + 1.0, y + 0.45, 0.022)])
    return 58, 58, 8.5


OBS_DECK = 212.0                 # the deck floor over the street; WorldBuilder.ObsDeck in WorldVistaBuilder.cs says the same


def obs_deck(m, z):
    """The open viewing deck on top of the Observation Tower (B1520): you ride the lift up and walk all the way
    round. World.WorldLookout stands the player here and draws the far world. B1590 ("you should not be
    able to jump off the observation tower deck!"): clear glass 3 m tall stands on the parapet all round, far over any
    jump, with a wooden handrail inside it, so the city still shows above and below the rail. The tower is
    placed turned half round, so here x is east and y is north; a compass bearing a is (sin a, cos a)."""
    round_terrazzo(m, 0, 0, z, 10.9, sides=28)
    m.cyl("t_plaster", (0, 0, z), 2.6, 4.9, sides=20)                       # the lift core
    m.box("t_plaster", (0, -2.1, z + 1.6), (2.6, 1.6, 3.2))
    m.box("t_trim", (0, -2.1, z + 3.26), (2.8, 1.8, 0.12))
    lifts(m, 0, -2.9, z + 0.03, n=1, face=-1, frame="g_gold", door="t_steel")
    m.box("g_black", (0, -2.93, z + 2.98), (1.5, 0.05, 0.34))
    text(m, "LIFT DOWN", 0, -2.965, z + 2.98, 0.17, "g_gold", depth=0.02)
    m.cyl("t_hall_ceiling", (0, 0, z + 4.86), 11.2, 0.14, sides=28)
    n, R = 28, 10.6
    side = 2 * R * math.sin(math.pi / n)
    for k in range(n):
        a = 2 * math.pi * (k + 0.5) / n
        x, y = math.sin(a) * R, math.cos(a) * R
        m.box("c_concrete", (x, y, z + 0.1), (side + 0.04, 0.24, 0.2), rot=(0, 0, -a))
        m.box("t_viewglass", (x, y, z + 1.6), (side - 0.02, 0.05, 2.8), rot=(0, 0, -a))
        m.box("t_steel", (x, y, z + 3.03), (side + 0.04, 0.09, 0.07), rot=(0, 0, -a))
        m.box("t_wood", (x, y, z + 1.28), (side + 0.04, 0.13, 0.08), rot=(0, 0, -a))
        b = 2 * math.pi * k / n
        m.cyl("t_iron", (math.sin(b) * R, math.cos(b) * R, z + 0.1), 0.035, 2.95, sides=8)
    for k in range(8):                                                     # stone piers carry the crown, clear of the boards
        a = math.radians(14.5 + 45 * k)
        m.box("t_ashlar", (math.sin(a) * 10.65, math.cos(a) * 10.65, z + 2.5), (0.8, 0.62, 5.0), rot=(0, 0, -a))
        m.box("t_trim", (math.sin(a) * 10.65, math.cos(a) * 10.65, z + 4.55), (1.1, 0.72, 0.3), rot=(0, 0, -a))
    for k in range(10):                                                    # lights under the roof
        a = 2 * math.pi * (k + 0.5) / 10
        m.cyl("t_iron", (math.sin(a) * 7.0, math.cos(a) * 7.0, z + 4.76), 0.24, 0.1, sides=12)
        m.cyl("lamp_bulb", (math.sin(a) * 7.0, math.cos(a) * 7.0, z + 4.73), 0.18, 0.03, sides=12)
    # what you are looking at: boards on the rail, each under the place it names (bearings from the tower)
    for deg, names in ((188, ("TUNDRA",)), (216, ("TOWN",)), (225, ("YOUR RANCH", "DESERT")), (257, ("THE SEA",)),
                       (292, ("HIGH PEAKS",))):
        a = math.radians(deg)
        for i, word in enumerate(names):
            r, zz = R - 0.13, z + 1.05 - i * 0.36
            m.box("t_white", (math.sin(a) * r, math.cos(a) * r, zz), (1.36, 0.05, 0.3), rot=(0, 0, -a))     # white plates: wood is dark in the roof's shade
            text(m, word, math.sin(a) * (r - 0.03), math.cos(a) * (r - 0.03), zz, 0.15, "g_black", depth=0.012, yaw=-a)
    for deg in (200, 250, 20, 110):                                        # benches facing the view
        a = math.radians(deg)
        c, s_ = math.cos(a), math.sin(a)
        bx, by = s_ * 6.6, c * 6.6
        m.box("t_wood", (bx, by, z + 0.45), (1.9, 0.42, 0.07), rot=(0, 0, -a))
        for u in (-0.75, 0.75):
            m.box("t_iron", (bx + c * u, by - s_ * u, z + 0.22), (0.06, 0.34, 0.4), rot=(0, 0, -a))
        seats_along(bx - c * 0.85, by + s_ * 0.85, bx + c * 0.85, by - s_ * 0.85, z + 0.49, s_, c, 0.42, 0.46, back=False)


@landmark("LmObsTower", "Observation Tower")
def lm_obstower_in(m):
    # B1542 ("TV tower looks the same as the observation tower", "Neither should look like Seattle Space Needle"):
    # a round tower of dressed stone like an old lighthouse or a castle keep, with
    # tall window strips between stone ribs, an arcade round the ticket hall at its foot and a stepped stone crown
    m.cyl("t_ashlar", (0, 0, 0), 14.6, 1.2, sides=36)
    m.cyl("t_plaster", (0, 0, 1.2), 4.2, 5.0, sides=20)                    # the lift shaft inside the hall
    for k in range(12):                                                    # the arcade: piers and round arches
        a = 2 * math.pi * (k + 0.5) / 12
        x, y = math.sin(a) * 13.3, math.cos(a) * 13.3
        m.box("t_ashlar", (x, y, 4.5), (1.5, 1.2, 6.6), rot=(0, 0, -a))
        m.box("t_trim", (x, y, 1.45), (1.8, 1.5, 0.5), rot=(0, 0, -a))
        m.box("t_trim", (x, y, 5.1), (1.75, 1.45, 0.3), rot=(0, 0, -a))
        a += math.pi / 12                                                  # the round arch to the next pier, in strips
        for t in range(24):                                                # narrow ones: 12 wide ones read as stairs (B1616)
            u = (t - 11.5) / 12 * 2.75
            lo = 4.85 + math.sqrt(max(0.0, 2.75 ** 2 - u ** 2))
            m.box("t_ashlar", (math.sin(a) * 12.85 + math.cos(a) * u, math.cos(a) * 12.85 - math.sin(a) * u, (lo + 7.9) / 2), (0.23, 1.0, 7.9 - lo), rot=(0, 0, -a))
        for u in (-2.86, 2.86):                                            # and a filler where the last strip meets the pier
            m.box("t_ashlar", (math.sin(a) * 12.85 + math.cos(a) * u, math.cos(a) * 12.85 - math.sin(a) * u, 6.37), (0.26, 0.98, 3.06), rot=(0, 0, -a))
        ring = []                                                          # a molded stone band follows the curve and hides the strips' edges
        for t in range(17):
            q = math.pi * t / 16
            u, z_ = math.cos(q) * 2.72, 4.85 + math.sin(q) * 2.72
            ring.append((math.sin(a) * 12.87 + math.cos(a) * u, math.cos(a) * 12.87 - math.sin(a) * u, z_))
        for p_, q_ in zip(ring, ring[1:]):
            m.beam("t_trim", p_, q_, 1.14, 0.29)
    m.cyl("t_ashlar", (0, 0, 7.8), 13.9, 1.8, sides=36)
    m.cyl("t_trim", (0, 0, 9.6), 14.25, 0.5, sides=36)
    # B1570 ("make the Observation Tower the tallest landmark in the game"): the deck is 212 m up, over the skyscraper's
    # 192 m mast, and the shaft steps in three times on its way there, so it stands firm at that height
    top = OBS_DECK
    steps = ((10.1, 66.0, 13.4), (66.0, 122.0, 12.2), (122.0, 172.0, 11.1), (172.0, top - 5.4, 10.0))
    for i, (z0, z1, r) in enumerate(steps):
        m.cyl("t_ashlar", (0, 0, z0), r, z1 - z0, sides=28)
        w = r / 10.3
        for k in range(28):                                                # ribs, with windows in every other bay
            a = 2 * math.pi * k / 28
            m.box("t_ashlar", (math.sin(a) * (r + 0.05), math.cos(a) * (r + 0.05), (z0 + z1) / 2), (0.75 * w, 0.8, z1 - z0 - 0.5), rot=(0, 0, -a))
            if k % 2:
                u = 2 * math.pi * (k + 0.5) / 28
                mid, lo, hi = (z0 + z1) / 2, z0 + 3.2, z1 - 3.4
                for w0, w1 in ((lo, mid - 1.4), (mid + 1.4, hi)):
                    m.box("c_fac_glass", (math.sin(u) * (r - 0.1), math.cos(u) * (r - 0.1), (w0 + w1) / 2), (0.95 * w, 0.2, w1 - w0), rot=(0, 0, -u))
                    m.box("t_trim", (math.sin(u) * (r - 0.05), math.cos(u) * (r - 0.05), w0 - 0.2), (1.3 * w, 0.4, 0.4), rot=(0, 0, -u))
                    m.box("t_trim", (math.sin(u) * (r - 0.05), math.cos(u) * (r - 0.05), w1 + 0.2), (1.3 * w, 0.4, 0.4), rot=(0, 0, -u))
        if i < 3:                                                          # a molded ledge where the next step begins
            m.cyl("t_trim", (0, 0, z1 - 1.0), r + 0.55, 0.5, sides=28)
            m.cyl("t_ashlar", (0, 0, z1 - 0.5), r + 0.45, 1.5, sides=28, r1=r - 0.9)
    m.cyl("t_trim", (0, 0, top - 5.4), 10.75, 0.7, sides=28)
    m.cyl("t_ashlar", (0, 0, top - 4.7), 10.2, 4.7, sides=28, r1=11.0)
    obs_deck(m, top)
    # the crown over the deck, in steps, with a stone lantern and a flag
    m.cyl("t_ashlar", (0, 0, top + 5), 11.3, 1.5, sides=28)
    m.cyl("t_trim", (0, 0, top + 6.5), 11.6, 0.4, sides=28)
    for k in range(28):                                                    # battlements
        a = 2 * math.pi * (k + 0.5) / 28
        m.box("t_ashlar", (math.sin(a) * 11.0, math.cos(a) * 11.0, top + 7.5), (1.35, 0.7, 1.3), rot=(0, 0, -a))
    m.cyl("t_ashlar", (0, 0, top + 6.9), 8.2, 3.4, sides=28)
    m.cyl("t_trim", (0, 0, top + 10.3), 8.5, 0.35, sides=28)
    m.cyl("t_ashlar", (0, 0, top + 10.65), 5.4, 3.2, sides=20)
    m.cyl("t_trim", (0, 0, top + 13.85), 5.7, 0.3, sides=20)
    for k in range(8):
        a = 2 * math.pi * k / 8
        m.cyl("t_trim", (math.sin(a) * 2.6, math.cos(a) * 2.6, top + 14.15), 0.26, 3.4, sides=8)
    m.cyl("lamp_bulb", (0, 0, top + 14.15), 0.9, 2.6, sides=12)                 # the lantern burns after dark
    m.cyl("t_trim", (0, 0, top + 17.55), 3.2, 0.35, sides=20)
    m.cyl("t_roof_green", (0, 0, top + 17.9), 3.0, 2.6, sides=20, r1=0.25)
    m.cyl("t_iron", (0, 0, top + 20.3), 0.07, 8.0, sides=6)
    m.box("t_red", (1.35, 0, top + 27.3), (2.5, 0.04, 1.4))
    # a round glass ticket pavilion round the foot of the shaft (B760): tickets, lifts, a souvenir stand
    for k in range(20):
        a = 2 * math.pi * k / 20
        if k == 15:                                                       # the door (-y)
            m.box("c_fac_glass", (math.cos(a) * 7.6, math.sin(a) * 7.6, 1.2 + 3.0 + 0.6), (0.2, 2.45, 1.2), rot=(0, 0, a))
            continue
        m.box("c_fac_glass", (math.cos(a) * 7.6, math.sin(a) * 7.6, 1.2 + 2.4), (0.2, 2.45, 4.8), rot=(0, 0, a))
    m.cyl("t_ceiling", (0, 0, 6.0), 7.75, 0.3, sides=20)
    round_terrazzo(m, 0, 0, 1.2, 7.4, sides=20)
    grand_steps(m, 5.0, -13.95, 1.2, 7, "t_ashlar")                        # stone steps with lamps, and the name (B1616)
    m.box("t_ashlar", (0, -13.75, 8.7), (10.6, 0.9, 1.7))
    m.box("t_trim", (0, -13.8, 9.6), (11.0, 1.1, 0.16))
    m.box("t_beam_dark", (0, -14.22, 8.68), (10.0, 0.08, 1.2))
    text(m, "OBSERVATION TOWER", 0, -14.27, 8.68, 0.72, "g_gold", depth=0.05, font="germania")
    lifts(m, 0, -4.15, 1.2, n=1, face=-1, frame="g_gold", door="t_steel")
    desk(m, -4.2, -4.0, 1.2, w=1.8, d=0.7, h=1.05, mat="t_red", top="t_white", screens=1)
    m.box("t_wood", (4.6, 1.0, 1.75), (0.6, 3.0, 1.1))
    shelves(m, 6.4, 1.0, 1.2, w=2.6, h=2.0, axis='y', seed=441, n=3)
    for sx in (-1, 1):                                                    # brass posts and rope lining the way in
        for k in range(3):
            m.cyl("g_gold", (sx * 1.4, -7.0 + k * 1.0, 1.2), 0.04, 0.95, sides=6)
        for k in range(2):
            m.beam("t_red", (sx * 1.4, -7.0 + k * 1.0, 2.05), (sx * 1.4, -6.0 + k * 1.0, 2.05), 0.03)
    for k in range(6):                                                    # photos of the view round the shaft
        a = math.pi * (0.15 + 0.7 * k / 5)
        m.box("t_sign", (math.cos(a) * 4.25, math.sin(a) * 4.25, 3.0), (1.0, 0.03, 0.7), rot=(0, 0, a + math.pi / 2))
    m.box("g_black", (0, -4.2, 4.8), (2.6, 0.05, 0.5))
    text(m, "TO THE TOP", 0, -4.25, 4.8, 0.24, "g_gold", depth=0.02)
    for x in (-2.6, 2.6):
        plant(m, x, -6.4, 1.2, 1.1)
    LAMPS["LmObsTower"] = [(0, -5.5, 4.0), (0, 5.5, 4.0)]
    LAMPS["LmObsTower:floor"] = 1.2
    return 30, 34, OBS_DECK + 28.5


def cupola(m, x, y, z, s=1.0, vane=False):
    """A louvred white cupola on a barn's ridge with a small pyramid roof, and a weather vane if asked (B1549)."""
    m.box("t_white", (x, y, z + 0.25 * s), (2.5 * s, 2.5 * s, 0.9 * s))
    m.box("t_wood_old", (x, y, z + 1.4 * s), (1.9 * s, 1.9 * s, 1.5 * s))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_white", (x + sx * 1.0 * s, y + sy * 1.0 * s, z + 1.4 * s), (0.26 * s, 0.26 * s, 1.5 * s))
    for q in range(5):
        zz = z + (0.9 + q * 0.25) * s
        for t in (-1, 1):
            m.box("t_white", (x, y + t * 0.98 * s, zz), (1.8 * s, 0.05, 0.13 * s), rot=(t * math.radians(28), 0, 0))
            m.box("t_white", (x + t * 0.98 * s, y, zz), (0.05, 1.8 * s, 0.13 * s), rot=(0, -t * math.radians(28), 0))
    m.box("t_white", (x, y, z + 2.2 * s), (2.6 * s, 2.6 * s, 0.16 * s))
    m.cyl("t_roof_green", (x, y, z + 2.28 * s), 1.95 * s, 1.3 * s, sides=4, r1=0.06, rot=Matrix.Rotation(math.pi / 4, 4, 'Z'))
    ball(m, "g_gold", x, y, z + 3.68 * s, 0.16 * s, sides=10)
    if vane:
        top = z + 3.8 * s
        m.cyl("t_iron", (x, y, top), 0.05, 1.9, sides=8)
        m.beam("t_iron", (x - 1.1, y, top + 1.0), (x + 1.1, y, top + 1.0), 0.06)
        for q in (-1, 1):
            m.beam("t_iron", (x - 1.35, y, top + 1.0), (x - 1.0, y, top + 1.0 + q * 0.2), 0.06)
            m.box("t_iron", (x + 1.0, y, top + 1.0 + q * 0.12), (0.36, 0.04, 0.16), rot=(0, q * 0.5, 0))
        z0 = top + 1.75                                                # a running horse over the arrow
        sweep(m, "t_iron", [((x - 0.62, y, z0 + 0.12), 0, 0), ((x - 0.4, y, z0 + 0.1), 0.05, 0.14), ((x, y, z0 + 0.06), 0.05, 0.13), ((x + 0.45, y, z0 + 0.12), 0.05, 0.15), ((x + 0.62, y, z0 + 0.1), 0, 0)], 8)
        sweep(m, "t_iron", [((x - 0.4, y, z0 + 0.1), 0, 0), ((x - 0.55, y, z0 + 0.25), 0.04, 0.1), ((x - 0.8, y, z0 + 0.5), 0.035, 0.07), ((x - 0.9, y, z0 + 0.6), 0, 0)], 8)
        m.beam("t_iron", (x - 0.82, y, z0 + 0.54), (x - 1.12, y, z0 + 0.42), 0.08, 0.12)
        for a, b in ((-0.45, -0.95), (-0.35, -0.7), (0.45, 0.95), (0.4, 0.75)):
            m.beam("t_iron", (x + a, y, z0 + 0.02), (x + b, y, z0 - 0.32), 0.05, 0.07)
        m.beam("t_iron", (x + 0.58, y, z0 + 0.16), (x + 1.0, y, z0 + 0.22), 0.05, 0.1)


def jump(m, x, y, z, yaw, colors, wall=False):
    """A show jump: two winged standards, striped poles and a filler of flower boxes or a painted wall (B1549)."""
    c, s = math.cos(yaw), math.sin(yaw)
    def at(u, v, w):
        return (x + u * c - v * s, y + u * s + v * c, z + w)
    for q in (-1, 1):
        m.beam("t_white", at(q * 1.85, 0, 0.04), at(q * 1.85, 0, 1.6), 0.1)
        m.beam("t_white", at(q * 2.65, 0, 0.04), at(q * 2.65, 0, 1.15), 0.08)
        m.beam("t_white", at(q * 1.85, 0, 1.55), at(q * 2.68, 0, 1.12), 0.07)
        m.beam("t_white", at(q * 1.85, 0, 0.2), at(q * 2.65, 0, 0.2), 0.07)
        for k in range(1, 4):
            u = 1.85 + k * 0.2
            m.beam("t_white", at(q * u, 0, 0.2), at(q * u, 0, 1.55 - (u - 1.85) * 0.53), 0.04)
        for u in (1.85, 2.65):
            m.beam("t_white", at(q * u, -0.35, 0.04), at(q * u, 0.35, 0.04), 0.09)
    for w in ((1.0,) if wall else (0.45, 0.75, 1.05)):
        for k in range(7):
            m.beam(colors[k % 2], at(-1.8 + k * 3.6 / 7, -0.07, w), at(-1.8 + (k + 1) * 3.6 / 7, -0.07, w), 0.1)
    if wall:
        for k in range(6):
            a, b = at(-1.65 + k * 0.55, 0.02, 0.42), at(-1.1 + k * 0.55, 0.02, 0.42)
            m.beam(colors[k % 2], a, b, 0.24, 0.8)
    else:
        m.beam("t_white", at(-1.5, 0.3, 0.14), at(1.5, 0.3, 0.14), 0.26)
        for k in range(9):
            px, py, pz = at(-1.4 + k * 0.35, 0.3, 0.32)
            ball(m, ("t_red", "g_leaf", "g_gold")[k % 3], px, py, pz, 0.13, sides=8)


def eq_outside(m):
    """The Equestrian Center from the street (B1549; it was two blank red sheds on a gray slab): white-trimmed barns with
    cupolas, a gabled porch over the arena door, Dutch doors under a shed roof along the stable, lawns
    with trees, a gravel yard and a jumping course in the outdoor ring."""
    import random
    rr = random.Random(1549)
    # ground: a gravel yard, lawns, the ring's sand
    m.box("t_gravel", (-24.0, -20.0, 0.02), (20.0, 66.0, 0.05))
    m.box("t_gravel", (25.6, 5.4, 0.021), (79.2, 14.8, 0.05))
    m.box("t_gravel", (0, -56.0, 0.022), (32.0, 19.8, 0.05))
    for cx, cy, w, d in ((41.0, -56.6, 50.0, 16.8), (-41.0, -59.0, 50.0, 12.0), (0.0, 57.0, 72.0, 18.0), (58.5, -24.0, 15.0, 44.0), (-56.5, -19.0, 19.0, 64.0), (51.0, 39.0, 30.0, 52.0), (-51.0, 39.0, 30.0, 52.0)):
        m.box("t_lawn", (cx, cy, 0.03), (w, d, 0.06))
    m.box("t_arena", (18, -24, 0.05), (64, 44, 0.1))
    # the arena barn: plinth, white boards, framed windows, eaves
    fy, bx = 12.78, 35.2
    for s in (-1, 1):
        m.box("t_stone", (s * 19.75, fy, 0.45), (30.5, 0.24, 0.9))
        m.box("t_stone", (s * bx, 30.0, 0.45), (0.3, 34.6, 0.9))
    m.box("t_white", (0, fy - 0.03, 10.85), (70.9, 0.3, 0.55))
    # the long back wall (B1611: it was one blank red sheet): a stone foot, white boards, windows and two sliding doors
    yb = 47.0
    m.box("t_stone", (0, yb + 0.06, 0.45), (70.7, 0.26, 0.9))
    m.box("t_white", (0, yb + 0.08, 10.85), (70.9, 0.3, 0.55))
    for k in range(8):
        m.box("t_white", (-35.0 + k * 10.0, yb + 0.07, 5.85), (0.42, 0.24, 9.9))
    for k in range(7):
        x = -30.0 + k * 10.0
        tall_window(m, 'x', yb, 1, x, 7.7, 4.8, 1.6, trim="t_white", bars=(6, 2))
        if k in (1, 5):                                                    # sliding doors on a rail, with crossed boards
            m.box("t_siding_red", (x, yb + 0.22, 2.2), (4.4, 0.12, 4.2))
            for e in (-1, 1):
                m.box("t_white", (x + e * 2.12, yb + 0.3, 2.2), (0.22, 0.08, 4.2))
                m.box("t_white", (x + e * 0.13, yb + 0.3, 2.2), (0.2, 0.08, 4.2))
                for zz in (0.22, 4.18):
                    m.box("t_white", (x + e * 1.1, yb + 0.302, zz), (2.0, 0.08, 0.22))
                m.beam("t_white", (x + e * 0.24, yb + 0.31, 0.32), (x + e * 2.0, yb + 0.31, 4.08), 0.18, 0.05)
                m.beam("t_white", (x + e * 0.24, yb + 0.325, 4.08), (x + e * 2.0, yb + 0.325, 0.32), 0.18, 0.05)
            m.box("t_iron", (x, yb + 0.26, 4.46), (9.0, 0.16, 0.12))
        else:
            tall_window(m, 'x', yb, 1, x, 2.0, 2.4, 2.4, trim="t_white", bars=(3, 3))
    for x in (-25.0, 5.0, 25.0):
        downpipe(m, x, yb + 0.2, 10.5)
    for k in range(8):
        m.box("t_white", (-35.0 + k * 10.0, fy + 0.05, 5.85), (0.42, 0.24, 9.9))
    for x in range(-30, 31, 10):
        for s in (-1, 1):
            m.box("t_white", (x, 12.86, 8.5 + s * 0.68), (5.4, 0.2, 0.18))
            m.box("t_white", (x + s * 2.6, 12.86, 8.5), (0.18, 0.2, 1.5))
        for q in range(1, 5):
            m.box("t_white", (x - 2.5 + q, 12.88, 8.5), (0.07, 0.12, 1.2))
    for s in (-1, 1):                                                   # the gable ends: boards, three tall windows and a round one
        ex = s * (bx + 0.12)
        m.box("t_white", (ex, 30.0, 11.0), (0.2, 35.0, 0.55))
        for y in (13.0, 21.5, 38.5, 47.0):
            m.box("t_white", (ex, y, 5.9), (0.2, 0.42, 10.0))
        for y in (17.25, 30.0, 42.75):
            m.box("t_white", (ex - s * 0.03, y, 5.2), (0.16, 2.6, 4.6))
            m.box("t_glass", (ex + s * 0.03, y, 5.2), (0.14, 2.2, 4.2))
            m.box("t_white", (ex + s * 0.08, y, 5.2), (0.1, 0.1, 4.2))
            for zz in (4.1, 5.4, 6.6):
                m.box("t_white", (ex + s * 0.08, y, zz), (0.1, 2.2, 0.09))
        turn = RY(90 * s)
        m.cyl("t_white", (ex, 30.0, 18.5), 2.7, 0.12, sides=32, rot=turn)
        m.cyl("t_litglass_window", (ex + s * 0.05, 30.0, 18.5), 2.3, 0.12, sides=32, rot=turn)
        for k in range(4):
            m.box("t_white", (ex + s * 0.2, 30.0, 18.5), (0.08, 4.7, 0.13), rot=(math.pi * k / 4, 0, 0))
        n, r = 24, 17.45                                                # a white board along the curve of the roof
        for k in range(n):
            a = math.pi * (k + 0.5) / n
            m.box("t_white", (s * 35.3, 30.0 + math.cos(a) * r, 11.0 + math.sin(a) * r), (0.5, 2 * r * math.tan(math.pi / n / 2) + 0.06, 0.5), rot=(a + math.pi / 2, 0, 0))
    for x in (-23.0, 0.0, 23.0):
        cupola(m, x, 30.0, 28.1, 1.5, vane=x == 0)
    # the porch over the arena door, tall enough to ride in under, with the sliding doors run back each side
    for s in (-1, 1):
        dx = s * 6.3
        m.box("t_siding_red", (dx, 12.6, 3.3), (4.1, 0.12, 6.4))
        for a, b in (((-1.9, 0.3), (1.9, 3.2)), ((1.9, 0.3), (-1.9, 3.2)), ((-1.9, 3.4), (1.9, 6.3)), ((1.9, 3.4), (-1.9, 6.3))):
            m.beam("t_white", (dx + a[0], 12.5, a[1]), (dx + b[0], 12.5, b[1]), 0.2, 0.06)
        for zz in (0.22, 3.3, 6.4):
            m.box("t_white", (dx, 12.5, zz), (4.1, 0.08, 0.24))
        for q in (-1, 1):
            m.box("t_white", (dx + q * 1.95, 12.5, 3.3), (0.22, 0.08, 6.4))
        for y in (8.4,):
            m.box("t_stone", (s * 8.8, y, 0.45), (0.95, 0.95, 0.9))
            m.box("t_white", (s * 8.8, y, 4.0), (0.5, 0.5, 6.4))
            m.beam("t_white", (s * 8.8, y, 5.7), (s * 7.2, y, 7.2), 0.24)
        m.box("t_white", (s * 8.8, 10.6, 7.3), (0.42, 4.4, 0.5))
    m.box("t_iron", (0, 12.5, 6.72), (16.8, 0.12, 0.12))
    m.box("t_white", (0, 8.4, 7.3), (18.1, 0.5, 0.6))
    m.prism("t_siding_red", [(-9.0, 7.6), (9.0, 7.6), (0, 11.8)], 'y', 8.3, 8.6)
    tilt, run = math.atan2(4.2, 9.0), math.hypot(10.0, 10.0 * 4.2 / 9.0)
    for s in (-1, 1):
        cx, cz = s * 5.0, 11.95 - 5.0 * 4.2 / 9.0
        m.box("t_roof_green", (cx, 10.3, cz), (run, 5.0, 0.18), rot=(0, s * tilt, 0))
        m.box("t_white", (cx, 7.78, cz - 0.05), (run, 0.14, 0.46), rot=(0, s * tilt, 0))
    m.box("t_beam_dark", (0, 8.22, 8.72), (10.4, 0.14, 1.0))
    text(m, "EQUESTRIAN CENTER", 0, 8.13, 8.72, 0.6, "g_gold", depth=0.05)
    for s in (-1, 1):                                                  # barrels of flowers and lanterns at the door
        m.cyl("t_wood_old", (s * 10.4, 11.4, 0.04), 0.5, 0.75, sides=16, r1=0.56)
        for zz in (0.18, 0.62):
            m.cyl("t_iron", (s * 10.4, 11.4, zz), 0.56, 0.05, sides=16)
        for k in range(11):
            a, q = k * 2.4, 0.13 * math.sqrt(k)
            ball(m, ("t_red", "g_leaf", "t_white", "g_leaf")[k % 4], s * 10.4 + math.cos(a) * q, 11.4 + math.sin(a) * q, 0.9 + 0.1 * (k % 3), 0.17, sides=8)
        m.beam("t_iron", (s * 4.7, 12.4, 7.05), (s * 4.7, 11.6, 7.05), 0.05)
        m.cyl("t_iron", (s * 4.7, 11.6, 6.72), 0.4, 0.3, sides=16, r1=0.08)
        m.cyl("lamp_bulb", (s * 4.7, 11.6, 6.6), 0.13, 0.14, sides=10)
        night_lamp(s * 4.7, 11.2, 0.02, 6.6)
    # the stable: Dutch doors under a shed roof you can walk along, with buckets, lanterns and name plates
    wx = -34.0
    for s in (-1, 1):                                                    # eaves boards all round, over the ceiling's edge
        m.box("t_white", (-40.0 + s * 6.08, -20.0, 6.0), (0.2, 60.5, 0.9))
        m.box("t_white", (-40.0, -20.0 + s * 30.08, 6.02), (12.1, 0.2, 0.9))
    for k in range(11):
        y = -48.9 + 5.8 * k
        m.box("t_stone", (wx + 0.08, max(-48.6, min(8.6, y)), 0.35), (0.2, 3.4 if 0 < k < 10 else 2.4, 0.7))
        py = max(-49.4, min(9.4, y))
        m.box("t_stone", (wx + 3.6, py, 0.2), (0.5, 0.5, 0.4))
        m.box("t_white", (wx + 3.6, py, 1.9), (0.24, 0.24, 3.1))
        for q in (-1, 1):
            if -49.4 < py + q < 9.4:
                m.beam("t_white", (wx + 3.6, py, 2.7), (wx + 3.6, py + q * 0.75, 3.42), 0.12)
        m.beam("t_white", (wx + 0.1, py, 4.35), (wx + 3.75, py, 3.55), 0.14)
        if 0 < k < 10:
            m.beam("t_iron", (wx + 0.15, y, 3.1), (wx + 0.55, y, 3.1), 0.04)
            m.cyl("t_iron", (wx + 0.55, y, 2.95), 0.2, 0.14, sides=8, r1=0.04)
            m.cyl("lamp_bulb", (wx + 0.55, y, 2.62), 0.1, 0.33, sides=8, r1=0.13)
            if k % 2:
                night_lamp(wx + 0.9, y, 0.02, 2.75)
    m.box("t_white", (wx + 3.6, -20.0, 3.5), (0.26, 59.6, 0.26))
    m.box("t_roof_green", (wx + 2.1, -20.0, 4.12), (4.5, 60.8, 0.1), rot=(0, math.atan2(0.8, 3.65), 0))
    m.box("c_concrete", (wx + 1.9, -20.0, 0.05), (3.6, 60.0, 0.06))
    for k in range(10):
        y = -46 + 5.8 * k
        X = wx + 0.12
        m.box("c_dark", (X - 0.03, y, 1.6), (0.08, 1.9, 3.0))
        for q in (-1, 1):
            m.box("t_white", (X + 0.02, y + q * 1.05, 1.6), (0.18, 0.2, 3.2))
        m.box("t_white", (X + 0.02, y, 3.18), (0.18, 2.5, 0.22))
        m.box("t_wood", (X + 0.05, y, 0.75), (0.1, 1.88, 1.4))                                    # the shut lower half
        for a, b in (((-0.85, 0.12), (0.85, 1.38)), ((0.85, 0.12), (-0.85, 1.38))):
            m.beam("t_white", (X + 0.12, y + a[0], a[1]), (X + 0.12, y + b[0], b[1]), 0.12, 0.04)
        for zz in (0.13, 1.4):
            m.box("t_white", (X + 0.12, y, zz), (0.05, 1.88, 0.13))
        m.box("t_iron", (X + 0.05, y, 1.5), (0.12, 1.9, 0.04))
        m.box("t_wood", (X + 0.02, y + 1.98, 2.35), (0.09, 1.55, 1.3))                              # the top half, hooked back
        for a, b in (((-0.7, 1.75), (0.7, 2.95)),):
            m.beam("t_white", (X + 0.09, y + 1.98 + a[0], a[1]), (X + 0.09, y + 1.98 + b[0], b[1]), 0.1, 0.03)
        for q in (-1, 1):
            m.box("t_white", (X + 0.09, y + 1.98, 2.35 + q * 0.58), (0.04, 1.55, 0.1))
        m.box("g_gold", (X + 0.16, y - 0.45, 1.12), (0.02, 0.36, 0.12))
        m.cyl(("t_blue", "t_red", "t_green")[k % 3], (X + 0.28, y - 1.35, 0.75), 0.13, 0.28, sides=12, r1=0.16)     # a bucket on a hook
        m.beam("t_iron", (X + 0.05, y - 1.35, 1.25), (X + 0.28, y - 1.35, 1.25), 0.025)
        for q in (-1, 1):
            m.beam("t_iron", (X + 0.28, y - 1.35 + q * 0.15, 1.02), (X + 0.28, y - 1.35, 1.25), 0.012)
    for y in (-38.0, -2.0):
        cupola(m, -40.0, y, 9.1, 1.0, vane=y > -10)
    # lamp piers where the drive meets the street, a white rail along the lawns, and trees (x within 16 stays clear for the stable hand's kit)
    for s in (-1, 1):
        m.box("t_stone", (s * 16.6, -63.4, 0.9), (1.0, 1.0, 1.8))
        m.box("t_trim", (s * 16.6, -63.4, 1.88), (1.25, 1.25, 0.16))
        m.cyl("lamp_bulb", (s * 16.6, -63.4, 2.0), 0.2, 0.5, sides=6, r1=0.27)
        night_lamp(s * 16.6, -63.4, 0.04, 2.25)
        m.cyl("t_iron", (s * 16.6, -63.4, 2.5), 0.34, 0.24, sides=6, r1=0.04)
        pole_fence(m, s * 17.4, -63.4, s * 65.4, -63.4, 0.05, mats=("t_white", "t_white"))
    for k, (x, y) in enumerate(((23, -56), (32, -58), (42, -56), (54, -58), (-23, -59), (-33, -59), (-43, -58), (-55, -59), (59, -42), (59, -29), (59, -16), (59, -4),
                                (-57, -45), (-57, -31), (-57, -17), (-57, -3), (-57, 20), (-57, 36), (-57, 52), (57, 20), (57, 36), (57, 52), (44, 58), (-44, 58))):
        shade_tree(x, y, ("TreeA", "TreeC", "TreeB")[k % 3], 0.55 + 0.05 * (k % 4), rr.uniform(0, 360))
    # the outdoor ring: a course of six jumps, and benches by the rail to watch from
    for x, y, yaw, cols, wall in ((-4, -14, 0.5, ("t_red", "t_white"), False), (10, -34, -0.3, ("t_blue", "t_white"), False), (18, -12, 1.4, ("t_green", "t_white"), True),
                                  (30, -32, 0.9, ("g_gold", "t_white"), False), (40, -16, -0.6, ("t_red", "t_white"), True), (-3, -36, 2.2, ("t_blue", "t_white"), False)):
        jump(m, x, y, 0.1, yaw, cols, wall)
    for x in (2.0, 14.0, 26.0):
        slab_bench(m, x, -0.9, 0.045, 2.4, fy=-1)
    # the yard: a stone trough, a mounting block, bales, a barrow
    m.box("t_stone", (-20.0, -8.0, 0.4), (1.1, 3.0, 0.75))
    m.box("t_water", (-20.0, -8.0, 0.79), (0.8, 2.7, 0.02))
    for k in range(3):
        m.box("t_wood", (-19.0 + k * 0.32, 3.0, 0.045 + 0.13 * (3 - k)), (0.34, 0.8, 0.26 * (3 - k)))
    for x, y, z in ((-31.6, -49.0, 0.35), (-31.6, -48.4, 0.35), (-31.6, -48.7, 0.85), (-31.6, 6.4, 0.35), (-31.6, 7.0, 0.35)):
        m.box("t_hay", (x, y, z), (1.0, 0.5, 0.5))
        for q in (-1, 1):
            m.box("t_iron", (x + q * 0.25, y, z), (0.015, 0.51, 0.51))


@landmark("LmEquestrian", "Equestrian Center")
def lm_equestrian_in(m):
    quick_mesh(m)
    eq_outside(m)
    _BBASE(m, 134, 134, "c_pave")
    # the indoor arena you ride into (B760): sand, a white rail, jumps, a viewing stand and a judge's box
    x0, x1, y0, y1 = hall(m, "LmEquestrian", 70, 34, 0.0, 11.0, [(0.0, 8.0, 6.5)], outer="t_siding_red", inner="t_wood_old",
                          floor="g_tan", ceil=None, T=0.4, cy=30.0, door_frame="t_white",
                          lamps=[(-18, 30, 9.0), (18, 30, 9.0), (0, 30, 10.0)])
    half_barrel(m, "t_roof_green", 70.4, 17.2, 11.0, cy=30.0, n=16, end="t_siding_red")
    for x in range(-30, 31, 10):
        m.box("t_glass", (x, 12.95, 8.5), (5, 0.08, 1.2))
    for x in (-24, -12, 0, 12, 24):                                     # lamps hung from the roof trusses
        m.beam("t_iron", (x, 13.2, 11.0 + 0.0), (x, 46.8, 11.0), 0.12)
        pendant(m, x, 30.0, 11.0, drop=1.6, shade="t_iron")
    for k in range(6):                                                  # sponsor boards on the kickboard
        m.box(("t_blue", "t_red", "t_green")[k % 3], (-25.0 + k * 10.0, 43.0 + 0.08, 0.8), (4.0, 0.04, 0.8))
    # a working indoor school: a pale kickboard, daylight bands, dressage letters, wall mirrors, flags
    for yw, s in ((y0, 1), (y1, -1)):
        half = (x1 - x0 - 0.2) / 2
        for ua, ub in ((-half, -4.15), (4.15, half)) if s > 0 else ((-half, half),):            # clear of the door (B1549: it hung across it)
            m.box("t_plaster", ((ua + ub) / 2, yw + s * 0.06, 5.2), (ub - ua, 0.06, 5.2))           # pale boarding above
            m.box("t_wood", ((ua + ub) / 2, yw + s * 0.1, 2.62), (ub - ua, 0.14, 0.12))
        if s > 0:
            m.box("t_plaster", (0, yw + 0.06, 7.18), (8.3, 0.06, 1.24))
        for k in range(8):
            bx = -35.0 + k * 10.0
            m.box("t_wood_old", (bx, yw + s * 0.14, 5.5), (0.3, 0.22, 11.0))            # posts under the trusses
    for wx in range(-30, 31, 10):
        m.box("lamp_glass", (wx, y1 - 0.11, 8.5), (5.0, 0.06, 1.2))
        m.box("lamp_glass", (wx, y0 + 0.11, 8.5), (5.0, 0.06, 1.2))
    for sx, xe in ((1, x0), (-1, x1)):
        m.box("t_plaster", (xe + sx * 0.06, 30, 5.2), (0.06, y1 - y0 - 0.2, 5.2))
        m.box("t_wood", (xe + sx * 0.1, 30, 2.62), (0.14, y1 - y0 - 0.2, 0.12))
    for q in range(3):                                                    # schooling mirrors on the west end
        m.box("t_wood", (x0 + 0.14, 24.0 + q * 6.0, 2.6), (0.06, 5.0, 2.8))
        m.box("t_pane", (x0 + 0.18, 24.0 + q * 6.0, 2.6), (0.03, 4.7, 2.5))
    for lt, lx, ly in (("A", -30.6, 30.0), ("C", 30.6, 30.0), ("E", 0.0, 43.6), ("B", 0.0, 16.4),
                       ("K", -20.0, 43.6), ("H", 20.0, 43.6), ("F", -20.0, 16.4), ("M", 20.0, 16.4)):
        if lt == "B":
            lx = 6.0
        m.box("t_white", (lx, ly, 0.5), (0.6, 0.6, 1.0))
        if ly > 40:
            text(m, lt, lx, ly - 0.31, 0.6, 0.5, "g_black", depth=0.01)
        else:
            m.box("g_black", (lx, ly, 1.02), (0.3, 0.3, 0.02))
    for k, mt in enumerate(("t_red", "t_white", "t_blue", "t_green", "g_gold", "t_red", "t_white", "t_blue")):
        m.box(mt, (-31.5 + k * 9.0, y1 - 0.2, 9.9), (1.4, 0.03, 0.9))            # flags along the back wall
    for jx, jy in ((-15, 30), (0, 24), (15, 34)):                         # flower boxes at the jump wings
        for s in (-1, 1):
            m.box("t_white", (jx + s * 2.3, jy, 0.2), (0.6, 0.4, 0.4))
            bush(m, jx + s * 2.3, jy, 0.5, 0.3, ("t_red", "g_leaf")[(jx + s) % 2 == 0])
    RX0, RX1, RY0, RY1 = -30.0, 30.0, 17.0, 43.0                         # the white rail round the ring
    for y in (RY0, RY1):
        for z in (0.7, 1.3):
            wall_x(m, "t_white", y, RX0, RX1, z - 0.06, z + 0.06, 0.08, [(0.0, 4.0, 1.0)] if y == RY0 else [])
    for x in (RX0, RX1):
        for z in (0.7, 1.3):
            wall_y(m, "t_white", x, RY0, RY1, z - 0.06, z + 0.06, 0.08)
    for k in range(13):
        for y in (RY0, RY1):
            px = RX0 + k * 5.0
            if y == RY0 and abs(px) < 2.5:
                continue
            m.box("t_white", (px, y, 0.7), (0.12, 0.12, 1.4))
    for k, (jx, jy, r) in enumerate(((-15, 30, 0), (0, 24, 1), (15, 34, 0))):
        for s in (-1, 1):
            m.box(("t_red", "t_blue", "t_white")[k], (jx + s * 1.8, jy, 0.8), (0.2, 0.2, 1.6))
        for z in (0.5, 0.9, 1.2):
            m.box(("t_white", "t_red")[int(z * 10) % 2], (jx, jy, z), (3.4, 0.1, 0.1))
    for r in range(4):                                               # viewing stand along the back wall
        m.box("t_wood", (0, y1 - 0.45 - (3 - r) * 0.9, (r + 1) * 0.22), (30.0, 0.9, (r + 1) * 0.44))
    m.box("t_wood", (x1 - 2.5, 20.0, 1.5), (3.0, 3.0, 3.0))               # judge's box
    m.box("t_glass", (x1 - 4.02, 20.0, 2.2), (0.04, 2.6, 1.0))
    # the stable row you walk into: an aisle along the back, ten stalls opening out to the yard
    sx0, sx1, sy0, sy1 = hall(m, "LmEquestrian", 12, 60, 0.0, 6.0, [(0.0, 3.0, 3.6)], outer="t_siding_red", inner="t_wood_old",
                              floor="c_concrete", ceil="t_ceiling", T=0.3, cx=-40.0, cy=-20.0, top=0.4,
                              back=[(0.0, 3.0, 3.6)], lamps=[(-43.5, -35, 4.6), (-43.5, -5, 4.6)])
    _P(m, "t_roof_green", (-40, -20, 6.4), 13, 61, 3.0, along="y")
    for k in range(10):
        y = -46 + 5.8 * k
        if k:
            wall_x(m, "t_wood", y - 2.9, -41.5, sx1, 0.0, 2.4, 0.08)
        m.box("t_wood", (-41.5, y, 0.65), (0.1, 2.0, 1.3))               # stall front with a gap
        for q in range(6):
            m.cyl("t_iron", (-41.5, y - 0.9 + q * 0.36, 1.3), 0.02, 1.0, sides=6)
        m.box("t_hay", (-37.5, y + 0.6, 0.3), (1.6, 1.2, 0.6))
    for k in range(6):                                               # tack on the aisle wall
        m.box("g_leather", (sx0 + 0.15, -40.0 + k * 3.5, 1.6), (0.25, 0.6, 0.5))
        m.box("t_iron", (sx0 + 0.1, -40.0 + k * 3.5, 1.9), (0.2, 0.08, 0.08))
    # second pass (the barrel roof read as a dark lid): steel arch ribs every few meters with purlins between, and
    # a translucent ridge light down the whole length
    R_ = 16.6
    for k in range(17):
        rx = -33.6 + k * 4.2
        pts = [(30.0 + R_ * math.cos(math.pi * q / 16), 11.0 + R_ * math.sin(math.pi * q / 16)) for q in range(17)]
        for (ya, za), (yb, zb) in zip(pts, pts[1:]):
            m.beam("t_iron", (rx, ya, za), (rx, yb, zb), 0.2)
    for q in (3, 5, 11, 13):
        a = math.pi * q / 16
        m.box("t_iron", (0, 30.0 + (R_ - 0.05) * math.cos(a), 11.0 + (R_ - 0.05) * math.sin(a)), (69.8, 0.15, 0.15))
    for k in range(16):                                                   # a pale board liner inside the roof
        if k in (7, 8):
            continue
        a = math.pi * (k + 0.5) / 16
        m.box("t_wood_old", (0, 30.0 + 16.7 * math.cos(a), 11.0 + 16.7 * math.sin(a)),
              (69.6, 2 * 16.7 * math.sin(math.pi / 32) + 0.04, 0.05), rot=(a + math.pi / 2, 0, 0))
    m.box("lamp_glass", (0, 30.0, 11.0 + 17.2 - 0.2), (69.6, 3.4, 0.06))
    for sy in (-1, 1):
        m.box("t_iron", (0, 30.0 + sy * 1.75, 11.0 + 17.2 - 0.25), (69.6, 0.12, 0.12))
    return 134, 134, 28.2


@landmark("LmStadium", "City Stadium")
def lm_stadium_in(m):
    _BBASE(m, 134, 134, "c_concrete")
    m.cyl("t_lawn", (0, 0, 0.0), 34.0, 0.12, sides=48)               # B1525: real turf, mown in stripes (it was flat paint)
    for k in range(-6, 7, 2):
        m.box("t_lawn_dark", (0, k * 4.0, 0.121), (39.8, 4.0, 0.004))
    m.box("t_white", (0, 0, 0.13), (40, 0.18, 0.02))               # the halfway line and the touchlines
    for sx in (-1, 1):
        m.box("t_white", (sx * 20.0, 0, 0.13), (0.18, 52.18, 0.02))
    # two tunnels through the stands (B760: walk onto the pitch), south toward the street and north
    G = [(-math.pi / 2, 0.075), (math.pi / 2, 0.075)]
    _RING(m, "c_concrete", (0, 0, 0), 37.0, 62.0, 0.0, 3.0, gap=G[0], segs=48)
    _RING(m, "t_red", (0, 0, 0), 38.0, 56.0, 3.0, 18.0, segs=48, r_in1=56.0, r_out1=58.0)
    _RING(m, "t_wall_gray", (0, 0, 0), 58.0, 60.2, 3.0, 20.0, segs=72)   # B1606: the back wall of the open concourses
    stadium_outside(m)
    _RING(m, "c_roof", (0, 0, 0), 46.0, 63.0, 22.0, 22.8, segs=48)
    m.box("t_iron", (0, -49.5, 2.85), (5.6, 25.0, 0.1))                      # tunnel roof under the stands
    for k in range(6):                                                    # tunnel lights, team banners, turnstiles
        m.box("lamp_glass", (0, -60.0 + k * 4.2, 2.78), (1.2, 0.3, 0.05))
    for sx in (-1, 1):
        for k in range(3):
            m.box(("t_blue", "t_red")[sx > 0], (sx * 2.68, -56.0 + k * 6.0, 1.7), (0.04, 1.6, 1.8))
            m.box("t_white", (sx * 2.66, -56.0 + k * 6.0, 1.7), (0.02, 0.9, 0.2))
    # turnstiles at the sides only: the middle lane stays open 2.2 m wide, so a horse and rider can come and go
    # (user, Dec 25: "when you go to the stadium, it takes you on the field - and you can't get out"; B1419)
    for x in (-2.3, -1.5, 1.5, 2.3):
        m.box("t_iron", (x, -61.0, 0.5), (0.25, 0.9, 1.0))
        m.beam("t_iron", (x + 0.12, -61.0, 0.95), (x + 0.6, -61.0, 0.95), 0.04)
    for sx in (-1, 1):
        m.box("t_wall_gray", (sx * 2.75, -49.5, 1.5), (0.1, 25.0, 3.0))
        # realism pass (bare tunnel walls): a team-colored dado with a white line, a steel handrail on brackets,
        # a cable tray under the roof
        m.box(("t_blue", "t_red")[sx > 0], (sx * 2.695, -49.5, 0.5), (0.01, 25.0, 1.0))
        m.box("t_white", (sx * 2.69, -49.5, 1.02), (0.012, 25.0, 0.06))
        m.box("t_iron", (sx * 2.58, -49.5, 1.0), (0.05, 24.6, 0.05))
        for k in range(9):
            m.box("t_iron", (sx * 2.64, -61.5 + k * 3.0, 0.97), (0.08, 0.04, 0.04))
        m.box("t_iron", (sx * 2.1, -49.5, 2.68), (0.4, 25.0, 0.06))
        for k in range(9):
            m.box("t_iron", (sx * 2.1, -61.5 + k * 3.0, 2.76), (0.03, 0.03, 0.12))
    for a in range(0, 360, 30):
        x, y = 58.5 * math.cos(math.radians(a)), 58.5 * math.sin(math.radians(a))
        m.beam("t_white", (x, y, 18.6), (x * 0.82, y * 0.82, 22.1), 0.4)
    for sx in (-1, 1):
        for sy in (-1, 1):
            x, y = sx * 50, sy * 50
            m.cyl("t_iron", (x, y, 0), 0.6, 34, sides=10, r1=0.35)
            m.box("t_iron", (x * 0.98, y * 0.98, 34.5), (5, 1.2, 3), rot=(0, 0, math.atan2(y, x) + math.pi / 2))
            m.box("lamp_glass", (x * 0.96, y * 0.96, 34.5), (4.4, 0.2, 2.4), rot=(0, 0, math.atan2(y, x) + math.pi / 2))
    m.box("c_concrete", (0, 62, 2.0), (10, 6, 4))
    m.box("t_blue", (0, -64.0, 4.4), (6.6, 0.3, 1.2))
    text(m, "GATE A", 0, -64.18, 4.4, 0.6, "t_white", depth=0.03)
    # on the pitch: goals, team benches, a scoreboard
    for sy in (-1, 1):
        y = sy * 26.0
        rod(m, "t_white", (-3.72, y, 2.44), (3.72, y, 2.44), 0.06, sides=12)      # B1521: round posts and a real net (it
        for sx in (-1, 1):                                                       # was one blank white sheet)
            rod(m, "t_white", (sx * 3.66, y, 0.1), (sx * 3.66, y, 2.44), 0.06, sides=12)
            rod(m, "t_steel", (sx * 3.66, y, 2.44), (sx * 3.66, y + sy * 0.9, 2.4), 0.03, sides=8)
            rod(m, "t_steel", (sx * 3.66, y + sy * 0.9, 2.4), (sx * 3.66, y + sy * 1.9, 0.14), 0.03, sides=8)
            rod(m, "t_steel", (sx * 3.66, y, 0.14), (sx * 3.66, y + sy * 1.9, 0.14), 0.03, sides=8)
            for k in range(1, 8):                                                # the side nets
                u = k / 8
                m.beam("t_white", (sx * 3.66, y + sy * 1.9 * u, 0.14), (sx * 3.66, y + sy * 1.9 * u, 2.42 if u < 0.47 else 2.4 - (u * 1.9 - 0.9) * 2.26), 0.014)
                zz = 0.14 + 2.26 * u
                m.beam("t_white", (sx * 3.66, y, zz), (sx * 3.66, y + sy * (1.9 - 1.0 * u), zz), 0.014)
        rod(m, "t_steel", (-3.66, y + sy * 1.9, 0.14), (3.66, y + sy * 1.9, 0.14), 0.03, sides=8)
        for k in range(1, 25):                                                   # over the top and down the back
            xx = -3.66 + 7.32 * k / 25
            m.beam("t_white", (xx, y, 2.42), (xx, y + sy * 0.9, 2.4), 0.014)
            m.beam("t_white", (xx, y + sy * 0.9, 2.4), (xx, y + sy * 1.9, 0.14), 0.014)
        for k in range(12):
            yy, zz = (y + sy * 0.3 * k, 2.42) if k < 4 else (y + sy * (0.9 + (k - 3) / 8.5), 2.4 - 2.26 * (k - 3) / 8.5)
            m.beam("t_white", (-3.66, yy, zz), (3.66, yy, zz), 0.014)
        for bw, bd in ((20.0, 8.0), (11.0, 3.4)):                                # the goal areas marked on the turf
            m.box("t_white", (0, y - sy * bd, 0.13), (bw, 0.18, 0.02))
            for sx in (-1, 1):
                m.box("t_white", (sx * bw / 2, y - sy * bd / 2, 0.13), (0.18, bd, 0.02))
        m.box("t_white", (0, y, 0.13), (40, 0.18, 0.02))
    for k in range(48):                                                          # the center circle
        a, b = 2 * math.pi * k / 48, 2 * math.pi * (k + 1) / 48
        m.beam("t_white", (7 * math.cos(a), 7 * math.sin(a), 0.13), (7 * math.cos(b), 7 * math.sin(b), 0.13), 0.18, 0.02)
    for sx in (-1, 1):
        m.box("t_blue" if sx < 0 else "t_red", (sx * 6.0, 33.0, 0.5), (6.0, 0.6, 1.0))
        m.box("t_pane", (sx * 6.0, 33.4, 1.6), (6.0, 0.05, 1.2))
    m.box("g_black", (0, 40.0, 12.0), (14.0, 0.5, 6.0))
    for r in range(3):
        m.box("lamp_bulb", (0, 39.7, 10.4 + r * 1.6), (12.0, 0.02, 0.6))
    # realism pass: rows of seats up the stands in club colors, advertising boards round the pitch, corner flags,
    # a center circle and a players' tunnel sign
    for i in range(13):
        r = 39.0 + i * 1.4
        z = 3.0 + (r - 38.0) * 15.0 / 18.0
        seg = 2 * math.pi * r / 48 - 0.25
        for k in range(48):
            a_ = 2 * math.pi * (k + 0.5) / 48
            col = "t_white" if (k % 8 in (3, 4) and 4 <= i <= 8) else ("t_blue" if (k // 12) % 2 else "t_red")
            m.box(col, (r * math.cos(a_), r * math.sin(a_), z + 0.2), (seg, 0.5, 0.4), rot=(0, 0, a_ + math.pi / 2))
    for k in range(48):
        a_ = 2 * math.pi * (k + 0.5) / 48
        if abs(math.atan2(math.sin(a_ + math.pi / 2), math.cos(a_ + math.pi / 2))) < 0.12:
            continue
        m.box(("g_orange", "t_white", "t_blue", "t_green")[k % 4], (36.85 * math.cos(a_), 36.85 * math.sin(a_), 0.6),
              (2 * math.pi * 36.85 / 48 - 0.3, 0.12, 0.9), rot=(0, 0, a_ + math.pi / 2))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.cyl("t_white", (sx * 20.0, sy * 26.0, 0.12), 0.03, 1.5, sides=6)
            m.box("g_orange", (sx * 20.0 + 0.2, sy * 26.0, 1.45), (0.4, 0.01, 0.28))
    m.cyl("t_white", (0, 0, 0.125), 4.6, 0.01, sides=32)
    m.cyl("t_green", (0, 0, 0.13), 4.4, 0.012, sides=32)
    m.box("t_blue", (0, -37.2, 2.45), (5.4, 0.12, 0.8))
    text(m, "TO THE PITCH", 0, -37.28, 2.45, 0.42, "t_white", depth=0.02)
    LAMPS["LmStadium"] = [(0, -55.0, 2.4)]
    LAMPS["LmStadium:floor"] = 0.0
    return 134, 134, 36.0


def college_front(m, face, at, sg, a0, a1, H, skip=(), up=()):
    """The front of a college range (B1535: the quad's ranges were blank brick): a stone plinth and string course,
    buttresses, two rows of tall leaded windows in stone surrounds and an oak door in the middle. face is the wall's
    normal axis, at its plane, sg the way it faces. skip lists (from, to) stretches of the ground floor that stay
    clear of windows, plinth and door (a wall with its own way in), and up the stretches of the upper floor."""
    def B(mat, a, z, out, sa, sz, dp):
        m.box(mat, (at + sg * out, a, z) if face == "x" else (a, at + sg * out, z), (dp, sa, sz) if face == "x" else (sa, dp, sz))
    L, mid = a1 - a0, (a0 + a1) / 2
    clear = lambda a, w: all(a + w / 2 <= u or a - w / 2 >= v for u, v in skip)
    n = max(2, int(L / 5.0))
    n += 1 - n % 2                                                   # a middle bay for the door
    bay = L / n
    e = a0
    for u, v in sorted(skip) if skip else ((mid - 1.3, mid + 1.3),):    # the plinth stops at the doors
        B("t_ashlar", (e + u) / 2, 0.5, 0.08, u - e, 1.0, 0.16)
        e = v
    B("t_ashlar", (e + a1) / 2, 0.5, 0.08, a1 - e, 1.0, 0.16)
    B("t_ashlar", mid, 7.0, 0.07, L, 0.3, 0.14)
    for k in range(n + 1):
        a = min(max(a0 + k * bay, a0 + 0.35), a1 - 0.35)
        if not clear(a, 0.9):
            continue
        B("t_brick", a, 5.6, 0.2, 0.7, 11.2, 0.4)
        B("t_ashlar", a, 11.3, 0.21, 0.8, 0.25, 0.44)
        B("t_ashlar", a, 0.5, 0.25, 0.84, 1.0, 0.5)
    for k in range(n):
        a = a0 + (k + 0.5) * bay
        for z0, h in ((1.9, 3.6), (8.2, 3.6)):
            if z0 < 5 and (not clear(a, 2.6) if skip else k == n // 2):
                continue
            if z0 > 5 and any(a + 1.3 > u and a - 1.3 < v for u, v in up):
                continue
            lit = "t_litglass_window" if (k * 7 + int(z0)) % 5 == 0 else "t_glass"
            B(lit, a, z0 + h / 2, 0.02, 1.7, h, 0.04)
            for t in (-1, 1):
                B("t_ashlar", a + t * 0.96, z0 + h / 2, 0.07, 0.24, h + 0.3, 0.14)
            B("t_ashlar", a, z0 + h + 0.14, 0.08, 2.3, 0.3, 0.18)
            B("t_ashlar", a, z0 - 0.1, 0.13, 2.4, 0.2, 0.28)
            B("t_ashlar", a, z0 + h / 2, 0.06, 0.12, h, 0.08)
            B("t_ashlar", a, z0 + h * 0.66, 0.06, 1.7, 0.12, 0.08)
            for q in range(1, 9):                                    # leading
                B("t_iron", a, z0 + h * q / 9, 0.045, 1.7, 0.02, 0.012)
            for q in (-0.64, -0.42, -0.2, 0.2, 0.42, 0.64):
                B("t_iron", a + q, z0 + h / 2, 0.045, 0.02, h, 0.012)
    if not skip:                                                     # the oak door under a stone arch block, with a step
        B("t_wood_old", mid, 1.45, 0.05, 1.9, 2.9, 0.1)
        for q in range(7):
            B("t_beam_dark", mid - 0.84 + q * 0.28, 1.45, 0.105, 0.03, 2.8, 0.02)
        for z in (0.6, 2.2):
            B("t_iron", mid, z, 0.12, 1.7, 0.09, 0.03)
        for t in (-1, 1):
            B("t_ashlar", mid + t * 1.13, 1.6, 0.13, 0.36, 3.2, 0.26)
            B("g_gold", mid + t * 0.14, 1.3, 0.15, 0.06, 0.2, 0.06)
        B("t_ashlar", mid, 3.2, 0.14, 2.7, 0.5, 0.3)
        B("t_ashlar", mid, 3.55, 0.17, 3.0, 0.18, 0.36)
        B("t_ashlar", mid, 0.09, 0.55, 2.4, 0.14, 0.9)


def college_lamp(m, x, y, z):
    """A black iron walk lamp with a lit lantern head (B1535)."""
    m.cyl("t_iron", (x, y, z), 0.16, 0.35, sides=12, r1=0.09)
    m.cyl("t_iron", (x, y, z + 0.35), 0.05, 2.5, sides=10, r1=0.04)
    m.cyl("t_iron", (x, y, z + 2.85), 0.05, 0.08, sides=6, r1=0.15)
    m.cyl("lamp_bulb", (x, y, z + 2.93), 0.13, 0.38, sides=6, r1=0.19)
    m.cyl("t_iron", (x, y, z + 3.31), 0.23, 0.2, sides=6, r1=0.03)
    night_lamp(x, y, z, 3.1)                                               # lights the walk after dark (B1552)


def college_gatehouse(m, x, y):
    """The University's way in (B1546, user: its pillars "shouldn't look like University of Missouri"): no columns, but a
    stone gatehouse of our own, built out from the wall at y toward -y. One great arch in the shape of a horseshoe,
    between two eight-sided stair turrets, under a steep slate gable with a round window."""
    W, H, D, T = 7.0, 9.4, 4.8, 0.9                                 # half width, eaves, depth, wall thickness
    c, r = 2.9, 4.0                                                  # the arch: a circle cut off by the floor
    yf = y - D
    lo = -math.asin(c / r)
    k0 = math.atan2(H - c, W)
    A = [lo + (k0 - lo) * k / 10 for k in range(10)] + [k0 + (math.pi - 2 * k0) * k / 16 for k in range(16)]
    A += [math.pi - k0 + (k0 - lo) * k / 10 for k in range(11)]
    rows = []
    for k, a in enumerate(A):
        if k <= 10:
            o = (W, H * k / 10)
        elif k <= 26:
            o = (W - 2 * W * (k - 10) / 16, H)
        else:
            o = (-W, H * (36 - k) / 10)
        i = (r * math.cos(a), max(0.0, c + r * math.sin(a)))
        rows.append([m.bm.verts.new((x + px, py, pz)) for (px, pz), py in ((i, yf), (o, yf), (o, yf + T), (i, yf + T))])
    slot = m.slot("t_ashlar")
    for a, b in zip(rows, rows[1:]):
        for i in range(4):
            j = (i + 1) % 4
            m.bm.faces.new((a[i], a[j], b[j], b[i])).material_index = slot
    for s in (-1, 1):
        m.box("t_ashlar", (x + s * (W - 0.4), (yf + T + y) / 2, H / 2), (0.8, D - T, H))                    # side walls
        m.box("t_trim", (x + s * (W - 0.95), (yf + T + y) / 2, 0.45), (0.3, D - T, 0.12))                   # a bench along each
        m.box("t_ashlar", (x + s * (W - 0.95), (yf + T + y) / 2, 0.2), (0.24, D - T, 0.4))
    # the horseshoe: a pale band round the arch with its nail holes, on both ends a turned heel
    n, band = 44, []
    for k in range(n + 1):
        a = lo - 0.02 + (math.pi - 2 * lo + 0.04) * k / n
        band.append([m.bm.verts.new((x + math.cos(a) * q, py, c + math.sin(a) * q)) for q, py in ((r - 0.01, yf - 0.16), (r + 0.8, yf - 0.16), (r + 0.8, yf + 0.02), (r - 0.01, yf + 0.02))])
    slot = m.slot("t_trim")
    for a, b in zip(band, band[1:]):
        for i in range(4):
            m.bm.faces.new((a[i], a[(i + 1) % 4], b[(i + 1) % 4], b[i])).material_index = slot
    for s in (-1, 1):
        for q in (12, 30, 48, 66):
            a = math.radians(q if s > 0 else 180 - q)
            m.box("t_iron", (x + math.cos(a) * (r + 0.42), yf - 0.18, c + math.sin(a) * (r + 0.42)), (0.13, 0.05, 0.3), rot=(0, -a, 0))
        hx = math.sqrt(r * r - c * c) + 0.42
        m.box("t_trim", (x + s * hx, yf - 0.14, 0.22), (0.96, 0.4, 0.44))
    # the porch inside: flags, a boarded ceiling on beams, lanterns
    m.box("t_ashlar", (x, (yf + y) / 2, 0.03), (2 * W - 1.6, D, 0.06))
    m.box("t_wood", (x, (yf + T + y) / 2, H - 0.25), (2 * W - 1.6, D - T, 0.1))
    for k in range(5):
        m.box("t_beam_dark", (x - 5.0 + k * 2.5, (yf + T + y) / 2, H - 0.45), (0.26, D - T, 0.34))
    for s in (-1, 1):
        lx = x + s * 4.4
        m.beam("t_iron", (lx, y - 2.0, H - 0.5), (lx, y - 2.0, 5.1), 0.04)
        m.cyl("lamp_bulb", (lx, y - 2.0, 4.5), 0.16, 0.45, sides=6, r1=0.22)
        m.cyl("t_iron", (lx, y - 2.0, 4.95), 0.28, 0.2, sides=6, r1=0.03)
        m.cyl("t_iron", (lx, y - 2.0, 4.42), 0.1, 0.08, sides=6, r1=0.17)
    # the gable, its coping and round window
    peak = H + 5.2
    m.prism("t_ashlar", [(x - W, H), (x + W, H), (x, peak)], 'y', yf, yf + T)
    m.box("t_trim", (x, yf - 0.04, H), (2 * W, 0.3, 0.3))
    tilt = math.atan2(peak - H, W)
    ln = math.hypot(W, peak - H)
    for s in (-1, 1):
        nx, nz = s * math.sin(tilt), math.cos(tilt)
        mx, mz = x + s * W / 2, (H + peak) / 2
        m.box("t_roof_slate", (mx + nx * 0.1, (yf + T + y) / 2, mz + nz * 0.1), (ln + 0.1, D - T, 0.2), rot=(0, s * tilt, 0))
        m.box("t_trim", (mx + nx * 0.18, yf + T / 2, mz + nz * 0.18), (ln + 0.2, T + 0.3, 0.36), rot=(0, s * tilt, 0))
    m.cyl("t_trim", (x, yf + T / 2, peak + 0.1), 0.3, 0.5, sides=8, r1=0.18)
    ball(m, "t_trim", x, yf + T / 2, peak + 0.8, 0.3, sides=12)
    wz = H + 1.95
    m.cyl("t_trim", (x, yf - 0.14, wz), 1.35, 0.16, sides=32, rot=RXq(-90))
    m.cyl("t_litglass_window", (x, yf - 0.17, wz), 1.08, 0.1, sides=32, rot=RXq(-90))
    m.cyl("t_trim", (x, yf - 0.22, wz), 0.3, 0.1, sides=16, rot=RXq(-90))
    for k in range(8):
        a = math.pi * k / 4
        m.box("t_trim", (x + math.cos(a) * 0.68, yf - 0.2, wz + math.sin(a) * 0.68), (0.82, 0.08, 0.09), rot=(0, -a, 0))
    m.box("t_beam_dark", (x, yf - 0.1, 8.42), (8.6, 0.12, 0.86))
    text(m, "CITY UNIVERSITY", x, yf - 0.18, 8.42, 0.5, "g_gold", depth=0.04)
    # the stair turrets
    for s in (-1, 1):
        tx, ty, R_, top = x + s * (W + 0.35), yf + 0.75, 1.35, 12.6
        eighth = Matrix.Rotation(math.pi / 8, 4, 'Z')
        m.cyl("t_ashlar", (tx, ty, 0), R_ + 0.18, 1.0, sides=8, rot=eighth)
        m.cyl("t_ashlar", (tx, ty, 1.0), R_, top - 1.0, sides=8, rot=eighth)
        for z in (1.0, 5.0, H, top - 0.35):
            m.cyl("t_trim", (tx, ty, z), R_ + 0.13, 0.24, sides=8, rot=eighth)
        m.cyl("t_roof_slate", (tx, ty, top), R_ + 0.32, 4.6, sides=8, r1=0.04, rot=eighth)
        ball(m, "g_gold", tx, ty, top + 4.65, 0.16, sides=10)
        f = (R_ * math.cos(math.pi / 8))
        for z in (2.7, 6.8, 10.6):                                       # slit windows winding up the stair
            m.box("t_trim", (tx, ty - f - 0.02, z), (0.52, 0.1, 1.5))
            m.box("t_litglass_window" if z == 6.8 else "t_glass", (tx, ty - f - 0.05, z), (0.24, 0.08, 1.2))


@landmark("LmUniversity", "City University")
def lm_university_in(m):
    _BBASE(m, 134, 134, "t_cobble")
    for (cx, cy, w, d, rot) in ((0, -48, 50, 14, "x"), (-46, 0, 18, 64, "y"), (46, 0, 18, 64, "y")):
        m.box("t_brick", (cx, cy, 7), (w, d, 14))
        m.box("t_ashlar", (cx, cy, 14.2), (w + 0.6, d + 0.6, 0.5))
        _P(m, "t_roof_slate", (cx, cy, 14.4), w + 0.8, d + 0.8, 6, along=rot)
    # the north hall is the Great Hall you walk into (B760): long tables, portraits, a lectern, chandeliers, a library
    x0, x1, y0, y1 = hall(m, "LmUniversity", 76, 18, 0.0, 13.6, [(-2.0, 2.2, 3.8), (2.0, 2.2, 3.8), (-26.0, 2.0, 3.0), (26.0, 2.0, 3.0)],
                          outer="t_brick", inner="t_plaster", floor="t_plaster", ceil="t_ceiling", T=0.5, cy=44.0, top=0.4,
                          lamps=[(-20, 44, 9.0), (0, 44, 9.0), (20, 44, 9.0)])
    m.box("t_ashlar", (0, 44, 14.02), (76.6, 18.6, 0.86))
    _P(m, "t_roof_slate", (0, 44, 14.4), 76.8, 18.8, 6, along="x")
    m.box("t_brick", (0, 44, 21.2), (10, 10, 13.6))                      # bell tower, rising from the roof
    m.box("t_ashlar", (0, 44, 28.3), (11, 11, 0.6))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_ashlar", (sx * 4.2, 44 + sy * 4.2, 31), (1.4, 1.4, 5))
    m.box("t_ashlar", (0, 44, 33.7), (11, 11, 0.6))
    m.cyl("t_roof_slate", (0, 44, 34.0), 7.6, 9, sides=4, r1=0.1, rot=Matrix.Rotation(math.radians(45), 4, 'Z'))
    m.cyl("t_white", (0, 38.9, 24), 2.0, 0.1, sides=32, rot=RXq(90))
    for k in range(12):                                             # the clock had a blank face: hour marks and hands (B1535)
        a = math.pi * k / 6
        m.box("t_iron", (math.sin(a) * 1.7, 38.78, 24 + math.cos(a) * 1.7), (0.1, 0.04, 0.4 if k % 3 == 0 else 0.24), rot=(0, a, 0))
    for a, ln, w in ((math.radians(305), 1.0, 0.16), (math.radians(60), 1.5, 0.1)):
        m.box("t_iron", (math.sin(a) * ln / 2, 38.75, 24 + math.cos(a) * ln / 2), (w, 0.04, ln), rot=(0, a, 0))
    m.cyl("t_iron", (0, 38.8, 24), 0.14, 0.08, sides=12, rot=RXq(90))
    college_gatehouse(m, 0.0, 35.0)
    for sx in (-1, 1):                                              # the ranges join at the corners (sky showed between them)
        m.box("t_brick", (sx * 38.5, 33.5, 6.95), (3.0, 3.6, 13.9))
        m.box("t_ashlar", (sx * 38.5, 33.5, 14.1), (3.6, 3.9, 0.45))
    m.box("t_lawn", (0, -2, 0.02), (70, 72, 0.04))                  # the lawn of the quad, with cross paths
    for (cx, cy, w, d, rot) in ((0, -48, 50, 14, "x"), (-46, 0, 18, 64, "y"), (46, 0, 18, 64, "y")):
        for face, at, sg, a0, a1 in (("y", cy - d / 2, -1, cx - w / 2, cx + w / 2), ("y", cy + d / 2, 1, cx - w / 2, cx + w / 2),
                                     ("x", cx - w / 2, -1, cy - d / 2, cy + d / 2), ("x", cx + w / 2, 1, cy - d / 2, cy + d / 2)):
            college_front(m, face, at, sg, a0, a1, 14.0)
    college_front(m, "y", 35.0, -1, -38.0, 38.0, 13.6, skip=((-27.4, -24.6), (-9.0, 9.0), (24.6, 27.4)), up=((-8.6, 8.6),))
    college_front(m, "y", 53.0, 1, -38.0, 38.0, 13.6)               # B1611: the Great Hall's back and ends were blank brick
    for sx in (-1, 1):
        college_front(m, "x", sx * 38.0, sx, 35.6, 53.0, 13.6)
        tall_window(m, 'y', sx * 5.0, sx, 44.0, 22.0, 1.8, 3.6, trim="t_ashlar", hood="arch", bars=(3, 5))
        for y in (39.0, 49.0):                                      # stone corners up the bell tower
            m.box("t_ashlar", (sx * 4.9, 44.0 + (4.9 if y > 44 else -4.9), 24.2), (0.7, 0.7, 7.7))
    tall_window(m, 'x', 49.0, 1, 0.0, 22.0, 1.8, 3.6, trim="t_ashlar", hood="arch", bars=(3, 5))
    for sx in (-1, 1):                                              # benches, lamps and clipped box balls along the walks
        for y in (-26.0, -14.0, 10.0, 22.0):
            slab_bench(m, sx * 3.0, y, 0.04, 1.8, axis='y', fx=-sx, fy=0)
        for y in (-32.0, -20.0, -7.0, 4.0, 16.0, 28.0):
            college_lamp(m, sx * 2.7, y, 0.04)
        for x in (12.0, 22.0, 32.0):
            college_lamp(m, sx * x, -4.7, 0.04)
        for y, xs in ((-36.0, (3.4, 4.8)), (33.0, (9.6, 11.4))):
            for x in xs:
                m.box("t_ashlar", (sx * x, y, 0.3), (1.0, 1.0, 0.55))
                ball(m, "g_leaf", sx * x, y, 1.1, 0.62, sides=14)
    m.box("t_cobble", (0, -2, 0.05), (4, 72, 0.04))
    for t in (-1, 1):                                               # two arms: one slab flickered through the long walk
        m.box("t_cobble", (t * 18.5, -2, 0.05), (33, 4, 0.04))
    for k in range(3):                                              # three long tables with benches
        y = 41.0 + k * 3.0
        table(m, -8.0, y, 0.0, w=24.0, d=1.0, top="t_wood", legs="t_wood")
        for s in (-1, 1):
            m.box("t_wood", (-8.0, y + s * 0.8, 0.45), (24.0, 0.4, 0.08))
            seats_along(-19.8, y + s * 0.8, 3.8, y + s * 0.8, 0.49, 0, -s, d=0.4, h=0.49, back=False)   # B1491
            for q in range(9):                                      # the benches stand on legs (they floated)
                m.box("t_wood", (-19.6 + q * 2.9, y + s * 0.8, 0.205), (0.08, 0.32, 0.41))
            m.box("t_wood", (-8.0, y + s * 0.8, 0.12), (23.4, 0.05, 0.05))
        m.box("t_red", (-8.0, y, 0.757), (23.0, 0.32, 0.012))              # a college-red runner down each table
        for q in range(8):
            m.cyl("g_gold", (-19.0 + q * 3.1, y, 0.75), 0.05, 0.3, sides=6)
            m.cyl("t_white", (-19.0 + q * 3.1, y, 1.05), 0.025, 0.14, sides=6)      # the candle
            for s in (-1, 1):                                       # places laid: a plate each side
                if q < 7:
                    m.cyl("t_white", (-17.45 + q * 3.1, y + s * 0.3, 0.75), 0.13, 0.015, sides=14)
    m.box("t_wood", (14.0, y1 - 1.6, 0.25), (8.0, 2.4, 0.5))               # the dais with a lectern
    m.box("t_wood", (14.0, y1 - 1.8, 1.1), (0.8, 0.6, 1.2))
    for k in range(6):                                              # portraits of past deans
        painting(m, -26.0 + k * 8.0, y1, 4.5, 1.6, 2.2, axis='x', sgn=-1, seed=500 + k * 3)
        m.box("g_gold", (-26.0 + k * 8.0, y1 - 0.06, 3.15), (0.5, 0.02, 0.12))
    # realism pass: wood panelling, banners of the colleges, candle chandeliers, a crest, a globe, arm chairs
    for yy_, rail in ((y1 - 0.06, True), (y0 + 0.06, False)):              # B1452: broken at the doorways
        for ua, ub in spans(x0 + 0.1, x1 - 0.1, wall_doors('x', yy_)):
            if ub - ua > 1.0:                                            # B1491: raised panels (it was a plank wall)
                wainscot(m, 'x', y1 if rail else y0, ua, ub, 0.0, h=2.58, sgn=-1 if rail else 1, panel=1.25)
            if rail:
                m.box("g_gold", ((ua + ub) / 2, y1 - 0.11, 2.62), (ub - ua, 0.04, 0.06))
    # a great hall, not a wooden box: plaster above the panelling, stone flags, tall windows, hammer beams
    tile_floor(m, x0, x1, y0, y1, 0.02, step=1.2)
    for sx, xe in ((1, x0), (-1, x1)):
        wainscot(m, 'y', xe, y0 + 0.1, y1 - 0.1, 0.0, h=2.58, sgn=sx, panel=1.25)
        m.box("g_gold", (xe + sx * 0.11, 44, 2.62), (0.04, y1 - y0 - 0.2, 0.06))
        m.box("lamp_glass", (xe + sx * 0.05, 44, 8.0), (0.06, 4.0, 5.0))             # a great end window
        m.cyl("lamp_glass", (xe + sx * 0.02, 44, 10.5), 2.0, 0.06, sides=24, rot=RY(90))
        for q in (-1.0, 0.0, 1.0):
            m.box("t_plaster", (xe + sx * 0.09, 44 + q * 1.0, 8.6), (0.1, 0.12, 6.4))
        m.box("t_plaster", (xe + sx * 0.09, 44, 8.2), (0.1, 4.0, 0.12))
    for wx in (-30, -22, -14, -6, 2, 22, 30):                                   # tall windows over the portraits
        m.box("lamp_glass", (wx, y1 - 0.05, 9.0), (1.6, 0.06, 3.6))
        m.cyl("lamp_glass", (wx, y1 - 0.02, 10.8), 0.8, 0.06, sides=20, rot=RXq(90))
        m.box("t_plaster", (wx, y1 - 0.09, 9.2), (0.1, 0.1, 4.0))
        m.box("t_plaster", (wx, y1 - 0.12, 7.1), (2.0, 0.24, 0.14))
    for k in range(9):                                                         # hammer beams under the ceiling
        bx = -34.0 + k * 8.5
        m.box("t_wood_old", (bx, 44, 13.2), (0.4, y1 - y0, 0.5))
        for s in (-1, 1):
            m.beam("t_wood_old", (bx, 44 + s * (y1 - y0) / 2, 10.6), (bx, 44 + s * ((y1 - y0) / 2 - 2.6), 13.0), 0.16)
            m.box("t_wood_old", (bx, 44 + s * ((y1 - y0) / 2 - 0.2), 10.4), (0.5, 0.4, 0.3))
    for k, mt in enumerate(("t_red", "t_blue", "t_green", "g_orange", "t_red", "t_blue", "t_green", "g_orange")):
        bx = -30.0 + k * 8.6
        m.beam("t_iron", (bx - 0.6, y0 + 0.3, 11.5), (bx + 0.6, y0 + 0.3, 11.5), 0.03)
        m.box(mt, (bx, y0 + 0.3, 10.0), (1.1, 0.03, 3.0))
        m.box("g_gold", (bx, y0 + 0.33, 10.3), (0.4, 0.02, 0.5))
    for x in (-20, 0, 20):
        m.cyl("g_gold", (x, 44, 9.55), 1.5, 0.08, sides=24)
        for k in range(10):
            a = 2 * math.pi * k / 10
            m.cyl("lamp_bulb", (x + math.cos(a) * 1.45, 44 + math.sin(a) * 1.45, 9.63), 0.06, 0.2, sides=6)
    m.box("t_red", (14.0, y1 - 0.08, 7.5), (2.4, 0.05, 3.0))                  # the crest over the dais
    m.cyl("g_gold", (14.0, y1 - 0.12, 7.6), 0.8, 0.04, sides=6, rot=RXq(90))
    text(m, "SCIENTIA", 14.0, y1 - 0.13, 6.3, 0.22, "g_gold", depth=0.01)
    for s in (-1, 1):
        chair(m, 14.0 + s * 2.5, y1 - 1.4, 0.5, rot=0.0, mat="t_red")
    m.cyl("t_wood", (34.5, 46.0, 0.0), 0.3, 0.9, sides=8)                     # globe in the library
    art_globe(m, (34.5, 46.0, 1.32), 0.43)                                    # B1452: a mapped globe
    for k in range(2):
        sofa(m, 26.0, 39.5 + k * 9.0, 0.0, rot=0.0 if k == 0 else math.pi, w=1.2, mat="g_leather")
        for q in range(2):
            m.cyl("g_gold", (33.0 + (q - 0.5) * 0.8, 40.0 + k * 4.0, 0.75), 0.04, 0.35, sides=6)
            m.box("t_green", (33.0 + (q - 0.5) * 0.8, 40.0 + k * 4.0, 1.12), (0.4, 0.18, 0.1))
    for k in range(5):                                              # the college library at the east end
        shelves(m, x1 - 0.3, y0 + 1.5 + k * 3.0, 0.0, w=2.8, h=3.0, axis='y', seed=450 + k, n=6, plain=True)
        shelves(m, 30.0, y0 + 1.5 + k * 3.0, 0.0, w=2.8, h=2.2, axis='y', seed=460 + k, n=4, plain=True)
    for k in range(2):
        table(m, 33.0, 40.0 + k * 4.0, 0.0, w=1.6, d=2.4, top="t_wood")
        for s in (-1, 1):                                           # B1491: the reading tables had no chairs
            for q in (-0.55, 0.55):
                chair(m, 33.0 + s * 1.15, 40.0 + k * 4.0 + q, 0.0, rot=-s * math.pi / 2, mat="g_leather")
    for x in (-20, 0, 20):
        pendant(m, x, 44, 13.6, drop=4.0, shade="g_gold")
    return 134, 134, 43.0


def stripe_flag(m, x, y, h, colors, z=0.0, yaw=0.0, w=2.6, d=1.6):
    """A tapered flagpole with a gilt ball and a three-striped flag rippling in the breeze (B1555)."""
    m.cyl("t_stone", (x, y, z), 0.45, 0.35, sides=8)
    m.cyl("t_white", (x, y, z + 0.3), 0.085, h, sides=12, r1=0.05)
    ball(m, "g_gold", x, y, z + h + 0.4, 0.13, sides=10)
    c, s = math.cos(yaw), math.sin(yaw)
    top, n = z + h + 0.15, 12
    for b, col in enumerate(colors):
        slot = m.slot(col)
        for flip in (0.0, 0.012):
            rows = []
            for k in range(n + 1):
                t = k / n
                u, v = 0.07 + w * t, 0.16 * t * math.sin(t * 9.0)
                rows.append([m.bm.verts.new((x + u * c - (v + flip) * s, y + u * s + (v + flip) * c, top - (b + e) * d / 3 - 0.18 * t * t)) for e in (0, 1)])
            for a, q in zip(rows, rows[1:]):
                f = m.bm.faces.new((a[0], a[1], q[1], q[0]) if not flip else (a[0], q[0], q[1], a[1]))
                f.material_index = slot
                f.smooth = True
                f.normal_update()


def parterre(m, x, y, w, d, z, seed=0):
    """A formal bed: a clipped hedge round four triangles of flowers, crossed by two low hedges with a clipped ball in
    the middle (B1555)."""
    import random
    rr = random.Random(seed)
    m.box("g_soil", (x, y, z + 0.03), (w, d, 0.1))
    for s in (-1, 1):
        m.box("t_lawn", (x, y + s * d / 2, z + 0.24), (w + 0.5, 0.5, 0.52))
        m.box("t_lawn", (x + s * w / 2, y, z + 0.24), (0.5, d - 0.5, 0.52))
        L, a = math.hypot(w, d) - 1.0, math.atan2(d, w) * s
        m.box("t_lawn", (x, y, z + 0.2 + 0.004 * s), (L, 0.4, 0.44), rot=(0, 0, a))
        for t in (-1, 1):
            ball(m, "t_moss", x + s * w / 2, y + t * d / 2, z + 0.72, 0.42, sides=14)
    m.cyl("t_wood_old", (x, y, z), 0.09, 0.9, sides=8)
    ball(m, "t_moss", x, y, z + 1.15, 0.6, sides=16)
    tones = (("t_red", "g_orange"), ("t_white", "g_gold"), ("t_plaster_rose", "t_white"), ("t_blue", "t_white"))
    for t, (u, v, l) in enumerate(((w / 2, 0, d), (-w / 2, 0, d), (0, d / 2, w), (0, -d / 2, w))):     # low leaves filling each triangle
        base = [(x + u * 0.94 + (0 if u else e * l * 0.44), y + v * 0.94 + (0 if v else e * l * 0.44)) for e in (-1, 1)]
        tri = base + [(x + u * 0.12, y + v * 0.12)]
        if (tri[1][0] - tri[0][0]) * (tri[2][1] - tri[0][1]) - (tri[1][1] - tri[0][1]) * (tri[2][0] - tri[0][0]) < 0:
            tri = tri[::-1]
        f = m.bm.faces.new([m.bm.verts.new((px, py, z + 0.2)) for px, py in tri])
        f.material_index = m.slot("t_lawn")
        f.normal_update()
    nx, ny = int(w / 0.2), int(d / 0.2)
    for i in range(1, nx):
        for j in range(1, ny):
            u, v = -w / 2 + (i + rr.uniform(-0.4, 0.4)) * w / nx, -d / 2 + (j + rr.uniform(-0.4, 0.4)) * d / ny
            e = abs(u) / (w / 2) - abs(v) / (d / 2)
            if abs(e) < 0.12 or max(abs(u) / (w / 2), abs(v) / (d / 2)) > 0.93:
                continue
            q = (0 if u > 0 else 1) if e > 0 else (2 if v > 0 else 3)
            h, r, a = z + rr.uniform(0.24, 0.33), rr.uniform(0.045, 0.075), rr.uniform(0, 6.28)
            tone = m.slot("g_leaf" if rr.random() < 0.3 else tones[q][abs(e) > 0.5])
            mid = m.bm.verts.new((x + u, y + v, h - 0.03))                                  # a small open flower, seen from above
            rim = [m.bm.verts.new((x + u + r * math.cos(a + k * 1.2566), y + v + r * math.sin(a + k * 1.2566), h)) for k in range(5)]
            for k in range(5):
                f = m.bm.faces.new((mid, rim[k], rim[(k + 1) % 5]))
                f.material_index = tone
                f.normal_update()


def bloom(m, x, y, z, h, mat, turn=0.0):
    """One flower up close: a tuft of leaves, a stem and a cup of six petals round a gold eye (B1555)."""
    leaves(m, x, y, z, 0.22, ((4, 58, 1.0),), turn=turn, wide=0.17)
    m.cyl("g_leaf", (x, y, z), 0.012, h, sides=5)
    sl = m.slot(mat)
    for q in range(6):
        a = math.radians(turn + 60 * q)
        c, s = math.cos(a), math.sin(a)
        for up in (0, 1):
            p = [m.bm.verts.new((x + r * c - w * s, y + r * s + w * c, z + h + k + 0.002 * up)) for r, w, k in ((0.01, 0.0, 0.0), (0.06, -0.032, 0.03), (0.1, 0.0, 0.035), (0.06, 0.032, 0.03))]
            f = m.bm.faces.new(p if up else p[::-1])
            f.material_index = sl
            f.normal_update()
    m.cyl("g_gold" if mat != "g_gold" else "t_wood_old", (x, y, z + h), 0.022, 0.025, sides=6)


def round_bed(m, x, y, z, r, seed, palm):
    """A raised round bed in the palm house: a stone curb, one tall palm, ferns and flowers under it (B1555)."""
    import random
    rr = random.Random(seed)
    annulus(m, "t_ashlar", x, y, r - 0.22, r, z, z + 0.5, n=24)
    m.cyl("g_soil", (x, y, z), r - 0.2, 0.4, sides=24)
    palm_tree(m, x, y, z + 0.4, palm, 2.3, turn=seed * 1.3)
    for k in range(6):
        a = 2 * math.pi * k / 6 + seed
        leaves(m, x + math.cos(a) * r * 0.55, y + math.sin(a) * r * 0.55, z + 0.4, rr.uniform(0.7, 1.0), ((6, 45, 1.0), (4, 72, 0.9)), turn=k * 40.0)
    for k in range(14):
        a = 2 * math.pi * (k + 0.5) / 14
        px, py = x + math.cos(a) * r * 0.8, y + math.sin(a) * r * 0.8
        bloom(m, px, py, z + 0.4, 0.28, ("t_red", "t_white", "g_gold", "t_plaster_rose")[(k + seed) % 4], k * 50.0)


@landmark("LmConservatory", "Botanic Garden")
def lm_conservatory_in(m):
    """A Victorian glasshouse in its garden (B1555): a palm house under a white-ribbed glass dome you can walk into, a
    greenhouse wing on each side, and in front lawns, gravel walks and two flower parterres behind clipped hedges."""
    quick_mesh(m)
    import random
    rr = random.Random(1557)
    # the garden
    m.box("t_lawn", (0, 0, 0.0), (59.4, 59.4, 0.08))
    m.box("t_gravel", (0, -21.3, 0.03), (5.0, 16.6, 0.06))
    m.box("t_gravel", (0, -10.0, 0.031), (56.0, 3.4, 0.06))
    annulus(m, "t_gravel", 0, 0, 11.5, 14.9, 0.0, 0.064)
    for s in (-1, 1):
        parterre(m, s * 11.6, -20.8, 14.0, 9.6, 0.04, seed=s + 3)
        m.box("t_lawn", (s * 16.5, -28.9, 0.5), (25.8, 0.88, 1.0))                       # the hedge along the street
        m.box("t_ashlar", (s * 3.3, -28.9, 1.5), (0.9, 0.9, 3.0))
        m.box("t_trim", (s * 3.3, -28.9, 3.08), (1.2, 1.2, 0.18))
        ball(m, "t_ashlar", s * 3.3, -28.9, 3.5, 0.36, sides=16)
        m.beam("t_iron", (s * 2.9, -28.9, 3.0), (s * 1.6, -28.9, 3.75), 0.08)
        m.beam("t_iron", (s * 1.6, -28.9, 3.75), (0, -28.9, 4.0), 0.08)
        for y in (-16.6, -25.4):
            college_lamp(m, s * 3.0, y, 0.05)
        benches(m, s * 3.1, -20.9, 0.05, 1, axis='y')
        for y in (-14.4, -23.0):
            shade_tree(s * 25.4, y, "TreeA", 0.5, rr.uniform(0, 360))
        for x, y, k in ((26.0, 12.5, "TreeB"), (26.0, 24.5, "TreeA"), (17.0, 17.0, "TreeC"), (15.5, 26.0, "TreeA"), (6.5, 23.5, "TreeB")):
            shade_tree(s * x, y, k, rr.uniform(0.55, 0.72), rr.uniform(0, 360))
        for k in range(6):                                                              # shrubs along the back of the wings
            sweep(m, "t_moss", [((s * (13.5 + k * 3.0), 8.2, -0.1), 0, 0), ((s * (13.5 + k * 3.0), 8.2, 0.2), 0.75, 0.6), ((s * (13.5 + k * 3.0), 8.2, 0.8), 0.7, 0.6), ((s * (13.5 + k * 3.0), 8.2, 1.25), 0, 0)], 10)
    m.box("t_beam_dark", (0, -28.95, 3.4), (4.6, 0.1, 0.62))
    text(m, "BOTANIC GARDEN", 0, -29.01, 3.4, 0.36, "g_gold", depth=0.03)
    # the palm house: a stone drum, a white iron cage and curved glass, open at the front
    m.cyl("t_ashlar", (0, 0, 0), 12.0, 0.92, sides=48)
    m.cyl("t_trim", (0, 0, 0.92), 12.12, 0.08, sides=48)
    m.cyl("c_pave", (0, 0, 1.0), 10.9, 0.012, sides=48)
    lobby_steps(m, 0, -11.75, 4.0, 1.0, mat="t_ashlar")
    A = lambda i: -math.pi / 2 + math.radians(7.5) * i
    T = lambda j: math.radians(7.5) * j
    def on(i, j, k=1.0):
        return (11.0 * k * math.cos(T(j)) * math.cos(A(i)), 11.0 * k * math.cos(T(j)) * math.sin(A(i)), 1.0 + 13.0 * k * math.sin(T(j)))
    slot = m.slot("t_pane")
    for k in (1.0, 0.994):
        V = [[m.bm.verts.new(on(i, j, k)) for i in range(48)] for j in range(12)] + [[m.bm.verts.new((0, 0, 1.0 + 13.0 * k))]]
        for j in range(12):
            for i in range(48):
                if j < 2 and i in (47, 0):                                              # the way in
                    continue
                q = [V[j][i], V[j][(i + 1) % 48]] + ([V[12][0]] if j == 11 else [V[j + 1][(i + 1) % 48], V[j + 1][i]])
                f = m.bm.faces.new(q if k == 1.0 else q[::-1])
                f.material_index = slot
                f.smooth = True
                f.normal_update()
    for i in range(1, 48, 2):                                                           # ribs, heavier every third
        r_ = 0.17 if i % 6 == 1 else 0.09
        for j in range(12 if i % 6 == 1 else 10):
            m.beam("t_white", on(i, j), on(i, j + 1), r_)
    for j in (0, 2, 4, 6, 8, 10):
        for i in range(48):
            if j == 0 and i in (47, 0):
                continue
            m.beam("t_white", on(i, j), on(i + 1, j), 0.16 if j in (0, 10) else 0.09)
    m.cyl("t_white", (0, 0, 13.7), 1.5, 0.5, sides=16)                                 # a little lantern on the crown
    m.cyl("t_pane", (0, 0, 14.2), 1.2, 1.2, sides=16)
    for k in range(8):
        a = math.pi * k / 4
        m.box("t_white", (1.22 * math.cos(a), 1.22 * math.sin(a), 14.8), (0.1, 0.1, 1.2))
    m.cyl("t_white", (0, 0, 15.4), 1.5, 0.12, sides=16)
    m.cyl("t_roof_green", (0, 0, 15.52), 1.45, 0.9, sides=16, r1=0.1)
    ball(m, "g_gold", 0, 0, 16.6, 0.22, sides=12)
    for s in (-1, 1):                                                                   # the door's white porch
        m.box("t_white", (s * 1.62, -11.3, 2.75), (0.26, 0.9, 3.5))
        tilt = math.atan2(1.0, 2.0)
        m.box("t_white", (s * 1.0, -11.3, 4.98), (2.36, 1.1, 0.12), rot=(0, s * tilt, 0))
    m.box("t_white", (0, -11.3, 4.42), (3.5, 0.9, 0.2))
    m.prism("t_pane", [(-1.7, 4.5), (1.7, 4.5), (0, 5.35)], 'y', -11.6, -11.5)
    for k in range(6):
        a = math.pi / 3 * k
        round_bed(m, 7.5 * math.cos(a), 7.5 * math.sin(a), 1.0, 1.9, k + 1, 5.2 + 0.7 * (k % 3))
    annulus(m, "t_ashlar", 0, 0, 2.0, 2.4, 1.0, 1.55, n=36)                            # a lily pool with a stone urn
    m.cyl("t_water", (0, 0, 1.0), 2.02, 0.42, sides=36)
    smooth_lathe(m, "t_ashlar", [((0, 0, 1.0), 0.5), ((0, 0, 1.6), 0.42), ((0, 0, 1.75), 0.2), ((0, 0, 2.2), 0.16), ((0, 0, 2.4), 0.4), ((0, 0, 2.62), 0.85), ((0, 0, 2.7), 0.88), ((0, 0, 2.7), 0.76), ((0, 0, 2.55), 0.1)], sides=24)
    m.cyl("t_water", (0, 0, 2.55), 0.78, 0.09, sides=24)
    for k in range(9):
        a, q = k * 2.4, 0.9 + 0.8 * ((k * 0.37) % 1)
        m.cyl("g_leaf", (q * math.cos(a), q * math.sin(a), 1.42), 0.24, 0.015, sides=12)
        if k % 3 == 0:
            leaves(m, q * math.cos(a), q * math.sin(a), 1.43, 0.16, ((7, 50, 1.0),), wide=0.3)
            m.cyl("t_plaster_rose", (q * math.cos(a), q * math.sin(a), 1.43), 0.03, 0.12, sides=8, r1=0.1)
    benches(m, 0, 4.7, 1.012, 1)
    for s in (-1, 1):
        benches(m, s * 4.4, 0, 1.012, 1, axis='y')
    # the two glass wings are greenhouses you walk into (B760): beds of plants, a lily pond, benches, potting tables
    FL = ("t_red", "g_gold", "t_plaster_rose", "t_white", "g_orange", "t_blue")
    for sx in (-1, 1):
        x = sx * 21
        m.box("t_ashlar", (x, 0, 0.38), (18, 12, 0.76))
        lobby_steps(m, x, -6.0, 3.2, 0.8, mat="t_ashlar")                  # up to each wing's door (B1073)
        hall(m, "LmConservatory", 18, 12, 0.8, 6.0, [(0.0, 2.4, 3.0)], outer="t_pane", inner="t_pane", floor="c_pave",
             ceil=None, T=0.08, cx=x, door_frame="t_white", base="t_ashlar", lamps=[(x, 0, 4.5)])
        _P(m, "t_pane", (x, 0, 6.8), 18, 12, 3.5)
        # a stone knee wall outside the glass, and the white iron frame
        for s in (-1, 1):
            m.box("t_ashlar", (x + s * 9.1, 0, 0.7), (0.24, 12.38, 1.4))
            m.box("t_trim", (x + s * 9.1, 0, 1.44), (0.34, 12.48, 0.1))
            if s > 0:
                m.box("t_ashlar", (x, 6.1, 0.7), (18.4, 0.24, 1.4))
                m.box("t_trim", (x, 6.1, 1.44), (18.5, 0.34, 0.1))
            m.box("t_ashlar", (x + s * 5.3, -6.1, 0.7), (7.8, 0.24, 1.4))
            m.box("t_trim", (x + s * 5.3, -6.1, 1.44), (7.9, 0.34, 0.1))
            for k in range(13):                                             # glazing bars, one heavier at each bay
                u = -9 + 1.5 * k
                if s < 0 and abs(u) < 1.3:                                  # B1452: no post in the doorway
                    m.box("t_white", (x + u, s * 6.06, 5.35), (0.07, 0.1, 2.9))
                    continue
                big = 0.16 if k % 2 == 0 else 0.07
                m.box("t_white", (x + u, s * 6.06, 4.1), (big, 0.1 if k % 2 else 0.16, 5.4))
            for zz, t_ in ((3.9, 0.07), (5.4, 0.07), (6.8, 0.2)):
                m.box("t_white", (x, s * 6.06, zz), (18.2, 0.12 if t_ < 0.1 else 0.22, t_))
            for k in range(9):
                v = -6 + 1.5 * k
                m.box("t_white", (x + s * 9.06, v, 4.1), (0.1, 0.16 if k % 2 == 0 else 0.07, 5.4))
                if 0 < k < 8:
                    m.beam("t_white", (x + s * 9.04, v, 6.8), (x + s * 9.04, v, 6.8 + 3.5 * (1 - abs(v) / 6)), 0.07)
            for zz, t_ in ((3.9, 0.07), (5.4, 0.07), (6.8, 0.2)):
                m.box("t_white", (x + s * 9.06, 0, zz), (0.12, 12.2, t_))
            for k in range(13):
                m.beam("t_white", (x - 9 + 1.5 * k, s * 6.04, 6.86), (x - 9 + 1.5 * k, 0, 10.36), 0.15 if k % 2 == 0 else 0.07)
            m.beam("t_white", (x - 9, s * 3.0, 8.61), (x + 9, s * 3.0, 8.61), 0.08)
        m.box("t_white", (x, 0, 10.4), (18.3, 0.24, 0.2))
        for k in range(37):                                                 # the ridge's iron cresting
            m.cyl("t_white", (x - 9 + 0.5 * k, 0, 10.5), 0.035, 0.36 if k % 4 else 0.6, sides=5, r1=0.01)
        for k in range(3):
            bx = x - 6.0 + k * 6.0
            m.box("t_wood_old", (bx, 3.6, 1.1), (4.0, 3.0, 0.6))
            m.box("g_soil", (bx, 3.6, 1.42), (3.8, 2.8, 0.04))
            for q in range(6):
                leaves(m, bx - 1.5 + q * 0.6, 3.6 + (q % 2) * 0.8 - 0.4, 1.44, 0.75 + 0.2 * ((q + k) % 3), ((6, 42, 1.0), (5, 70, 0.95)), turn=q * 17.0)
            palm_tree(m, bx, 4.3, 1.42, 2.9, 1.7, turn=k * 1.7 + sx)        # a young palm over each bed
            for q in range(10):
                fx, fy = bx - 1.8 + q * 0.4, 2.4 + (q % 2) * 0.17
                bloom(m, fx, fy, 1.42, 0.3, FL[(q + k) % 6], q * 40.0)
            m.box("t_white", (bx, 2.05, 1.5), (0.4, 0.02, 0.18), rot=(math.radians(-30), 0, 0))
        if sx < 0:
            annulus(m, "t_ashlar", x, -2.5, 2.1, 2.45, 0.8, 1.32, n=36)
            m.cyl("t_water", (x, -2.5, 0.8), 2.12, 0.42, sides=36)
            for q in range(7):
                a, u = q * 2.4, 0.7 + 1.1 * ((q * 0.37) % 1)
                m.cyl("g_leaf", (x + u * math.cos(a), -2.5 + u * math.sin(a), 1.22), 0.27, 0.015, sides=12)
                if q % 2 == 0:
                    m.cyl("t_plaster_rose", (x + u * math.cos(a), -2.5 + u * math.sin(a), 1.235), 0.04, 0.11, sides=9, r1=0.11)
        else:
            for q in range(2):
                table(m, x - 3.0 + q * 6.0, -3.0, 0.8, w=2.4, d=0.9, top="t_wood_old", legs="t_wood_old")
                for r in range(5):
                    px = x - 3.9 + q * 6.0 + r * 0.45
                    m.cyl("g_clay", (px, -3.0, 1.55), 0.09, 0.18, sides=12, r1=0.12)
                    leaves(m, px, -3.0, 1.7, 0.24, ((6, 55, 1.0),), turn=r * 25.0)
        benches(m, x - 3.1, -4.9, 0.8, 1)
        for q in range(4):                                                  # hanging baskets
            hx = x - 6.0 + q * 4.0
            m.beam("t_iron", (hx, 0, 10.3), (hx, 0, 5.4), 0.015)
            m.cyl("t_wood_old", (hx, 0, 5.0), 0.22, 0.35, sides=14, r1=0.36)
            leaves(m, hx, 0, 5.32, 0.75, ((9, 8, 1.0), (7, 40, 0.9), (5, 70, 0.7)), turn=q * 20.0)
        for q in range(5):
            fx = x - 8.0 + q * 4.0
            if abs(fx - x) < 1.6:
                continue
            m.cyl("g_clay", (fx, -5.45, 0.8), 0.27, 0.5, sides=14, r1=0.36)
            leaves(m, fx, -5.45, 1.28, 0.7, ((7, 45, 1.0), (5, 72, 1.0)), turn=q * 31.0)
        m.cyl("t_green", (x + 7.5, -1.0, 0.8), 0.18, 0.3, sides=12)         # a watering can
        m.beam("t_green", (x + 7.5, -1.0, 1.0), (x + 7.9, -1.0, 1.15), 0.03)
    CLEAR["LmConservatory"] = (30.0, 30.0)                                  # the park's own trees grew through the glass
    return 60, 24, 16.8


@landmark("LmMonument", "Liberty Monument")
def lm_monument_in(m):
    """A sandstone obelisk with a gilded tip on a panelled base (B1555), in a square of lawns, trees, flags and flowers;
    a memorial room inside the base (B760)."""
    quick_mesh(m)
    m.box("t_cobble", (0, 0, 0.05), (44, 44, 0.1))
    for s in (-1, 1):
        m.box("c_pave", (s * 15.3, 0, 0.055), (13.2, 5.0, 0.11))            # smooth walks up to the steps
        m.box("c_pave", (0, s * 15.3, 0.055), (5.0, 13.2, 0.11))
        for t in (-1, 1):
            x, y = s * 14.4, t * 14.4
            m.box("t_ashlar", (x, y, 0.14), (12.4, 12.4, 0.28))
            m.box("t_lawn", (x, y, 0.16), (11.8, 11.8, 0.28))
            shade_tree(x + s * 2.6, y + t * 2.6, ("TreeA", "TreeC")[s * t > 0], 0.62, 40.0 * s + 77.0 * t)
            annulus(m, "t_ashlar", x - s * 2.9, y - t * 2.9, 1.65, 1.95, 0.28, 0.56, n=28)
            m.cyl("g_soil", (x - s * 2.9, y - t * 2.9, 0.28), 1.67, 0.2, sides=28)
            flower_bed(m, x - s * 2.9, y - t * 2.9, 0.5, 1.6, seed=5 + s + 2 * t)
            stripe_flag(m, s * 4.2, t * 11.6, 9.0, (("t_blue", "t_white", "t_plaster_ochre"), ("t_green", "t_white", "t_plaster_ochre"))[s * t > 0], z=0.1, yaw=0.35)
            # a stone pedestal at each corner of the steps with a bronze bowl of light
            px, py = s * 6.6, t * 6.6
            m.box("t_ashlar", (px, py, 0.95), (1.1, 1.1, 1.9))
            m.box("t_trim", (px, py, 1.95), (1.35, 1.35, 0.14))
            smooth_lathe(m, "g_gold", [((px, py, 2.02), 0.3), ((px, py, 2.12), 0.12), ((px, py, 2.3), 0.16), ((px, py, 2.55), 0.5), ((px, py, 2.62), 0.55), ((px, py, 2.62), 0.46), ((px, py, 2.5), 0.02)], sides=20)
            ball(m, "lamp_bulb", px, py, 2.72, 0.34, sides=16)
            night_lamp(px + s * 0.6, py + t * 0.6, 0.1, 2.9)
        benches(m, s * 11.0, -3.1, 0.11, 2, gap=2.6 * s)
        benches(m, s * 11.0, 3.1, 0.11, 2, gap=2.6 * s)
    for k in range(3):
        m.box("t_ashlar", (0, 0, 0.4 * k + 0.2), (16 - 3 * k, 16 - 3 * k, 0.4))
        m.box("t_trim", (0, 0, 0.4 * k + 0.37), (16.12 - 3 * k, 16.12 - 3 * k, 0.05))
    lobby_steps(m, 0, -5.0, 3.0, 1.2, mat="t_ashlar")                     # the tiers are 0.4 m: steps up to the door
    x0, x1, y0, y1 = hall(m, "LmMonument", 8.0, 8.0, 1.2, 4.0, [(0.0, 1.8, 2.6)], outer="t_ashlar", inner="t_plaster",
                          floor="t_stone", ceil="t_ceiling", T=0.5, top=0.6, door_frame="g_gold",
                          lamps=[(0, 0, 3.6)])
    # the base outside: plinth, corner piers, a frieze and a stepped cornice
    for s in (-1, 1):
        for t in (-1, 1):
            m.box("t_ashlar", (s * 3.65, t * 3.65, 3.2), (1.0, 1.0, 4.0))
        m.box("t_ashlar", (s * 4.12, 0, 1.45), (0.27, 8.3, 0.5))
        m.box("t_ashlar", (s * 2.6, -4.12, 1.45), (3.1, 0.28, 0.5))
        m.box("t_trim", (s * 1.12, -4.1, 2.55), (0.24, 0.24, 2.7))
        m.box("t_trim", (s * 1.12, -4.12, 1.35), (0.34, 0.3, 0.3))
    m.box("t_ashlar", (0, 4.12, 1.45), (8.35, 0.28, 0.5))
    m.box("t_trim", (0, -4.12, 4.0), (2.8, 0.3, 0.24))
    m.box("t_trim", (0, 0, 5.3), (8.5, 8.5, 0.2))
    m.box("t_ashlar", (0, 0, 5.6), (8.9, 8.9, 0.45))
    m.box("t_trim", (0, 0, 5.9), (9.2, 9.2, 0.18))
    m.box("t_beam_dark", (0, -4.2, 4.68), (6.6, 0.12, 0.7))
    text(m, "LIBERTY MONUMENT", 0, -4.27, 4.68, 0.42, "g_gold", depth=0.03)
    def star(cx, cy, cz, r, axis, sg, d=0.08):
        pts = [((r if q % 2 == 0 else r * 0.4) * math.sin(math.pi * q / 5), (r if q % 2 == 0 else r * 0.4) * math.cos(math.pi * q / 5)) for q in range(10)]
        at = cx if axis == 'x' else cy
        o = cy if axis == 'x' else cx
        a, b = sorted((at, at + sg * d))
        for q in range(5):                                                # five points round a middle, each part convex
            p = [pts[(2 * q - 1) % 10], pts[2 * q], pts[(2 * q + 1) % 10], (0, 0)]
            m.prism("g_gold", [(o + u, cz + v) for u, v in p], axis, a, b)
    for ax, sg in (('x', 1), ('x', -1), ('y', 1)):                        # a bronze star in a laurel wreath on the other three sides
        at = (lambda u, z, o: (sg * (4.02 + o), u, z)) if ax == 'x' else (lambda u, z, o: (u, sg * (4.02 + o), z))
        size = (lambda w, h, d: (d, w, h)) if ax == 'x' else (lambda w, h, d: (w, d, h))
        m.box("t_trim", at(0, 3.3, 0.02), size(4.6, 3.0, 0.1))
        m.box("t_beam_dark", at(0, 3.3, 0.06), size(4.2, 2.6, 0.08))
        cx, cy, cz = at(0, 3.3, 0.1)
        star(cx, cy, cz, 0.62, ax, sg)
        for q in range(26):
            a = math.pi * 2 * (q + 0.5) / 26
            u, v, out = math.sin(a), math.cos(a), 0.95 + 0.09 * (q % 2)
            p0, p1 = at(u * out, 3.3 + v * out, 0.13), at(u * out + (0.24 * v if u > 0 else -0.24 * v) * -1, 3.3 + v * out + 0.24 * abs(u), 0.16)
            m.beam("g_gold", p0, p1, 0.1, 0.05)
    # the obelisk: two setbacks, a tapering shaft and a gilded tip
    m.box("t_ashlar", (0, 0, 6.5), (6.4, 6.4, 1.1))
    m.box("t_trim", (0, 0, 7.1), (6.7, 6.7, 0.14))
    m.box("t_ashlar", (0, 0, 7.6), (5.0, 5.0, 0.95))
    m.box("t_trim", (0, 0, 8.13), (5.25, 5.25, 0.14))
    turn = Matrix.Rotation(math.radians(45), 4, 'Z')
    m.cyl("t_ashlar", (0, 0, 8.2), 2.75, 33.6, sides=4, r1=1.5, rot=turn)
    m.cyl("t_trim", (0, 0, 41.8), 1.68, 0.22, sides=4, rot=turn)
    m.cyl("g_gold", (0, 0, 42.02), 1.52, 2.6, sides=4, r1=0.02, rot=turn)
    # the memorial room: plaques, a flame, a book of names, wreaths, flags and stone benches
    for sx in (-1, 1):
        m.box("g_gold", (sx * x1, 0.0, 2.8), (0.04, 4.6, 1.8))
        for r in range(6):
            m.box("g_black", (sx * (x1 - 0.03), 0.0, 2.2 + r * 0.22), (0.02, 3.8, 0.06))
    m.box("t_ashlar", (0, y1 - 0.6, 1.7), (1.4, 0.8, 1.0))                # the eternal flame
    m.box("t_trim", (0, y1 - 0.6, 2.22), (1.5, 0.9, 0.06))
    m.cyl("g_gold", (0, y1 - 0.6, 2.25), 0.14, 0.14, sides=16, r1=0.32)
    for q, (dx, h, r) in enumerate(((0.0, 0.5, 0.13), (-0.12, 0.34, 0.09), (0.12, 0.38, 0.1))):
        sweep(m, "lamp_bulb" if q == 0 else "g_orange", [((dx, y1 - 0.6, 2.34), 0, 0), ((dx, y1 - 0.6, 2.42), r, r), ((dx * 1.2, y1 - 0.6, 2.42 + h * 0.45), r * 0.7, r * 0.7), ((dx * 1.3, y1 - 0.6, 2.4 + h), 0, 0)], 10)
    m.box("t_wood", (2.2, y1 - 0.8, 2.1), (0.9, 0.6, 0.06))               # a book of names on a stand
    m.box("t_white", (2.2, y1 - 0.8, 2.15), (0.8, 0.5, 0.04))
    m.cyl("t_wood", (2.2, y1 - 0.8, 1.2), 0.08, 0.9, sides=10)
    m.cyl("t_wood", (2.2, y1 - 0.8, 1.2), 0.28, 0.05, sides=16)
    rug(m, 0, -0.5, 1.2, 1.4, 5.0, "t_red", "g_gold")
    text(m, "IN MEMORY", 0, y1 - 0.05, 4.2, 0.32, "t_beam_dark", depth=0.02)
    for sx in (-1, 1):
        for q in range(16):                                               # a laurel wreath
            a = 2 * math.pi * q / 16
            m.beam(("g_leaf", "t_moss")[q % 2], (sx * 1.45 + 0.3 * math.cos(a), y1 - 0.1, 2.9 + 0.3 * math.sin(a)), (sx * 1.45 + 0.4 * math.cos(a + 0.5), y1 - 0.14, 2.9 + 0.4 * math.sin(a + 0.5)), 0.12, 0.05)
        m.box("t_red", (sx * 1.45, y1 - 0.12, 2.52), (0.2, 0.06, 0.16))
        m.cyl("t_iron", (sx * (x1 - 0.5), y1 - 0.5, 1.2), 0.2, 0.05, sides=16)
        m.cyl("g_gold", (sx * (x1 - 0.5), y1 - 0.5, 1.2), 0.03, 2.7, sides=8)
        for q, col in enumerate(("t_blue", "t_white", "t_red")):          # a furled flag
            m.cyl(col, (sx * (x1 - 0.5) + 0.05 * (q - 1), y1 - 0.56, 2.0), 0.13 - 0.02 * q, 1.75, sides=8, r1=0.04)
        m.box("t_ashlar", (sx * (x1 - 0.6), -2.0, 1.45), (0.7, 2.2, 0.5))
        seats_along(sx * (x1 - 0.6), -2.8, sx * (x1 - 0.6), -1.2, 1.7, -sx, 0.0, 0.6, 0.5, back=False)
    for k in range(4):                                                    # a coffered, lit ceiling
        for q in range(4):
            m.box("t_trim", (-2.4 + k * 1.6, -2.4 + q * 1.6, 1.2 + 4.0 - 0.06), (1.2, 1.2, 0.04))
    m.cyl("lamp_bulb", (0, 0, 1.2 + 3.9), 0.35, 0.06, sides=16)
    return 44, 44, 44.7


@landmark("LmWaterTower", "Old Water Tower")
def lm_watertower_in(m):
    m.box("t_cobble", (0, 0, 0.05), (30, 30, 0.1))
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.beam("t_iron", (sx * 5, sy * 5, 0), (sx * 3.4, sy * 3.4, 22), 0.45)
    for z in (6, 12, 18):
        for (a, b) in (((-1, -1), (1, -1)), ((1, -1), (1, 1)), ((1, 1), (-1, 1)), ((-1, 1), (-1, -1))):
            k = 5 - 1.6 * z / 22
            m.beam("t_iron", (a[0] * k, a[1] * k, z), (b[0] * k, b[1] * k, z), 0.2)
    m.cyl("t_wood_old", (0, 0, 22.05), 5.93, 7.4, sides=24)
    m.cyl("t_roof_slate", (0, 0, 29.5), 6.4, 3.2, sides=24, r1=0.2)
    # the old pump house between the legs (B760): pumps, gauges, a workbench; a caged ladder up to a catwalk
    x0, x1, y0, y1 = hall(m, "LmWaterTower", 7.0, 6.0, 0.1, 3.6, [(0.0, 1.6, 2.4)], outer="t_brick", inner="t_wall_gray",
                          floor="c_concrete", ceil="t_ceiling", T=0.3, top=0.3, door_frame="t_iron",
                          lamps=[(0, 0, 3.0)])
    _P(m, "t_roof_slate", (0, 0, 4.0), 7.4, 6.4, 1.4)
    for k in range(2):
        px = -1.8 + k * 3.6
        m.cyl("t_green", (px, 1.4, 0.1), 0.5, 1.2, sides=12)
        m.cyl("t_iron", (px, 1.4, 1.3), 0.12, 2.3, sides=8)
        m.cyl("g_gold", (px + 0.5, 1.0, 1.0), 0.15, 0.04, sides=12, rot=RXq(90))
        m.cyl("t_iron", (px - 0.55, 1.4, 0.8), 0.3, 0.05, sides=12, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    m.box("t_wood", (0, y1 - 0.4, 0.9), (2.4, 0.6, 0.05))
    m.box("t_wood", (0, y1 - 0.4, 0.45), (2.4, 0.5, 0.9))
    picture(m, x0, -0.5, 1.8, 1.2, 0.8, axis='y', mat="t_sign", sgn=1)
    m.beam("t_iron", (-1.8, 1.4, 3.4), (1.8, 1.4, 3.4), 0.12)            # pipes up into the tank
    for px in (-1.8, 1.8):
        m.beam("t_iron", (px, 1.4, 2.4), (px, 1.4, 3.4), 0.12)
    m.beam("t_iron", (0, 1.4, 3.4), (0, 1.4, 3.95), 0.16)
    for k in range(4):                                                    # tools on a rack by the door
        m.box("t_wood", (x1 - 0.1, -1.6 + k * 0.4, 1.4), (0.04, 0.06, 1.0))
        m.box("t_iron", (x1 - 0.1, -1.6 + k * 0.4, 0.85), (0.05, 0.18, 0.12))
    m.box("t_wood", (x1 - 0.06, -1.0, 1.95), (0.04, 2.0, 0.1))
    pendant(m, 0, -0.5, 3.7, drop=0.7, shade="t_green")
    # second pass: pressure gauges and red valve wheels on the pump pipes, a wall control panel with dials and a
    # log book on the bench, a fire bucket and a caged lamp over the door
    for px in (-1.8, 1.8):
        m.cyl("t_white", (px, 1.4 - 0.13, 2.7), 0.1, 0.03, sides=12, rot=RXq(90))
        m.cyl("g_gold", (px, 1.4 - 0.12, 2.7), 0.115, 0.01, sides=12, rot=RXq(90))
        m.box("g_black", (px + 0.02, 1.4 - 0.165, 2.72), (0.06, 0.005, 0.01))
        for q in range(10):                                               # a valve wheel: a rim of short spokes
            a0, a1 = 2 * math.pi * q / 10, 2 * math.pi * (q + 1) / 10
            m.beam("t_red", (px + 0.17 * math.cos(a0), 1.4 - 0.26, 2.0 + 0.17 * math.sin(a0)),
                   (px + 0.17 * math.cos(a1), 1.4 - 0.26, 2.0 + 0.17 * math.sin(a1)), 0.025)
        m.box("t_red", (px, 1.4 - 0.26, 2.0), (0.34, 0.02, 0.03))
        m.box("t_red", (px, 1.4 - 0.26, 2.0), (0.03, 0.02, 0.34))
    m.box("t_iron", (x0 + 0.06, 1.4, 1.6), (0.08, 1.2, 0.9))
    for q in range(3):
        m.cyl("t_white", (x0 + 0.11, 1.0 + q * 0.4, 1.75), 0.1, 0.01, sides=12, rot=RY(90))
        m.cyl(("t_green", "t_red", "g_gold")[q], (x0 + 0.11, 1.0 + q * 0.4, 1.35), 0.04, 0.02, sides=8, rot=RY(90))
    m.box("t_green", (0.4, y1 - 0.45, 0.94), (0.4, 0.3, 0.04))
    m.box("t_white", (0.4, y1 - 0.45, 0.965), (0.36, 0.27, 0.01))
    m.cyl("t_red", (x1 - 0.4, 1.8, 0.1), 0.15, 0.3, sides=10, r1=0.18)
    m.box("t_iron", (0, y0 + 0.12, 2.9), (0.2, 0.15, 0.15))
    m.cyl("lamp_bulb", (0, y0 + 0.25, 2.78), 0.08, 0.16, sides=8)
    watertower_outside(m)                                                  # B1615
    lx, ly = 5.5, -0.0                                                   # the ladder on a leg, a catwalk round the tank
    for s in (-0.25, 0.25):
        m.box("t_iron", (lx, ly + s, 11.0), (0.06, 0.06, 22.0))
    for z in range(1, 22):
        m.box("t_iron", (lx, ly, z * 1.0), (0.05, 0.5, 0.04))
    for k in range(20):
        a = 2 * math.pi * k / 20
        m.box("t_wood", (math.cos(a) * 6.8, math.sin(a) * 6.8, 22.0 + 0.012 * (k % 2)), (1.3, 2.3, 0.08), rot=(0, 0, a))
        m.box("t_iron", (math.cos(a) * 7.4, math.sin(a) * 7.4, 22.55), (0.04, 2.3, 0.04), rot=(0, 0, a))
        m.box("t_iron", (math.cos(a) * 7.4, math.sin(a) * 7.4, 23.0), (0.05, 2.3, 0.05), rot=(0, 0, a))
        m.cyl("t_iron", (math.cos(a) * 7.4, math.sin(a) * 7.4, 22.0), 0.03, 1.0, sides=4)
    return 30, 30, 32.7


def narrowboat(m, x, y, z, body, roof, name, L=11.0):
    """A canal narrowboat afloat on z, bow toward -x: a tapered black hull, a painted cabin with panels, brass portholes,
    a chimney, pots of flowers, a tiller, and its name on the side (B1559)."""
    B = 1.05
    plan = [(-L / 2, 0.0), (-L / 2 + 0.5, 0.55), (-L / 2 + 1.7, 1.0), (L / 2 - 0.7, 1.0), (L / 2 - 0.1, 0.7), (L / 2, 0.0)]
    plan = plan + [(a, -b) for a, b in plan[-2:0:-1]]
    lo = [(x + a * 0.97, y + b * B * 0.9, z - 0.35) for a, b in plan]
    hi = [(x + a, y + b * B, z + (0.62 if a < -L / 2 + 1.0 else 0.5)) for a, b in plan]
    for k in range(len(plan)):
        q = (k + 1) % len(plan)
        m.poly("t_iron", [lo[k], lo[q], hi[q], hi[k]])
        m.beam("t_wood_old", hi[k], hi[q], 0.09)
    m.poly("t_wood", [(p[0], p[1], z + 0.3) for p in hi])                                # the deck inside
    cx, cl = x + 0.35, L - 4.2
    m.box(body, (cx, y, z + 0.85), (cl, 1.62, 1.1))
    m.box(roof, (cx, y, z + 1.43), (cl + 0.2, 1.8, 0.08))
    m.box("t_white", (cx, y, z + 1.385), (cl + 0.1, 1.72, 0.05))
    for sy in (-1, 1):
        yy = y + sy * 0.815
        for u in (-cl / 2 + 0.75, cl / 2 - 0.75):
            m.box(roof, (cx + u, yy, z + 0.85), (1.2, 0.02, 0.78))
            m.box(body, (cx + u, yy + sy * 0.012, z + 0.85), (1.06, 0.02, 0.64))
            m.cyl("g_gold", (cx + u, yy + sy * 0.045, z + 0.88), 0.2, 0.05, sides=20, rot=RXq(90 * sy))
            m.cyl("lamp_glass", (cx + u, yy + sy * 0.052, z + 0.88), 0.15, 0.05, sides=20, rot=RXq(90 * sy))
        m.box(roof, (cx, yy, z + 0.85), (cl - 3.4, 0.03, 0.74))
        m.box("g_gold", (cx, yy + sy * 0.008, z + 1.18), (cl - 3.6, 0.03, 0.02))
        m.box("g_gold", (cx, yy + sy * 0.008, z + 0.52), (cl - 3.6, 0.03, 0.02))
    text(m, name, cx, y - 0.84, z + 0.85, 0.34, "g_cream", depth=0.012)
    m.cyl("t_iron", (cx - cl / 2 + 0.9, y + 0.35, z + 1.46), 0.09, 0.62, sides=14)
    m.cyl("g_gold", (cx - cl / 2 + 0.9, y + 0.35, z + 1.9), 0.1, 0.05, sides=14)
    m.box("t_wood", (cx + 0.6, y - 0.45, z + 1.5), (3.4, 0.06, 0.06))                     # pole on the roof
    for k in range(4):
        px = cx - 0.6 + k * 0.62
        m.cyl("g_clay", (px, y + 0.3, z + 1.465), 0.1, 0.2, sides=12, r1=0.14)
        ball(m, "t_green", px, y + 0.3, z + 1.76, 0.16, sides=10)
        for e in range(4):
            ball(m, ("t_red", "g_gold", "t_white")[(k + e) % 3], px + 0.12 * math.cos(1.57 * e), y + 0.3 + 0.12 * math.sin(1.57 * e), z + 1.84, 0.045, sides=6)
    rod(m, "t_iron", (x + L / 2 - 0.15, y, z + 0.4), (x + L / 2 - 0.15, y, z + 1.15), 0.03, 0.03, sides=8)
    rod(m, "t_iron", (x + L / 2 - 0.15, y, z + 1.15), (x + L / 2 - 1.1, y, z + 1.3), 0.025, 0.025, sides=8)


@landmark("LmCanal", "Canal Bridge")
def lm_canal_in(m):
    """An old arched stone bridge over the canal (B1559: iron railings used to run across both its ends, its ramps
    were too steep, and the banks were rough rock)."""
    GX0, GX1, BR = 16.4, 19.6, 4.35                                 # the gap for the steps down to the towpath (B760), the bridge
    def xbox(mat, y, z, d, h, bridge=False):                        # a 60 m run with the steps' gap cut out (and the bridge's)
        for a, b in (((-30.0, -BR), (BR, GX0), (GX1, 30.0)) if bridge else ((-30.0, GX0), (GX1, 30.0))):
            m.box(mat, ((a + b) / 2, y, z), (b - a, d, h))
    for sy in (-1, 1):
        m.box("c_pave", (0, sy * 22.2, -0.1), (60, 15.6, 0.2))
        xbox("c_pave", sy * 13.8, -0.1, 1.2, 0.2)
        xbox("t_ashlar", sy * 12.6, -1.6, 1.2, 3.2)                  # canal walls
        xbox("t_trim", sy * 12.45, 0.09, 1.5, 0.2, bridge=True)      # and their coping
        for x in range(-30, 31):                                     # an iron railing, open at the bridge and the steps
            if GX0 - 0.3 < x < GX1 + 0.3 or abs(x) < BR:
                continue
            if x % 3 == 0:
                m.box("t_iron", (x if abs(x) < 30 else x * 0.997, sy * 12.0, 0.74), (0.08, 0.08, 1.12))
                ball(m, "t_iron", x if abs(x) < 30 else x * 0.997, sy * 12.0, 1.36, 0.07, sides=8)
        for a, b in ((-29.9, -BR), (BR, GX0), (GX1, 29.9)):
            for z in (0.36, 1.2):
                m.box("t_iron", ((a + b) / 2, sy * 12.0, z), (b - a, 0.05, 0.05))
            n = int((b - a) / 0.3)
            for k in range(n + 1):
                m.box("t_iron", (a + (b - a) * k / n, sy * 12.0, 0.78), (0.022, 0.022, 0.84))
            for x in (a, b):
                if abs(x) < 29:
                    m.box("t_iron", (x, sy * 12.0, 0.74), (0.08, 0.08, 1.12))
                    ball(m, "t_iron", x, sy * 12.0, 1.36, 0.07, sides=8)
        m.box("t_trim", ((GX0 + GX1) / 2, sy * 14.32, -1.23), (GX1 - GX0, 0.18, 2.46))
        for q in range(8):                                          # the steps, side walls and the towpath
            top = -0.28 * (q + 1)
            m.box("t_ashlar", ((GX0 + GX1) / 2, sy * (14.25 - 0.15 - q * 0.3), (top - 2.45) / 2), (GX1 - GX0, 0.3, top + 2.45))
        for x in (GX0 - 0.15, GX1 + 0.15):
            m.box("t_ashlar", (x, sy * 13.05, -1.2), (0.3, 2.6, 2.6))
            m.beam("t_iron", (x, sy * 14.2, 1.0), (x, sy * 11.95, 1.0), 0.05)                # a handrail either side
            for y in (14.2, 13.1, 11.95):
                m.box("t_iron", (x, sy * y, 0.55), (0.05, 0.05, 0.95))
        m.box("t_cobble", (0, sy * 10.8, -2.45), (60, 2.4, 0.3))
        m.box("t_trim", (0, sy * 9.7, -2.43), (60, 0.36, 0.34))
        # the banks: lawns, trees, benches and lamps
        for sx in (-1, 1):
            lawn(m, sx * 18.0, sy * 23.2, 20.0, 8.6, trees=((-5.5, 0.5, "TreeA", 0.75), (6.0, -0.6, "TreeA", 0.7)))
            flower_round(m, sx * 18.2, sy * 23.0, 0.14, 1.7, seed=5 + sx + 3 * sy)
            benches(m, sx * 10.4, sy * 17.0, 0.0, 2, gap=3.0)
            for x in (6.4, 24.0):
                college_lamp(m, sx * x, sy * 15.4, 0.0)
                night_lamp(sx * x, sy * 15.4, 0.0, 2.9)
    m.box("t_stone", (0, 0, -3.2), (60, 24, 0.3))
    m.box("t_water", (0, 0, -2.6), (60, 19.2, 0.05))
    # the bridge: a stone arch under a gently humped deck, dressed stones round the arch, and parapets
    N = 28
    top = lambda y: 2.5 * (1 - (y / 14.0) ** 2)
    und = lambda y: -1.0 + 2.55 * math.sqrt(max(0.0, 1 - (y / 11.9) ** 2))
    Y = [-14.0 + 28.0 * k / N for k in range(N + 1)]
    for a, b in zip(Y, Y[1:]):
        m.prism("t_ashlar", [(a, und(a)), (b, und(b)), (b, top(b) - 0.02), (a, top(a) - 0.02)], 'x', -4.0, 4.0)
        m.prism("t_cobble", [(a, top(a) - 0.03), (b, top(b) - 0.03), (b, top(b) + 0.03), (a, top(a) + 0.03)], 'x', -3.4, 3.4)
        for sx in (-1, 1):
            u, v = sorted((sx * 3.42, sx * 3.98))
            m.prism("t_ashlar", [(a, top(a) - 0.05), (b, top(b) - 0.05), (b, top(b) + 0.92), (a, top(a) + 0.92)], 'x', u + 0.06, v - 0.03)
            m.prism("t_trim", [(a, top(a) + 0.92), (b, top(b) + 0.92), (b, top(b) + 1.06), (a, top(a) + 1.06)], 'x', u, v + 0.03)
            m.prism("t_trim", [(a, top(a) - 0.12), (b, top(b) - 0.12), (b, top(b) + 0.02), (a, top(a) + 0.02)], 'x', *sorted((sx * 3.97, sx * 4.1)))
    n = 21
    pt = lambda t, d: ((11.9 + d) * math.cos(t), -1.0 + (2.55 + d) * math.sin(t))
    for k in range(n):                                              # the arch's stones, with a keystone
        a, b = math.pi * (k + 0.03) / n, math.pi * (k + 0.97) / n
        d = 0.78 if k == n // 2 else 0.55
        for sx in (-1, 1):
            m.prism("t_trim" if k % 2 or k == n // 2 else "t_ashlar", [pt(a, 0.0), pt(a, d), pt(b, d), pt(b, 0.0)], 'x',
                    *sorted((sx * 3.96, sx * (4.16 if k == n // 2 else 4.08 if k % 2 else 4.1))))
    for sy in (-1, 1):                                              # piers with globe lamps at the four corners
        for sx in (-1, 1):
            x, y = sx * 3.75, sy * 14.2
            m.box("t_ashlar", (x, y, 0.8), (0.8, 0.8, 1.6))
            m.box("t_trim", (x, y, 1.66), (0.96, 0.96, 0.14))
            m.cyl("t_iron", (x, y, 1.73), 0.09, 0.4, sides=12, r1=0.05)
            ball(m, "lamp_bulb", x, y, 2.34, 0.25, sides=16)
        night_lamp(sy * 3.75, sy * 14.2, 0.0, 2.34)
    narrowboat(m, -14.5, 8.3, -2.575, "t_green", "t_red", "ROSE")
    narrowboat(m, 13.0, -8.3, -2.575, "t_blue", "t_wood_old", "WILLOW", L=12.0)
    narrowboat(m, -18.0, -8.3, -2.575, "t_red", "t_green", "HERON", L=10.0)
    for x, y in ((-19.0, 1), (-10.5, 1), (18.2, -1), (8.0, -1), (-22.4, -1), (-13.6, -1)):    # mooring posts
        m.cyl("t_iron", (x, y * 10.0, -2.3), 0.1, 0.42, sides=12, r1=0.07)
        m.cyl("t_iron", (x, y * 10.0, -1.9), 0.12, 0.07, sides=12)
        m.beam("g_tan", (x, y * 10.0, -2.02), (x + 0.7, y * 9.3, -2.06), 0.03)
    return 60, 60, 4.0


def half_ring(m, mat, zc, r0, r1, y0, y1, n=40):
    """Half a round arch, open below: a face between radii r0 and r1 at y0 when y0 == y1 (looking toward -y, or +y if
    r1 < r0), or a curved band from y0 to y1 at one radius (its smooth side in when y1 > y0, out when y1 < y0) (B1555)."""
    slot = m.slot(mat)
    rows = [[m.bm.verts.new((r * math.cos(math.pi * k / n), y, zc + r * math.sin(math.pi * k / n))) for r, y in ((r0, y0), (r1, y1))] for k in range(n + 1)]
    for a, b in zip(rows, rows[1:]):
        f = m.bm.faces.new((a[0], a[1], b[1], b[0]))
        f.material_index = slot
        f.smooth = y0 != y1
        f.normal_update()


@landmark("LmBandshell", "Bandshell")
def lm_bandshell_in(m):
    """An Art Deco bandshell (B1555): five arches stepping back like a telescope with a glowing strip behind each, a
    sandstone front arch between two stepped pylons, an orchestra's chairs on the stage and rows of benches on the lawn."""
    quick_mesh(m)
    F = 1.2
    m.cyl("t_ashlar", (0, 0, 0), 9.0, F - 0.1, sides=48)
    m.cyl("t_trim", (0, 0, F - 0.1), 9.12, 0.1, sides=48)
    m.cyl("t_wood", (0, 0, F), 8.6, 0.05, sides=48)
    m.box("t_ashlar", (0, 3.4, F / 2 - 0.05), (22.4, 11.6, F - 0.1))
    m.box("t_trim", (0, 3.4, F - 0.055), (22.6, 11.8, 0.09))
    m.box("t_wood", (0, 3.2, F + 0.02), (19.0, 10.4, 0.05))
    lobby_steps(m, 0, -8.7, 5.0, F - 0.012, mat="t_ashlar")
    # the arches
    R, Y = [9.6 - 0.85 * k for k in range(5)], [-2.0 + 2.0 * k for k in range(6)]
    for k in range(5):
        r, ya, yb = R[k], Y[k], Y[k + 1]
        out = r + (1.3 if k == 0 else 1.0)
        half_ring(m, "t_ashlar" if k == 0 else "t_plaster", F, r, out, ya, ya)
        half_ring(m, "t_plaster_ochre" if k % 2 else "t_plaster", F, r, r, ya, yb)
        half_ring(m, "t_trim", F, out, out, yb, ya)
        half_ring(m, "t_trim", F, out, r - 0.85 + 0.99 if k < 4 else 0.01, yb, yb)          # its back, down to the next arch
        half_ring(m, "lamp_panel", F, r - 0.02, r - 0.02, ya + 0.3, ya + 0.46)               # the glowing strip
        half_ring(m, "g_gold", F, r - 0.01, r + 0.13, ya - 0.012, ya - 0.012)
    half_ring(m, "t_plaster_ochre", F, 0.01, R[4], Y[5] - 0.02, Y[5] - 0.02)
    for k in range(13):                                                                     # sunbeams on the back wall
        a0, a1 = math.pi * (k + 0.22) / 13, math.pi * (k + 0.78) / 13
        p = [(q * math.cos(a), F + 0.0 + q * math.sin(a)) for q, a in ((1.7, a0), (5.9, a0), (5.9, a1), (1.7, a1))]
        m.prism("t_trim", p, 'y', Y[5] - 0.07, Y[5] - 0.03)
    half_ring(m, "g_gold", F, 0.01, 1.35, Y[5] - 0.08, Y[5] - 0.08)
    for k in range(17):                                                                     # joints of the stone arch, and a keystone
        a = math.pi * (k + 0.5) / 17
        if k != 8:
            m.beam("t_trim", (9.75 * math.cos(a), -2.02, F + 9.75 * math.sin(a)), (10.85 * math.cos(a), -2.02, F + 10.85 * math.sin(a)), 0.05, 0.05)
    m.prism("t_ashlar", [(-0.55, F + 9.5), (0.55, F + 9.5), (0.8, F + 11.2), (-0.8, F + 11.2)], 'y', -2.25, -1.7)
    m.box("t_beam_dark", (0, -2.3, F + 10.35), (6.4, 0.12, 0.8))
    text(m, "BANDSHELL", 0, -2.37, F + 10.35, 0.5, "g_gold", depth=0.03)
    for s in (-1, 1):                                                                       # stepped pylons with lamps
        for w, z1 in ((2.46, 1.6), (2.0, 6.4), (1.5, 7.4), (1.0, 8.2)):
            m.box("t_ashlar", (s * 11.5, -1.3, z1 / 2), (w, w, z1))
        m.box("t_trim", (s * 11.5, -1.3, 6.45), (2.15, 2.15, 0.12))
        m.box("t_trim", (s * 11.5, -1.3, 7.45), (1.65, 1.65, 0.12))
        ball(m, "lamp_bulb", s * 11.5, -1.3, 8.55, 0.4, sides=16)
        for q in (-0.5, 0.0, 0.5):
            m.box("t_trim", (s * 11.5 + q, -2.32, 4.0), (0.16, 0.08, 4.2))
        night_lamp(s * 11.5, -3.2, 0.02, 8.5)
        night_lamp(s * 4.0, -4.5, F + 0.02, 5.5, halo=False)
        # the audience: benches on the lawn either side of an aisle
        for y in (-15.0, -17.0, -19.0, -21.0):
            benches(m, s * 2.6, y, -0.05, 3, gap=2.4 * s)
    # the orchestra: two curves of chairs facing the conductor, music on their stands, percussion and a grand piano
    cx, cy = 0.0, -5.6
    m.box("t_wood_old", (cx, cy, F + 0.13), (1.1, 1.1, 0.16))
    def stand(x, y, a, h=1.05):
        for q in range(3):
            b = a + 2.1 * q
            m.beam("t_iron", (x, y, F + 0.25), (x + 0.24 * math.cos(b), y + 0.24 * math.sin(b), F + 0.06), 0.02)
        m.cyl("t_iron", (x, y, F + 0.2), 0.015, h - 0.2, sides=6)
        M = Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(math.radians(24), 4, 'Y')
        for mat, off, w, h_ in (("t_iron", 0.0, 0.5, 0.34), ("t_white", 0.016, 0.42, 0.28)):
            c = [M @ Vector((off, u * w / 2, v * h_ / 2)) for u, v in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
            for flip in (0, 1):
                f = m.bm.faces.new([m.bm.verts.new((x + p.x, y + p.y, F + h + 0.12 + p.z)) for p in (c if not flip else c[::-1])])
                f.material_index = m.slot(mat)
                f.normal_update()
    stand(cx, cy + 0.75, -math.pi / 2, 1.15)
    for r, n, lo in ((3.4, 6, 0.14), (5.3, 9, 0.12), (7.2, 7, 0.27)):
        for k in range(n):
            a = math.pi * (lo + (1 - 2 * lo) * k / (n - 1))
            chair(m, cx + r * math.cos(a), cy + r * math.sin(a), F + 0.05, rot=a - math.pi / 2)
            stand(cx + (r - 0.72) * math.cos(a), cy + (r - 0.72) * math.sin(a), a)
    for x, y, r in ((4.4, 3.4, 0.42), (5.4, 2.5, 0.38), (6.1, 1.3, 0.34)):                   # kettledrums
        smooth_lathe(m, "g_gold", [((x, y, F + 0.3), 0.05), ((x, y, F + 0.36), r * 0.55), ((x, y, F + 0.55), r * 0.92), ((x, y, F + 0.8), r)], sides=20)
        m.cyl("t_iron", (x, y, F + 0.78), r + 0.02, 0.05, sides=20)
        m.cyl("t_white", (x, y, F + 0.83), r, 0.012, sides=20)
        for q in range(4):
            a = math.pi / 4 + q * math.pi / 2
            m.beam("t_iron", (x + r * math.cos(a), y + r * math.sin(a), F + 0.78), (x + r * 1.05 * math.cos(a), y + r * 1.05 * math.sin(a), F + 0.05), 0.03)
    m.cyl("t_red", (2.4, 4.75, F + 0.68), 0.5, 0.4, sides=28, rot=RX(90))                    # a bass drum on its cradle
    m.cyl("t_white", (2.4, 4.76, F + 0.68), 0.47, 0.42, sides=28, rot=RX(90))
    for s in (-1, 1):
        m.beam("t_iron", (2.4 + s * 0.42, 4.55, F + 0.05), (2.4 + s * 0.2, 4.55, F + 0.3), 0.04)
    px, py, pz = -6.2, 0.6, F + 0.05                                                       # the grand piano, its lid up toward the lawn
    case = [(-0.75, 1.0), (0.75, 1.0), (0.75, 0.2), (0.45, -0.5), (0.25, -1.0), (-0.2, -1.25), (-0.6, -1.15), (-0.75, -0.8)]
    vs = [[m.bm.verts.new((px + v * 1.0, py + u, pz + z)) for u, v in case] for z in (0.66, 0.98)]
    sl = m.slot("g_black")
    for k in range(8):
        f = m.bm.faces.new((vs[0][k], vs[0][(k + 1) % 8], vs[1][(k + 1) % 8], vs[1][k])); f.material_index = sl
    f = m.bm.faces.new(vs[1]); f.material_index = m.slot("t_beam_dark")
    f = m.bm.faces.new(vs[0][::-1]); f.material_index = sl
    import bmesh as _bm
    _bm.ops.recalc_face_normals(m.bm, faces=list({f for row in vs for v in row for f in v.link_faces}))
    m.box("g_black", (px + 1.12, py, pz + 0.72), (0.3, 1.5, 0.1))
    m.box("t_white", (px + 1.14, py, pz + 0.785), (0.18, 1.3, 0.03))
    m.box("g_black", (px - 0.1, py + 0.35, pz + 1.38), (1.9, 1.05, 0.04), rot=(math.radians(-48), 0, 0))
    m.beam("g_black", (px + 0.3, py - 0.6, pz + 0.98), (px + 0.3, py - 0.02, pz + 1.66), 0.03)
    for ex, ey in ((0.8, 0.6), (0.8, -0.6), (-0.95, 0.1)):
        m.cyl("g_black", (px + ex, py + ey, pz), 0.04, 0.68, sides=10, r1=0.07)
    m.box("g_black", (px + 1.75, py, pz + 0.46), (0.36, 0.8, 0.08))
    for ex in (-0.13, 0.13):
        for ey in (-0.34, 0.34):
            m.box("g_black", (px + 1.75 + ex, py + ey, pz + 0.21), (0.05, 0.05, 0.42))
    seat_at(px + 1.75, py, pz + 0.5, -1.0, 0.0, 0.8, 0.36, back=False)
    # a green room behind the shell (B760)
    x0, x1, y0, y1 = hall(m, "LmBandshell", 12.0, 5.0, 0.0, 3.2, [(4.0, 1.6, 2.4)], outer="t_plaster", inner="t_wall_butter",
                          floor="t_wood", ceil="t_ceiling", T=0.25, cy=13.5, top=0.25, lamps=[(0, 13.5, 2.6)])
    _P(m, "t_roof_green", (0, 13.5, 3.45), 12.6, 5.6, 1.2, along="x")
    for k in range(3):
        m.box("t_wood", (-4.0 + k * 1.4, y1 - 0.3, 0.9), (1.0, 0.5, 1.8))
    m.box("t_white", (2.0, y1 - 0.04, 1.6), (1.4, 0.04, 0.9))
    table(m, 2.0, y1 - 0.7, 0.0, w=1.6, d=0.6)
    for k in range(4):
        m.box(("t_red", "t_blue", "g_gold", "t_wood")[k], (x0 + 0.5, 12.2 + k * 0.6, 0.3 + (k % 2) * 0.2), (0.6, 0.5, 0.6 + (k % 2) * 0.4))
    # second pass (the band room was bare): a dressing mirror ringed with bulbs over the table, a rail of band
    # jackets, music stands, a drum case and a guitar case, set-list sheets and old concert posters on the walls
    for q in range(6):
        m.cyl("lamp_bulb", (2.0 - 0.6 + q * 0.24, y1 - 0.08, 2.1), 0.04, 0.05, sides=8, rot=RXq(90))
    for e in (-0.72, 0.72):
        for q in range(3):
            m.cyl("lamp_bulb", (2.0 + e, y1 - 0.08, 1.3 + q * 0.3), 0.04, 0.05, sides=8, rot=RXq(90))
    m.beam("t_iron", (-1.2, 11.6, 1.7), (0.6, 11.6, 1.7), 0.03)
    for sx_ in (-1.2, 0.6):
        m.beam("t_iron", (sx_, 11.6, 0.0), (sx_, 11.6, 1.7), 0.03)
    for q in range(5):
        m.box(("t_red", "t_blue", "t_red", "g_black", "t_red")[q], (-1.0 + q * 0.35, 11.6, 1.2), (0.06, 0.45, 0.85))
    for q in range(3):
        sx_ = 3.0 + q * 0.7
        m.beam("t_iron", (sx_, 14.0, 0.0), (sx_, 14.0, 1.1), 0.02)
        m.box("t_iron", (sx_, 14.0, 1.15), (0.45, 0.03, 0.3), rot=(math.radians(-20), 0, 0))
        m.box("t_white", (sx_, 13.98, 1.17), (0.4, 0.01, 0.26), rot=(math.radians(-20), 0, 0))
    m.cyl("g_black", (x1 - 0.7, 12.0, 0.0), 0.4, 0.5, sides=14)
    m.box("g_black", (x1 - 0.25, 14.8, 0.6), (0.18, 0.4, 1.2), rot=(0, math.radians(8), 0))
    for k in range(3):
        painting(m, -4.5 + k * 2.2, y0, 2.0, 0.6, 0.85, axis='x', sgn=1, seed=520 + k * 2, frame="t_wood")
    return 24, 24, 12.9


@landmark("LM_CityHall", "City Hall")
def city_hall_in(m):
    w, d, F, HH, T = 38.0, 24.0, 1.1, 6.0, 0.5
    doors = [(-2.0, 2.0, 3.8), (2.0, 2.0, 3.8), (-12.0, 1.8, 3.2), (12.0, 1.8, 3.2)]
    x0, x1, y0, y1 = hall(m, "LM_CityHall", w, d, F, HH, doors, outer="t_plaster_ochre", inner="t_wall_butter",
                          floor="t_plaster", ceil="t_hall_ceiling", T=T, base="t_stone", top=0.5, door_frame="t_trim",
                          lamps=[(0, -4, 4.6), (-12, 2, 4.4), (12, 2, 4.4), (0, 6.5, 4.4)])
    tile_floor(m, x0, x1, y0, y1, F + 0.02, step=1.3)                     # marble slabs, not a checkerboard
    for rx0, rx1 in ((x0, -7.0), (-7.0, 7.0), (7.0, x1)):                 # B1038: dimmer edges and corners per room
        room_shade(m, rx0, rx1, y0, y1, F)
    zt = F + HH + 0.5
    cityhall_outside(m, F, zt)
    for x in (-14, 14):
        m.cyl("t_iron", (x, -d / 2 - 6.5, 0), 0.08, 12.0, sides=8)
        m.box(("t_red", "t_blue")[x > 0], (x + 0.8, -d / 2 - 6.5, 10.9), (1.6, 0.04, 1.0))
    # inside: the rotunda lobby with a seal on the floor, the clerk's counter, a grand stair to the gallery
    medallion(m, 0, -4.0, F, 2.3, rings=("t_wood_old", "g_gold", "t_trim", "t_wall_blue", "t_plaster"))   # B1034 inlaid seal
    RX = 7.0                                                              # walls of the side rooms
    for sx in (-1, 1):
        wall_y(m, "t_wall_butter", sx * RX, y0, y1, F, F + HH, 0.25, [(-6.0, 2.2, 3.0), (6.0, 2.2, 3.0)])
    desk(m, 0, y1 - 4.0, F, w=7.0, d=0.8, h=1.1, mat="t_wood", top="t_plaster", screens=3)
    for k in range(3):
        m.box("t_sign", (-2.4 + k * 2.4, y1 - 0.05, F + 3.0), (1.6, 0.04, 0.5))
    stair(m, -3.5, y1 - 8.0, F, F + 2.4, w=2.0, axis='x', sgn=-1, mat="t_plaster", rail="g_gold")
    stair(m, 3.5, y1 - 8.0, F, F + 2.4, w=2.0, axis='x', sgn=1, mat="t_plaster", rail="g_gold")
    for sx in (-1, 1):
        m.box("t_plaster", (sx * 6.5 - sx * 0.6, y1 - 8.0, F + 1.2), (1.4, 2.0, 2.4))
        picture(m, sx * 1.8, y1, F + 3.4, 1.4, 1.8, axis='x', mat="t_canvas", sgn=-1)
        plant(m, sx * 4.3, y0 + 0.8, F, 1.2)                           # B1452: clear of the doors at x +-2
        benches(m, sx * 4.6 - 1.1, -1.0, F, 1)
        m.cyl("t_iron", (sx * 2.4, y0 + 1.6, F), 0.05, 2.2, sides=6)
        m.box(("t_red", "t_blue")[sx > 0], (sx * 2.4 + 0.4, y0 + 1.6, F + 1.8), (0.8, 0.02, 0.6))
    runner(m, 0, -8.95, F, 2.6, 5.0, field="g_leather")                   # oxblood, like the bank
    # B1034: a coffered ceiling over the lobby, panelled dados, pilasters and a crown moulding, and notices
    coffered(m, -RX + 0.15, RX - 0.15, y0, y1, F + HH, 4, 7)
    for sx in (-1, 1):
        wx_ = sx * (RX - 0.125)
        wainscot(m, 'y', wx_, y0, y1, F, h=1.2, sgn=-sx, gaps=[(-6.0, 2.6), (6.0, 2.6)])
        for y in (-9.5, -2.0, 2.0, 9.5):
            m.box("t_plaster", (wx_ - sx * 0.07, y, F + HH / 2), (0.14, 0.6, HH))
            m.box("t_trim", (wx_ - sx * 0.1, y, F + HH - 0.75), (0.2, 0.8, 0.2))
        m.box("t_trim", (wx_ - sx * 0.12, 0, F + HH - 0.55), (0.24, y1 - y0, 0.18))   # crown moulding
        for k, y in enumerate((-9.0, 9.0)):                               # framed notices by the doors
            m.box("t_wood_old", (wx_ - sx * 0.04, y - sx * 0.6, F + 1.8), (0.05, 1.1, 0.8))
            m.box("t_white", (wx_ - sx * 0.07, y - sx * 0.6, F + 1.8), (0.02, 0.95, 0.65))
            for q in range(3):
                m.box(("t_red", "t_blue", "g_tan")[(q + k) % 3], (wx_ - sx * 0.085, y - sx * 0.6 - 0.25 + q * 0.25, F + 1.85), (0.01, 0.18, 0.3))
    wainscot(m, 'x', y0 + 0.04, -RX + 0.13, RX - 0.13, F, h=1.2, sgn=1, gaps=[(-2.0, 2.4), (2.0, 2.4)])
    wainscot(m, 'x', y1 - 0.04, -RX + 0.13, RX - 0.13, F, h=1.2, sgn=-1)
    for sy, yy in ((1, y0 + 0.04), (-1, y1 - 0.04)):
        m.box("t_trim", (0, yy + sy * 0.12, F + HH - 0.55), (2 * RX - 0.26, 0.24, 0.18))
    m.box("t_plaster", (0, y1 - 8.0, F + 2.3), (14.0, 2.0, 0.2))                 # the gallery joining the two stairs
    m.box("t_plaster", (0, y1 - 8.0, F + 2.15), (14.0, 2.0, 0.1))
    for x in [k * 0.7 - 6.3 for k in range(19)]:
        m.cyl("g_gold", (x, y1 - 8.95, F + 2.4), 0.03, 0.9, sides=6)
    m.box("g_gold", (0, y1 - 8.95, F + 3.32), (14.0, 0.06, 0.06))
    for sx in (-1, 1):                                                    # four columns round the rotunda
        for sy in (-1, 1):
            m.cyl("t_plaster", (sx * 4.0, -4.0 + sy * 3.0, F), 0.32, HH, sides=14)
            m.box("t_trim", (sx * 4.0, -4.0 + sy * 3.0, F + HH - 0.2), (0.9, 0.9, 0.3))
            m.box("t_trim", (sx * 4.0, -4.0 + sy * 3.0, F + 0.15), (0.8, 0.8, 0.3))
    for k in range(10):                                                   # the chandelier over the seal
        a = 2 * math.pi * k / 10
        m.cyl("lamp_bulb", (math.cos(a) * 1.1, -4.0 + math.sin(a) * 1.1, F + HH - 1.6), 0.08, 0.16, sides=6)
        m.beam("g_gold", (0, -4.0, F + HH - 1.4), (math.cos(a) * 1.1, -4.0 + math.sin(a) * 1.1, F + HH - 1.6), 0.03)
    m.cyl("g_gold", (0, -4.0, F + HH - 1.5), 0.25, 0.3, sides=10)
    glow(m, 0, -4.0, F + 0.08, 3.6)                                       # B1038: warm pools below and above it
    glow(m, 0, -4.0, F + HH, 2.6, sgn=-1)
    m.beam("t_iron", (0, -4.0, F + HH - 1.2), (0, -4.0, F + HH), 0.02)
    for k in range(4):                                                    # past mayors on the gallery wall
        picture(m, -5.4 + k * 3.6, y1, F + 4.2, 1.0, 1.3, axis='x', mat="t_canvas", sgn=-1)
    # the council chamber (west): a horseshoe of desks round the mayor's bench, seats for the public
    m.box("t_wood", (-(x1 - 2.0), 9.0, F + 0.3), (3.6, 1.0, 0.6))
    m.box("t_wood", (-(x1 - 3.0), 9.0, F + 0.9), (3.0, 0.8, 1.0))
    for k in range(7):
        a = math.pi * (0.1 + 0.8 * k / 6)
        cx_, cy_ = -(x1 + RX) / 2 + math.cos(a) * 4.2, 3.0 + math.sin(a) * 3.0
        table(m, cx_, cy_, F, w=1.4, d=0.6, top="t_wood", legs="t_wood")
        chair(m, cx_ - math.cos(a) * 0.6, cy_ - math.sin(a) * 0.6, F, rot=a + math.pi / 2, mat="g_leather")
    pews(m, -(x1 - 1.0), -(RX + 1.0), y0 + 1.5, 4, F, step=1.1)
    m.box("t_blue", (-(x1 + RX) / 2, y1 - 0.05, F + 3.6), (4.0, 0.04, 2.2))
    m.cyl("g_gold", (-(x1 + RX) / 2, y1 - 0.09, F + 3.6), 0.8, 0.03, sides=24, rot=RXq(90))
    # the mayor's office (east, back) and the records room (east, front)
    wall_x(m, "t_wall_butter", 1.0, RX, x1, F, F + HH, 0.2, [((RX + x1) / 2 - 2.0, 1.4, 2.6)])
    desk(m, (RX + x1) / 2, y1 - 2.6, F, w=2.6, d=1.0, h=0.78, mat="t_wood", top="g_leather", screens=0)
    shade(m, (RX + x1) / 2, y1 - 2.6, F, 2.6, 1.0)                        # B1038: shadows under the desk and sofa
    shade(m, x1 - 1.0, 4.5, F, 0.9, 2.0, layers=4)
    chair(m, (RX + x1) / 2, y1 - 1.6, F, rot=0.0, mat="g_leather")
    for sx in (-1, 1):
        chair(m, (RX + x1) / 2 + sx * 0.8, y1 - 4.0, F, rot=math.pi, mat="g_leather")
    sofa(m, x1 - 1.0, 4.5, F, rot=-math.pi / 2)
    m.box("t_wood", ((RX + x1) / 2 + 0.04, (1.1 + y1) / 2, F + 0.04), (x1 - RX - 0.17, y1 - 1.14, 0.02))   # B1038 oak boards
    rug(m, (RX + x1) / 2, y1 - 3.6, F + 0.03, 5.2, 4.2, "t_blue", "g_gold")
    table(m, x1 - 2.5, 4.5, F + 0.05, w=1.2, d=0.7, h=0.45, top="t_wood", legs="t_wood")   # a sitting corner by the sofa
    for dy in (-0.9, 0.9):
        chair(m, x1 - 3.7, 4.5 + dy, F + 0.05, rot=-math.pi / 2, mat="g_leather")
    rug(m, x1 - 2.4, 4.5, F + 0.03, 3.4, 3.0, "g_leather", "t_wood_old")
    m.cyl("t_iron", (RX + 1.0, y1 - 1.0, F), 0.04, 2.6, sides=6)
    m.box("t_blue", (RX + 1.4, y1 - 1.0, F + 2.2), (0.8, 0.02, 0.5))
    for k, sx_ in enumerate((RX + 1.5, RX + 7.3, RX + 10.0)):            # B1452: clear of the side door at x 12
        shelves(m, sx_, y0 + 0.4, F, w=2.6, h=2.6, axis='x', seed=470 + k, n=5)
    table(m, (RX + x1) / 2, -6.0, F, w=3.0, d=1.2)
    # B1039: the side rooms get the lobby's finish too: panelled walls and a raised dais with flags in the council
    # chamber, a bookcase wall, banker's lamp and portrait in the mayor's office, steel filing cabinets and a
    # map table in the records room, and wall sconces throughout
    cxm = -(x1 + RX) / 2
    wainscot(m, 'y', -(x1 - 0.04), y0, y1, F, h=1.3, sgn=1)
    wainscot(m, 'y', -(RX + 0.125), y0, y1, F, h=1.3, sgn=-1, gaps=[(-6.0, 2.6), (6.0, 2.6)])
    wainscot(m, 'x', y1 - 0.04, -(x1 - 0.04), -(RX + 0.125), F, h=1.3, sgn=-1)
    for y in (-8.0, -2.7, 2.6):                                           # moulded frames above the dado
        for dz in (0.0, 2.6):
            m.box("t_trim", (-(x1 - 0.06), y, F + 2.0 + dz), (0.05, 3.6, 0.06))
        for dy in (-1.8, 1.8):
            m.box("t_trim", (-(x1 - 0.06), y + dy, F + 3.3), (0.05, 0.06, 2.66))
    for k, y in enumerate((-8.0, -2.7, 2.6)):                            # B1038: a painting of the city's history
        painting(m, -(x1 - 0.06), y, F + 3.3, 2.0, 1.3, axis='y', sgn=1, seed=9 + 3 * k)   # in each frame (landscapes)
    coffered(m, -(x1 - 0.1), -(RX + 0.2), y0 + 0.1, y1 - 0.1, F + HH, 3, 6, rosette=None)   # council ceiling
    runner(m, cxm, (y0 + 0.6 + y1 - 3.2) / 2, F, 11.0, y1 - 3.2 - y0 - 0.6, field="g_leather", motif=False)   # chamber carpet
    m.box("t_wood_old", (cxm, y1 - 1.6, F + 0.12), (8.0, 3.0, 0.24))            # the dais
    m.box("t_trim", (cxm, y1 - 3.1, F + 0.12), (8.0, 0.06, 0.24))
    for k, mt in enumerate(("t_red", "t_blue")):
        fx_ = cxm + (k * 2 - 1) * 3.4
        m.cyl("g_gold", (fx_, y1 - 0.6, F + 0.24), 0.18, 0.05, sides=10)
        m.cyl("g_gold", (fx_, y1 - 0.6, F + 0.24), 0.025, 2.6, sides=6)
        m.cyl("g_gold", (fx_, y1 - 0.6, F + 2.84), 0.06, 0.12, sides=8, r1=0.0)
        m.box(mt, (fx_ + 0.45, y1 - 0.6, F + 2.2), (0.85, 0.02, 0.6), rot=(0, math.radians(-12), 0))
    # B1038: the chamber's back wall dressed like the side walls: past council presidents in gilt frames either side
    # of the seal, moulded panels above the dado, and brass pendants over the horseshoe with warm pools below them
    for e in (-1, 1):
        painting(m, cxm + e * 4.9, y1 - 0.05, F + 3.8, 1.0, 1.3, axis='x', sgn=-1, seed=5 + 3 * (e > 0))
        for dz in (0.0, 2.6):
            m.box("t_trim", (cxm + e * 4.9, y1 - 0.06, F + 2.0 + dz), (2.2, 0.05, 0.06))
        for dx in (-1.1, 1.1):
            m.box("t_trim", (cxm + e * 4.9 + dx, y1 - 0.06, F + 3.3), (0.06, 0.05, 2.66))
    for py in (-4.5, 2.0):
        pendant(m, cxm, py, F + HH, drop=2.4, shade="g_gold")
        m.cyl("lamp_bulb", (cxm, py, F + HH - 2.68), 0.3, 0.03, sides=14)
        glow(m, cxm, py, F + 0.08, 3.0)
    sconces = [(-(x1 - 0.1), y, 'x') for y in (-6.0, 0.0, 6.0)] + [(x1 - 0.1, y, 'x') for y in (-6.0, 6.0)]
    for sx_, sy_, _ in sconces:
        d_ = -1 if sx_ > 0 else 1
        m.box("g_gold", (sx_, sy_, F + 2.7), (0.04, 0.16, 0.3))
        m.beam("g_gold", (sx_, sy_, F + 2.7), (sx_ + d_ * 0.25, sy_, F + 2.85), 0.03)
        m.cyl("lamp_bulb", (sx_ + d_ * 0.25, sy_, F + 2.85), 0.09, 0.22, sides=10, r1=0.06)
        glow(m, sx_ - d_ * 0.055, sy_, F + 3.1, 1.2, axis='x', sgn=d_)       # B1038: warm wash on the wall
    # mayor's office: a bookcase wall, a lamp on the desk and a portrait
    for k in range(3):
        shelves(m, x1 - 0.3, y1 - 1.8 - k * 2.6, F, w=2.6, h=2.6, axis='y', seed=480 + k, n=5, plain=True)
    bankers_lamp(m, (RX + x1) / 2 - 0.8, y1 - 2.6, F + 0.78)
    painting(m, (RX + x1) / 2, y1 - 0.04, F + 3.0, 1.2, 1.5, axis='x', sgn=-1, seed=2)
    wainscot(m, 'x', y1 - 0.04, RX + 0.125, x1 - 0.04, F, h=1.2, sgn=-1)
    # B1038: the mayor's office finished like the chamber (Unity stills: bare upper walls, a dark flat ceiling): a
    # coffered ceiling, moulded panels either side of the portrait, and two landscapes on the wall by the door
    coffered(m, RX + 0.2, x1 - 0.1, 1.2, y1 - 0.1, F + HH, 3, 3, rosette=None)
    cxo = (RX + x1) / 2
    for e in (-1, 1):
        for dz in (0.0, 2.6):
            m.box("t_trim", (cxo + e * 3.0, y1 - 0.06, F + 2.0 + dz), (2.4, 0.05, 0.06))
        for dx in (-1.2, 1.2):
            m.box("t_trim", (cxo + e * 3.0 + dx, y1 - 0.06, F + 3.3), (0.06, 0.05, 2.66))
    for k, py in enumerate((3.0, 9.4)):
        painting(m, RX + 0.1, py, F + 2.7, 1.5, 1.0, axis='y', sgn=1, seed=3 + 3 * k)
    # B1038: a tall window of daylight in each back-wall panel, with a brass rod and heavy drapes either side and a
    # stone sill, so the office's upper walls aren't bare (Unity still of run 51718264064)
    for e in (-1, 1):
        wx = cxo + e * 3.0
        m.box("t_trim", (wx, y1 - 0.07, F + 3.3), (1.5, 0.06, 2.3))           # the frame
        m.box("lamp_glass", (wx, y1 - 0.1, F + 3.3), (1.3, 0.02, 2.1))        # daylight through the glass
        m.box("t_trim", (wx, y1 - 0.11, F + 3.3), (0.05, 0.02, 2.1))          # glazing bars
        m.box("t_trim", (wx, y1 - 0.11, F + 3.6), (1.3, 0.02, 0.05))
        m.box("t_plaster", (wx, y1 - 0.15, F + 2.17), (1.7, 0.2, 0.06))        # the sill
        m.cyl("g_gold", (wx - 1.15, y1 - 0.22, F + 4.62), 0.02, 2.3, sides=6, rot=RY(90))   # curtain rod
        for d_ in (-1, 1):
            m.box("t_red", (wx + d_ * 0.95, y1 - 0.24, F + 3.3), (0.36, 0.08, 2.6))         # drapes
        glow(m, wx, y1 - 0.06, F + 3.3, 1.6, axis='y', sgn=-1, layers=6)       # the window's light on the wall
    # records room: filing cabinets along the wall and a map table under a lamp
    for k in range(6):
        fx_ = RX + 1.0 + k * 0.75
        m.box("t_iron", (fx_, -3.0 + 0.0, F + 0.7), (0.7, 0.7, 1.4))
        for q in range(4):
            m.box("t_wall_gray", (fx_, -3.0 - 0.36, F + 0.22 + q * 0.33), (0.62, 0.02, 0.28))
            m.box("g_gold", (fx_, -3.0 - 0.38, F + 0.3 + q * 0.33), (0.14, 0.02, 0.03))
    m.box("t_canvas", ((RX + x1) / 2, -6.0, F + 0.76), (2.4, 0.9, 0.01))
    pendant(m, (RX + x1) / 2, -6.0, F + HH, drop=3.4, shade="t_green")    # B1038: a green lamp over the map table
    m.cyl("lamp_bulb", ((RX + x1) / 2, -6.0, F + HH - 3.62), 0.3, 0.02, sides=14)
    glow_rect(m, (RX + x1) / 2, -6.0, F + 0.762, 2.4, 0.9, layers=4)
    glow(m, (RX + x1) / 2, -6.0, F + 0.08, 2.2, layers=6)
    fx_, fy_ = x1 - 1.0, 6.3                                              # a standard lamp at the end of the sofa
    m.cyl("g_gold", (fx_, fy_, F), 0.16, 0.04, sides=12)
    m.cyl("g_gold", (fx_, fy_, F + 0.04), 0.015, 1.45, sides=6)
    m.cyl("lamp_bulb", (fx_, fy_, F + 1.45), 0.26, 0.32, sides=14, r1=0.16)
    glow(m, fx_, fy_, F + 0.08, 1.6, layers=6)
    for q in range(3):
        m.box(("t_blue", "t_green", "g_tan")[q], ((RX + x1) / 2 - 0.7 + q * 0.7, -6.0, F + 0.766), (0.5, 0.5, 0.004))
    return w, d + 6, zt + 15.5


@landmark("LM_ArenaHall", "City Arena Stables")
def arena_hall_in(m):
    w, d, HH, T = 30.0, 16.0, 4.6, 0.35
    doors = [(-7.0, 3.2, 3.6), (8.5, 2.0, 2.8)]
    x0, x1, y0, y1 = hall(m, "LM_ArenaHall", w, d, 0.0, HH, doors, outer="t_siding_red", inner="t_wood_old",
                          floor="t_cobble", ceil="t_ceiling", T=T, top=0.3, door_frame="t_white",
                          back=[(-7.0, 3.2, 3.6)], lamps=[(-7, 0, 3.8), (8.5, 0, 3.6)])
    _P(m, "t_roof_green", (0, 0, HH + 0.3), w + 0.8, d + 0.8, 3.2, along="x")
    m.box("t_white", (0, -d / 2 - 0.05, HH - 0.4), (w + 0.1, 0.1, 0.3))
    m.box("t_wood", (-7.0, -d / 2 - 0.08, HH + 0.7), (5.0, 0.06, 0.9))
    text(m, "STABLES", -7.0, -d / 2 - 0.12, HH + 0.7, 0.5, "t_white", depth=0.03)
    m.box("t_wood", (8.5, -d / 2 - 0.08, 3.4), (3.6, 0.06, 0.6))
    text(m, "ARENA CAFE", 8.5, -d / 2 - 0.12, 3.4, 0.34, "t_white", depth=0.03)
    stables_outside(m, w, d, HH, doors)                                    # B1601
    # the stable aisle runs front to back; six stalls each side with hay, buckets and name plates (B760)
    wall_y(m, "t_wood_old", 2.2, y0, y1, 0.0, HH, 0.25)
    for sx in (-1, 1):
        xs = -7.0 + sx * 2.2
        xe = x0 if sx < 0 else 2.1
        for k in range(4):
            y = y0 + 1.9 + k * 3.7
            if k:
                wall_x(m, "t_wood", y - 1.85, min(xs, xe), max(xs, xe), 0.0, 2.4, 0.08)
            m.box("t_wood", (xs, y, 0.65), (0.1, 3.2, 1.3))
            for q in range(8):
                m.cyl("t_iron", (xs, y - 1.4 + q * 0.4, 1.3), 0.02, 1.0, sides=6)
            m.box("t_hay", ((xs + xe) / 2, y + 0.8, 0.3), (1.6, 1.2, 0.6))
            # a water bucket hung on a hook inside the stall front (was standing out in the aisle)
            bx_, by_ = xs + sx * 0.3, y - 1.3
            m.cyl("t_blue", (bx_, by_, 0.75), 0.17, 0.32, sides=12, r1=0.2)
            m.cyl("t_white", (bx_, by_, 1.06), 0.19, 0.012, sides=12)               # water surface
            m.beam("t_iron", (bx_ - 0.19, by_, 1.07), (bx_, by_, 1.25), 0.008)       # wire handle to the hook
            m.beam("t_iron", (bx_ + 0.19, by_, 1.07), (bx_, by_, 1.25), 0.008)
            m.box("t_iron", (xs + sx * 0.06, by_, 1.25), (0.08, 0.03, 0.03))
            m.box("t_white", (xs + sx * 0.06, y + 1.0, 1.55), (0.02, 0.4, 0.14))
    for q, (hx_, hz_, hr_) in enumerate(((-7.3, 0.23, 0.05), (-6.7, 0.23, -0.04), (-7.0, 0.69, 0.1))):    # B1284:
        m.box("t_hay", (hx_, y1 - 1.0, hz_), (0.55, 1.05, 0.44), rot=(0, 0, hr_))                       # baled hay
        for e in (-0.25, 0.25):                                                                         # with twine
            m.box("g_tan", (hx_, y1 - 1.0 + e, hz_), (0.57, 0.02, 0.46), rot=(0, 0, hr_))
    # straw bedding in every stall, a drain down the aisle and a wood floor in the cafe
    for sx in (-1, 1):
        xs = -7.0 + sx * 2.2
        xe = x0 if sx < 0 else 2.1
        for k in range(4):
            y = y0 + 1.9 + k * 3.7
            m.box("t_hay", ((xs + xe) / 2, y, 0.035), (abs(xe - xs) - 0.15, 3.55, 0.05))
    for gy in (-4.5, 0.0, 4.5):                                          # three small drain grates, not a long strip
        m.box("g_black", (-7.0, gy, 0.022), (0.5, 0.5, 0.012))
        for q in range(5):
            m.box("t_iron", (-7.2 + q * 0.1, gy, 0.03), (0.04, 0.5, 0.012))
        m.box("t_iron", (-7.0, gy - 0.26, 0.03), (0.56, 0.04, 0.012))
        m.box("t_iron", (-7.0, gy + 0.26, 0.03), (0.56, 0.04, 0.012))
    m.box("t_wood", ((2.35 + x1) / 2, 0.0, 0.03), (x1 - 2.35, y1 - y0, 0.04))
    # the cafe: a counter with a coffee machine and cakes, tables by a window onto the arena
    m.box("t_wood", (8.5, y1 - 1.0, 0.55), (6.0, 0.8, 1.1))
    m.box("t_plaster", (8.5, y1 - 1.05, 1.13), (6.1, 0.95, 0.06))
    m.box("t_iron", (6.6, y1 - 1.1, 1.45), (0.6, 0.45, 0.6))
    for k in range(3):
        m.cyl("t_pane", (9.0 + k * 0.9, y1 - 1.1, 1.16), 0.3, 0.35, sides=12)          # clear cake domes
    shelves(m, 8.5, y1 - 0.25, 1.3, w=5.0, h=1.6, axis='x', seed=481, n=3)
    for k in range(3):
        cafe_set(m, 5.0 + k * 3.0, -3.0, 0.0)
    m.box("c_fac_glass", (x1 + 0.12, 0.0, 2.2), (0.06, 8.0, 2.4))
    for k in range(3):
        painting(m, (3.6, 6.0, 11.2)[k], y0, 2.2, 1.0, 0.7, axis='x', sgn=1, seed=720 + k * 3)   # B1452: clear of the door
    # realism pass: tack trunks and hay nets in the stalls, saddles and bridles in the aisle, a wheelbarrow, fork
    # and broom, rubber mats, lamps along the aisle, rosettes over the cafe counter and a chalk menu
    for sx in (-1, 1):
        xs = -7.0 + sx * 2.2
        xe = x0 if sx < 0 else 2.1
        for k in range(4):
            y = y0 + 1.9 + k * 3.7
            m.box("t_wood_old", (xe - sx * 0.45 if sx > 0 else xe + 0.45, y - 0.6, 0.3), (0.7, 1.2, 0.6))
            m.cyl("t_hay", ((xs + xe) / 2 + sx * 0.3, y + 1.2, 1.6), 0.3, 0.5, sides=8, r1=0.15)
        for k in range(3):                                                # saddle racks between the stall fronts
            y = y0 + 3.75 + k * 3.7
            m.box("t_wood", (xs + sx * 0.0 - sx * 0.25, y, 1.3), (0.4, 0.12, 0.1))
            # B1284: a saddle on the rack (it read as a brown box in Unity run 51701679494): a pad, a rounded seat
            # with a raised cantle and pommel, side flaps, and stirrups hanging on their leathers
            sx0, sx1 = xs - sx * 0.1, xs - sx * 0.62
            pc_ = ("t_red", "t_blue", "t_green")[(k + (sx > 0)) % 3]
            m.box(pc_, ((sx0 + sx1) / 2, y, 1.375), (0.66, 0.34, 0.03))         # B1394: the pad drapes down both
            for sy_ in (-1, 1):                                                 # sides (it stuck out as a flat board)
                m.box(pc_, ((sx0 + sx1) / 2, y + sy_ * 0.2, 1.22), (0.66, 0.025, 0.32), rot=(sy_ * math.radians(14), 0, 0))
                m.box("t_white", ((sx0 + sx1) / 2, y + sy_ * 0.235, 1.07), (0.67, 0.03, 0.03), rot=(sy_ * math.radians(14), 0, 0))
            rod(m, "g_leather", (sx0, y, 1.43), (sx1, y, 1.43), 0.11, 0.11, sides=12)
            m.cyl("g_leather", (sx1 + sx * 0.02, y, 1.38), 0.15, 0.2, sides=12, r1=0.12)           # cantle
            m.cyl("g_leather", (sx0 - sx * 0.03, y, 1.38), 0.11, 0.17, sides=12, r1=0.07)          # pommel
            for sy_ in (-1, 1):
                m.box("g_leather", ((sx0 + sx1) / 2, y + sy_ * 0.235, 1.2), (0.4, 0.02, 0.36), rot=(sy_ * math.radians(12), 0, 0))
                lx_ = (sx0 + sx1) / 2
                rod(m, "g_leather", (lx_, y + sy_ * 0.15, 1.35), (lx_, y + sy_ * 0.28, 0.92), 0.012, 0.012, sides=4)
                m.box("t_steel", (lx_, y + sy_ * 0.29, 0.86), (0.12, 0.02, 0.1))                  # stirrup iron
                m.box("t_steel", (lx_, y + sy_ * 0.29, 0.81), (0.12, 0.05, 0.015))                # its tread
            m.beam("g_leather", (xs - sx * 0.08, y + 0.35, 1.8), (xs - sx * 0.08, y + 0.35, 1.1), 0.03)
    for my in (-4.5, 4.5):                                               # two rubber mats at the stall ends
        m.box("g_leather", (-7.0, my, 0.03), (2.0, 1.6, 0.02))         # dark brown rubber (g_black read as a hole)
        for q in range(9):                                              # B1284: raised ribs, not a flat slab
            m.box("g_leather", (-7.0, my - 0.72 + q * 0.18, 0.05), (1.9, 0.06, 0.02))     # same rubber (dark read as a grate)
    # wheelbarrow (B1284: a tray that flares out, steel handles and legs, a wheel in front)
    m.box("t_green", (-6.5, y1 - 2.6, 0.38), (0.5, 0.8, 0.04))
    for e in (-1, 1):
        m.box("t_green", (-6.5 + e * 0.3, y1 - 2.6, 0.52), (0.03, 0.85, 0.3), rot=(0, e * math.radians(-15), 0))
        m.box("t_green", (-6.5, y1 - 2.6 + e * 0.46, 0.52), (0.62, 0.03, 0.3), rot=(e * math.radians(15), 0, 0))
        rod(m, "t_steel", (-6.5 + e * 0.22, y1 - 2.95, 0.3), (-6.5 + e * 0.25, y1 - 1.75, 0.62), 0.02, 0.02, sides=6)
        rod(m, "t_steel", (-6.5 + e * 0.2, y1 - 2.3, 0.32), (-6.5 + e * 0.2, y1 - 2.2, 0.0), 0.015, 0.015, sides=6)
    m.cyl("g_black", (-6.54, y1 - 3.12, 0.18), 0.18, 0.08, sides=14, rot=RY(90))
    # fork and broom against the wall, beside the back door rather than in it (B1452)
    m.beam("t_wood", (-9.2, y1 - 0.4, 0.0), (-9.3, y1 - 0.35, 1.6), 0.025)
    m.beam("t_wood", (-9.5, y1 - 0.4, 0.0), (-9.6, y1 - 0.35, 1.5), 0.025)
    m.box("t_iron", (-9.3, y1 - 0.38, 0.05), (0.3, 0.05, 0.25))
    m.box("g_tan", (-9.6, y1 - 0.38, 0.1), (0.35, 0.08, 0.15))
    for k in range(3):
        pendant(m, -7.0, y0 + 3.0 + k * 5.0, HH, drop=0.6, shade="t_iron")
    # second pass: heavy timber posts and ceiling joists over the stables, kick boards and cross bracing on the
    # stall fronts, and a ladder to the hay loft hatch at the back (the walls were flat boards)
    for k in range(9):
        jy = y0 + 0.3 + k * (y1 - y0 - 0.6) / 8
        m.box("t_wood", ((x0 + 2.2) / 2, jy, HH - 0.16), (2.2 - x0 - 0.3, 0.18, 0.28))
    for sx in (-1, 1):
        xs = -7.0 + sx * 2.2
        m.box("t_wood", (xs, (y0 + y1) / 2, HH - 0.45), (0.25, y1 - y0 - 0.3, 0.3))
        for k in range(5):
            m.box("t_wood", (xs, y0 + k * 3.7 + 0.05 if k < 4 else y1 - 0.15, HH / 2), (0.22, 0.22, HH))
        for k in range(4):
            y = y0 + 1.9 + k * 3.7
            m.box("t_wood_old", (xs - sx * 0.06, y, 0.12), (0.04, 3.3, 0.24))
            m.beam("t_wood", (xs - sx * 0.07, y - 1.5, 0.2), (xs - sx * 0.07, y + 1.5, 1.2), 0.035)
    m.box("g_black", (-5.6, y1 - 2.2, HH - 0.02), (1.2, 1.2, 0.03))
    for sx in (-1, 1):
        m.beam("t_wood", (-5.6 + sx * 0.3, y1 - 0.5, 0.0), (-7.0 + sx * 0.3, y1 - 1.7, HH), 0.035)
    for q in range(1, 9):
        z = q * HH / 9
        m.beam("t_wood", (-5.9, y1 - 0.5 - z * 1.2 / HH, z), (-5.3, y1 - 0.5 - z * 1.2 / HH, z), 0.025)
    for k in range(6):                                                    # rosettes over the cafe counter
        rx = 6.4 + k * 0.85
        m.cyl(("t_blue", "t_red", "g_gold", "t_green", "t_white", "t_plaster_rose")[k], (rx, y1 - 0.05, 3.3), 0.16, 0.03, sides=12, rot=RXq(90))
        m.box(("t_blue", "t_red", "g_gold", "t_green", "t_white", "t_plaster_rose")[k], (rx, y1 - 0.06, 3.0), (0.1, 0.01, 0.35))
    m.box("g_black", (x1 - 0.06, -5.5, 1.8), (0.04, 1.4, 1.0))
    for q in range(4):
        m.box("t_white", (x1 - 0.09, -5.5, 2.1 - q * 0.2), (0.01, 1.1, 0.05))
    return w, d, HH + 3.6


@landmark("LM_ParkPavilion", "Central Park Pavilion")
def park_pavilion_in(m):
    w, d, HH, T = 20.0, 12.0, 4.0, 0.3
    m.box("t_wood", (0, -1.5, 0.3), (w + 6.0, d + 9.0, 0.6))                # deck with a veranda in front
    doors = [(0.0, 2.4, 3.0), (-6.0, 1.6, 2.6)]
    x0, x1, y0, y1 = hall(m, "LM_ParkPavilion", w, d, 0.6, HH, doors, outer="t_siding_sage", inner="t_wall_sage",
                          floor="t_wood", ceil="t_ceiling", T=T, top=0.25, door_frame="t_trim",
                          lamps=[(-3, 0, 3.4), (4, 0, 3.4)])
    _P(m, "t_roof_green", (0, -1.5, 0.6 + HH + 0.25), w + 7.0, d + 9.6, 2.6, along="x")
    for k in range(7):                                                   # veranda posts and rail
        x = -w / 2 - 2.5 + k * (w + 5.0) / 6
        if k != 3:
            m.cyl("t_white", (x, -d / 2 - 4.2, 0.6), 0.14, HH + 0.1, sides=12)
    pavilion_outside(m, w, d, HH)
    lobby_steps(m, 0, -d / 2 - 6.0, 3.0, 0.6, mat="t_wood")               # at the deck's front edge (were under it)
    for k in range(4):
        cafe_set(m, -7.5 + k * 5.0, -d / 2 - 2.0, 0.6)
    windows(m, 'y', -d / 2, 2.5, w / 2 - 1.5, 1.6, 3.8, 3, 1, 1.4, 1.8)
    windows(m, 'x', w / 2, -d / 2 + 1.5, d / 2 - 1.5, 1.6, 3.8, 3, 1, 1.4, 1.8)
    windows(m, 'x', -w / 2, -d / 2 + 1.5, d / 2 - 1.5, 1.6, 3.8, 3, 1, 1.4, 1.8)
    m.box("t_white", (0, -d / 2 - 4.36, 0.6 + HH - 0.55), (4.9, 0.12, 0.86))      # B1607: hung under the veranda's beam
    m.box("t_green", (0, -d / 2 - 4.38, 0.6 + HH - 0.55), (4.7, 0.12, 0.7))
    text(m, "PARK CAFE", 0, -d / 2 - 4.45, 0.6 + HH - 0.55, 0.42, "t_white", depth=0.03)
    # inside: the cafe counter, tables, an ice cream freezer, boat and bike rental desk, restrooms
    m.box("t_wood", (2.0, y1 - 1.0, 0.6 + 0.55), (6.0, 0.8, 1.1))
    m.box("t_plaster", (2.0, y1 - 1.05, 0.6 + 1.13), (6.1, 0.95, 0.06))
    shelves(m, 2.0, y1 - 0.25, 0.6 + 1.3, w=5.0, h=1.1, axis='x', seed=491, n=3, goods=False)
    # B1275 (Unity still: shop boxes behind a cafe counter): cups, coffee bags, cookie jars and syrups on the shelves,
    # and an espresso machine on the counter
    import random as _r
    rc = _r.Random(1275)
    SY = y1 - 0.3
    for j in range(3):
        zz = 0.6 + 1.3 + 0.12 + j * (1.1 - 0.1) / 3
        u = -2.35
        while u < 2.3:
            kind = (j * 3 + int((u + 3) * 1.7)) % 4
            px = 2.0 + u
            if kind == 0:                                          # a stack of white cups
                for q in range(4):
                    m.cyl("t_white", (px + 0.05, SY, zz + q * 0.06), 0.045, 0.06, sides=8, r1=0.055)
                u += 0.16
            elif kind == 1:                                        # coffee bags with a label
                for q in range(2):
                    m.box("g_tan" if q else "g_leather", (px + 0.08 + q * 0.17, SY, zz + 0.12), (0.14, 0.09, 0.24))
                    m.box("g_cream", (px + 0.08 + q * 0.17, SY - 0.046, zz + 0.13), (0.09, 0.004, 0.07))
                u += 0.38
            elif kind == 2:                                        # a glass cookie jar
                m.cyl("g_tan", (px + 0.1, SY, zz), 0.075, 0.12, sides=10)
                m.cyl("t_pane", (px + 0.1, SY, zz), 0.09, 0.2, sides=10)
                m.cyl("g_black", (px + 0.1, SY, zz + 0.2), 0.07, 0.03, sides=10)
                u += 0.26
            else:                                                  # syrup bottles
                for q in range(3):
                    bm_ = rc.choice(("t_red", "g_tan", "t_green", "g_orange"))
                    m.cyl(bm_, (px + 0.04 + q * 0.08, SY, zz), 0.03, 0.2, sides=6)
                    m.cyl("g_black", (px + 0.04 + q * 0.08, SY, zz + 0.2), 0.012, 0.06, sides=6)
                u += 0.28
            u += 0.06
    EX, EY, EZ = 3.9, y1 - 1.15, 0.6 + 1.16                        # the espresso machine
    m.box("t_steel", (EX, EY, EZ + 0.24), (0.75, 0.45, 0.48))
    m.box("t_red", (EX, EY - 0.226, EZ + 0.28), (0.6, 0.01, 0.2))
    m.box("t_steel", (EX, EY, EZ + 0.5), (0.7, 0.4, 0.04))
    for q in (-0.18, 0.18):
        m.cyl("g_black", (EX + q, EY - 0.28, EZ + 0.16), 0.05, 0.06, sides=8)
        m.beam("g_black", (EX + q, EY - 0.3, EZ + 0.13), (EX + q, EY - 0.45, EZ + 0.1), 0.02)
        m.cyl("t_white", (EX + q, EY - 0.3, EZ + 0.0), 0.035, 0.06, sides=8, r1=0.045)
    for q in range(4):
        m.cyl("t_white", (EX - 0.24 + q * 0.16, EY, EZ + 0.52), 0.04, 0.06, sides=8, r1=0.05)
    m.box("t_white", (6.0, y1 - 1.0, 0.6 + 0.45), (1.6, 0.8, 0.9))
    m.box("t_pane", (6.0, y1 - 1.0, 0.6 + 0.92), (1.5, 0.7, 0.04))
    # B1296: the ice cream freezer gets a steel lid frame, a dark kick, a blue front panel with its name and feet
    for e in (-1, 1):
        m.box("t_steel", (6.0 + e * 0.78, y1 - 1.0, 0.6 + 0.93), (0.05, 0.82, 0.05))
        m.box("t_steel", (6.0, y1 - 1.0 + e * 0.39, 0.6 + 0.93), (1.62, 0.05, 0.05))
    m.box("g_black", (6.0, y1 - 1.0, 0.6 + 0.05), (1.62, 0.82, 0.1))
    m.box("t_blue", (6.0, y1 - 1.41, 0.6 + 0.55), (1.4, 0.02, 0.5))
    text(m, "GELATO", 6.0, y1 - 1.425, 0.6 + 0.55, 0.2, "t_white", depth=0.005)
    for k in range(3):
        cafe_set(m, 0.0 + k * 3.2, 0.0, 0.6)
    wall_y(m, "t_wall_sage", -4.0, y0, y1, 0.6, 0.6 + HH, 0.15, [(-2.0, 1.4, 2.4)])
    desk(m, -7.0, -2.5, 0.6, w=2.4, d=0.7, h=1.05, mat="t_wood", top="t_wood", screens=0)
    picture(m, -8.0, y0, 2.6, 1.6, 1.0, axis='x', mat="t_sign", sgn=1)   # B1452: beside the door, not over it
    for k in range(2):
        m.box("t_wood", (x0 + 0.04, 1.5 + k * 2.2, 0.6 + 1.05), (0.06, 1.0, 2.1))
        m.box("t_white", (x0 + 0.08, 1.5 + k * 2.2, 0.6 + 2.3), (0.02, 0.4, 0.3))
    for k in range(3):                                                   # oars and life rings on the wall
        m.box("t_wood", (-4.15, -4.0 + k * 0.5, 0.6 + 1.6), (0.05, 0.1, 2.2))
    m.cyl("t_red", (-4.12, 0.5, 0.6 + 2.2), 0.4, 0.1, sides=14, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    # realism pass: a menu board and ice cream tubs, cakes under glass, a "BOATS & BIKES" sign, a map of the park,
    # pendant lamps over the tables, flowers on them and a bike helmet shelf
    m.box("g_black", (2.0, y1 - 0.06, 0.6 + 2.95), (3.0, 0.04, 0.8))          # B1275: above the shorter shelves
    text(m, "PARK CAFE", 2.0, y1 - 0.09, 0.6 + 3.2, 0.22, "t_white", depth=0.005)
    # B1399: two lines 0.25 m apart (text() grows letters to 0.2 m, so three lines 0.18 m apart overlapped)
    for q, word in enumerate(("COFFEE  TEA", "COCOA  CAKE")):
        text(m, word, 2.0, y1 - 0.09, 0.6 + 2.95 - q * 0.25, 0.2, "t_white", depth=0.005)
    for q in range(5):
        m.box(("t_white", "t_plaster_rose", "g_tan", "g_leather", "t_green")[q], (5.4 + q * 0.3, y1 - 1.0, 0.6 + 0.86), (0.25, 0.4, 0.06))
    for q in range(3):
        m.cyl(("g_cream", "t_plaster_rose", "g_tan")[q], (0.0 + q * 0.8, y1 - 1.1, 0.6 + 1.16), 0.15, 0.12, sides=10)
        m.cyl("t_pane", (0.0 + q * 0.8, y1 - 1.1, 0.6 + 1.16), 0.18, 0.3, sides=10, r1=0.05)     # clear cake domes
    m.box("t_blue", (-7.0, -2.88, 0.6 + 0.8), (2.2, 0.02, 0.3))
    text(m, "BOATS  BIKES", -7.0, -2.9, 0.6 + 0.8, 0.16, "t_white", depth=0.005)
    for k in range(3):
        pendant(m, 0.0 + k * 3.2, 0.0, 0.6 + HH, drop=0.9, shade="t_green")
        m.cyl("t_pane", (0.0 + k * 3.2, 0.0, 0.6 + 0.76), 0.05, 0.2, sides=8)
        m.cyl(("t_red", "g_gold", "t_plaster_rose")[k], (0.0 + k * 3.2, 0.0, 0.6 + 0.98), 0.08, 0.08, sides=8)
    m.box("t_wood", (-5.2, y1 - 0.3, 0.6 + 1.5), (1.4, 0.3, 0.05))
    for q in range(3):
        m.cyl(("t_red", "t_blue", "g_gold")[q], (-5.6 + q * 0.4, y1 - 0.3, 0.6 + 1.53), 0.16, 0.16, sides=10, r1=0.08)
    # white beadboard wainscot with a rail, and tall windows of daylight on both side walls looking onto the park
    F_ = 0.6
    for sx, xw in ((-1, x0 + 0.03), (1, x1 - 0.03)):
        m.box("t_white", (xw, (y0 + y1) / 2, F_ + 0.55), (0.05, y1 - y0, 1.1))
        m.box("t_trim", (xw - sx * 0.04, (y0 + y1) / 2, F_ + 1.12), (0.1, y1 - y0, 0.06))
        for wy in (-2.6, 2.6):
            m.box("t_trim", (xw - sx * 0.02, wy, F_ + 2.2), (0.06, 1.8, 1.9))
            m.box("lamp_glass", (xw - sx * 0.05, wy, F_ + 2.2), (0.03, 1.6, 1.7))
            m.box("t_trim", (xw - sx * 0.07, wy, F_ + 2.2), (0.03, 0.06, 1.7))
            m.box("t_trim", (xw - sx * 0.07, wy, F_ + 2.2), (0.03, 1.6, 0.06))
    m.box("t_white", (0, y1 - 0.03, F_ + 0.55), (x1 - x0, 0.05, 1.1))
    m.box("t_trim", (0, y1 - 0.07, F_ + 1.12), (x1 - x0, 0.1, 0.06))
    # second pass (Unity stills, run 51591688635, showed a bare sage wall): the same wainscot on both faces of the
    # rental room wall, park prints on it, white ceiling beams, potted palms in the corners and a menu easel
    for ya, yb in ((y0, -2.7), (-1.3, y1)):
        for sx in (-1, 1):
            m.box("t_white", (-4.0 + sx * 0.1, (ya + yb) / 2, F_ + 0.55), (0.04, yb - ya, 1.1))
            m.box("t_trim", (-4.0 + sx * 0.13, (ya + yb) / 2, F_ + 1.12), (0.08, yb - ya, 0.06))
    for k, py in enumerate((-4.4, 1.0, 3.6)):
        painting(m, -3.92, py, F_ + 2.2, 1.2, 0.85, axis='y', sgn=1, seed=760 + k, frame="t_wood")
    for k in range(6):
        bx = x0 + 0.4 + k * (x1 - x0 - 0.8) / 5
        m.box("t_white", (bx, (y0 + y1) / 2, F_ + HH - 0.15), (0.2, y1 - y0 - 0.1, 0.3))
    plant(m, x1 - 0.8, y0 + 0.8, F_, 1.2)
    plant(m, -3.3, y1 - 0.8, F_, 1.0)
    ey_ = y1 - 2.4                                                         # the easel stands by the back corner, clear of the doorway view
    m.beam("t_wood", (-2.6, ey_ - 0.1, F_), (-2.6, ey_ + 0.2, F_ + 1.6), 0.03)
    m.beam("t_wood", (-2.3, ey_ - 0.1, F_), (-2.6, ey_ + 0.2, F_ + 1.6), 0.03)
    m.beam("t_wood", (-2.9, ey_ - 0.1, F_), (-2.6, ey_ + 0.2, F_ + 1.6), 0.03)
    # B1296: the easel board stands upright in an oak frame with chalked words (it showed four white bars)
    m.box("t_wood", (-2.6, ey_ - 0.02, F_ + 1.15), (0.78, 0.035, 0.93))
    m.box("g_black", (-2.6, ey_ - 0.045, F_ + 1.15), (0.68, 0.02, 0.83))
    text(m, "OPEN", -2.6, ey_ - 0.06, F_ + 1.4, 0.2, "t_white", depth=0.004)   # letters are never under 0.2 (B1426)
    for q in range(3):                                                    # chalked lines of the day's specials
        m.box("t_white", (-2.6 + (0.03 if q % 2 else -0.02), ey_ - 0.058, F_ + 1.12 - q * 0.13), (0.5 - q * 0.08, 0.006, 0.025))
    m.box("t_wood", (-2.6, ey_ - 0.06, F_ + 0.69), (0.74, 0.08, 0.03))   # the chalk ledge
    # third pass: beadboard grooves in the white wainscot on the side walls, and soft shade under the counter
    for sx, xw in ((-1, x0 + 0.03), (1, x1 - 0.03)):
        for k in range(1, int((y1 - y0) / 0.16)):
            m.box("t_trim", (xw - sx * 0.028, y0 + k * 0.16, F_ + 0.55), (0.008, 0.015, 1.06))
    # B1296: the same beadboard grooves on both faces of the rental room wall and along the back wall
    for ya, yb in ((y0, -2.7), (-1.3, y1)):
        for sx in (-1, 1):
            for k in range(1, int((yb - ya) / 0.16)):
                m.box("t_trim", (-4.0 + sx * 0.123, ya + k * 0.16, F_ + 0.55), (0.008, 0.015, 1.06))
    for k in range(1, int((x1 - x0) / 0.16)):
        gx = x0 + k * 0.16
        if not (-1.0 < gx < 5.0):                                            # behind the counter the grooves are hidden
            m.box("t_trim", (gx, y1 - 0.058, F_ + 0.55), (0.015, 0.008, 1.06))
    shade(m, 2.0, y1 - 1.0, F_, 6.0, 0.8, layers=3)
    return w + 6.0, d + 9.6, 0.6 + HH + 2.9


@landmark("LM_DowntownTower", "Downtown Office Tower")
def downtown_tower_in(m):
    BAYm = 3.4
    W, D, H = 8 * BAYm, 6 * BAYm, 23 * BAYm                          # the CityTower3 footprint and height
    dr = [(0.0, 2.6, 3.2), (-7.0, 2.0, 3.0), (7.0, 2.0, 3.0)]
    tower_lobby(m, "LM_DowntownTower", W, D, 2 * BAYm, dr, outer="t_ashlar", inner="t_wall_rose", floor="t_floor_check",
                seed=5, left="cafe", right="mail", lift_n=3, frame="g_gold")
    z = 2 * BAYm
    tower_shaft(m, W, D, z, H - 0.3, bays=(8, 6), wall="t_ashlar", spandrel="c_concrete")          # B1601: was a flat gray slab
    m.box("c_roof", (0, 0, H + 0.05), (W + 0.3, D + 0.3, 0.5))
    m.box("c_roof", (0, 0, H + 0.2), (W - 1.2, D - 1.2, 0.5))
    m.box("t_corr", (W * 0.18, -D * 0.15, H + 1.3), (4.0, 3.0, 2.2))
    for k in range(3):
        m.box("t_iron", (-W * 0.3 + k * 2.4, -D * 0.32, H + 0.85), (1.6, 1.1, 0.9))
    wall_x(m, "t_glass", -D / 2 - 0.05, -W / 2 + 0.6, W / 2 - 0.6, 0.3, 2 * BAYm - 0.8, 0.1, [(x, dw + 0.3, dh + 0.2) for x, dw, dh in dr])
    tower_base(m, W, D, 2 * BAYm, dr, metal="t_goldleaf", sign="ONE DOWNTOWN", board="t_wood_old", ink="g_gold", depth=2.2)
    return W, D, H + 2.4


@landmark("LM_OldTownHall", "Old Town Tavern")
def old_town_in(m):
    BAYm = 3.4
    W, D, H = 6 * BAYm, 4 * BAYm, 5 * BAYm                           # the CityLow1 footprint and height
    doors = [(-3.0, 1.8, 2.8), (5.0, 1.4, 2.6)]
    x0, x1, y0, y1 = hall(m, "LM_OldTownHall", W, D, 0.3, BAYm + 0.6, doors, outer="t_brick", inner="t_plaster_ochre",
                          floor="t_wood_old", ceil="t_wood", T=0.4, base="t_stone", top=0.3, door_frame="t_wood",
                          lamps=[(-3, 0, 3.0), (4, 1, 3.0)])
    for dx, dw, _ in doors:                       # two 0.15 m steps up to each door: the 0.3 m sill alone was more than
        lobby_steps(m, dx, -D / 2, dw + 0.4, 0.3, mat="t_stone")   # a player's body steps up (B1438, enter check)
    z = 0.3 + BAYm + 0.6 + 0.3
    m.box("c_fac_brick", (0, 0, z + (H - z) / 2), (W, D, H - z))
    m.box("t_stone", (0, 0, z + 0.08), (W + 0.2, D + 0.2, 0.16))
    m.box("t_trim", (0, 0, H - 0.2), (W + 0.5, D + 0.5, 0.4))
    m.box("c_roof", (0, 0, H + 0.1), (W - 0.3, D - 0.3, 0.4))
    for sx in (-1, 1):                                                    # the old tank on the roof
        for sy in (-1, 1):
            m.beam("t_iron", (-W * 0.25 + sx * 1.1, -D * 0.2 + sy * 1.1, H + 0.3), (-W * 0.25 + sx * 1.1, -D * 0.2 + sy * 1.1, H + 3.0), 0.14)
    m.cyl("t_wood_old", (-W * 0.25, -D * 0.2, H + 3.0), 1.7, 2.8, sides=14)
    m.cyl("t_roof_slate", (-W * 0.25, -D * 0.2, H + 5.8), 1.85, 1.1, sides=14, r1=0.05)
    tavern_outside(m, W, D, H)
    # the tavern: a long bar with taps and stools, a fireplace, tables, a dart board, horse brasses, stairs up
    F = 0.3
    # dark wood wainscot to 1.3 m with a plate rail round the room, so the walls read as an old pub's
    for sx, xw in ((-1, x0 + 0.03), (1, x1 - 0.03)):
        m.box("t_wood_old", (xw, (y0 + y1) / 2, F + 0.65), (0.06, y1 - y0, 1.3))
        m.box("t_wood", (xw - sx * 0.06, (y0 + y1) / 2, F + 1.34), (0.14, y1 - y0, 0.06))
    m.box("t_wood_old", (0, y1 - 0.03, F + 0.65), (x1 - x0, 0.06, 1.3))
    m.box("t_wood", (0, y1 - 0.09, F + 1.34), (x1 - x0, 0.14, 0.06))
    front_band(m, "t_wood_old", x1 - x0, y0 + 0.03, F, F + 1.3, 0.06, [(dx, dw, dh) for dx, dw, dh in doors])
    front_band(m, "t_wood", x1 - x0, y0 + 0.09, F + 1.31, F + 1.37, 0.14, [(dx, dw, dh) for dx, dw, dh in doors])
    m.box("t_wood", (3.0, y1 - 1.2, F + 0.55), (7.0, 0.7, 1.1))
    m.box("t_wood_old", (3.0, y1 - 1.25, F + 1.13), (7.2, 0.9, 0.06))
    for k in range(5):
        m.cyl("g_gold", (0.6 + k * 1.2, y1 - 1.35, F + 1.16), 0.04, 0.4, sides=6)
        sx_, sy_ = 0.6 + k * 1.2, y1 - 2.0                         # B1271: bar stools on three legs (were stumps)
        m.cyl("t_wood", (sx_, sy_, F + 0.72), 0.19, 0.06, sides=14)
        for q in range(3):
            a_ = 2 * math.pi * q / 3 + 0.3
            rod(m, "t_wood_old", (sx_ + math.cos(a_) * 0.17, sy_ + math.sin(a_) * 0.17, F),
                (sx_ + math.cos(a_) * 0.1, sy_ + math.sin(a_) * 0.1, F + 0.72), 0.025, sides=6)
        m.cyl("g_gold", (sx_, sy_, F + 0.27), 0.15, 0.025, sides=12)                         # brass foot ring
    m.cyl("g_gold", (-0.55, y1 - 1.62, F + 0.2), 0.03, 7.1, sides=8, rot=RY(90))            # brass foot rail along the bar
    for k in range(5):
        m.box("g_gold", (-0.3 + k * 1.65, y1 - 1.6, F + 0.12), (0.04, 0.06, 0.18))
    shelves(m, 3.0, y1 - 0.25, F + 1.2, w=6.0, h=1.8, axis='x', seed=501, n=3, goods=False)
    import random as _r                                            # B1271: a back bar of bottles, not shop boxes
    rb = _r.Random(1271)
    for j in range(3):
        zz = F + 1.2 + 0.12 + j * (1.8 - 0.1) / 3
        u = -2.85
        while u < 2.8:
            bm_ = rb.choice(("t_green", "t_green", "g_tan", "g_tan", "t_pane", "t_red", "g_black"))
            r_, bh = rb.uniform(0.035, 0.05), rb.uniform(0.22, 0.32)
            px = 3.0 + u + r_
            m.cyl(bm_, (px, y1 - 0.3, zz), r_, bh * 0.66, sides=6)
            m.cyl(bm_, (px, y1 - 0.3, zz + bh * 0.66), r_, bh * 0.14, sides=6, r1=r_ * 0.35)
            m.cyl(bm_, (px, y1 - 0.3, zz + bh * 0.8), r_ * 0.35, bh * 0.2, sides=6)
            if rb.random() < 0.5:
                m.box("g_cream", (px, y1 - 0.3 - r_, zz + bh * 0.33), (r_ * 1.4, 0.004, bh * 0.25))   # a label
            u += 2 * r_ + rb.uniform(0.02, 0.06)
    # B1285: a real fireplace (it was a stone box with a black panel and an orange cone): a coursed stone
    # surround round the opening with a sooty firebox, a raised stone hearth, an iron grate with burning
    # logs and a lit glow, a chimney breast to the ceiling and an oak mantel with candlesticks
    fx0, fy = x0 + 0.04, -1.0
    m.box("t_stone", (fx0 + 0.5, fy, F + BAYm / 2 + 0.3), (0.9, 1.9, BAYm + 0.6))              # chimney breast
    for e in (-1, 1):                                                                        # surround jambs
        for q in range(5):
            m.box("t_stone", (fx0 + 1.0, fy + e * (0.85 + 0.04 * (q % 2)), F + 0.15 + q * 0.3), (0.12, 0.42 + 0.08 * (q % 2), 0.28))
    for q in range(5):                                                                       # the head's stones
        m.box("t_stone", (fx0 + 1.0, fy - 0.72 + q * 0.36, F + 1.32), (0.13, 0.34, 0.3))
    m.box("t_stone", (fx0 + 1.0, fy, F + 1.62), (0.14, 2.2, 0.22))                             # lintel course
    m.box("g_black", (fx0 + 0.97, fy, F + 0.62), (0.04, 1.3, 1.1))                            # sooty firebox back
    m.box("t_stone", (fx0 + 1.25, fy, F + 0.05), (0.75, 2.3, 0.1))                             # raised hearth
    for q in range(4):                                                                       # iron grate bars
        m.box("t_iron", (fx0 + 1.12, fy - 0.36 + q * 0.24, F + 0.2), (0.04, 0.03, 0.22))
    m.box("t_iron", (fx0 + 1.12, fy, F + 0.3), (0.04, 0.8, 0.03))
    for q, (dy, dz, yw) in enumerate(((-0.12, 0.17, 0.2), (0.14, 0.17, -0.15), (0.0, 0.31, 0.05))):
        m.cyl("t_wood_old", (fx0 + 1.1, fy + dy, F + dz), 0.07, 0.7, sides=8, rot=RZ(90 + math.degrees(yw)) @ RY(90)
              @ Matrix.Translation((0, 0, -0.35)))
    for q, (dy, h_) in enumerate(((-0.15, 0.42), (0.1, 0.5), (0.25, 0.32))):                 # flames
        m.cyl("g_orange", (fx0 + 1.1, fy + dy, F + 0.3), 0.12, h_, sides=8, r1=0.01)
        m.cyl("lamp_bulb", (fx0 + 1.12, fy + dy, F + 0.3), 0.06, h_ * 0.6, sides=6, r1=0.005)
    glow(m, fx0 + 1.6, fy, F + 0.11, 1.4)                                                    # firelight on the floor
    m.box("t_wood_old", (fx0 + 1.05, fy, F + 1.86), (0.34, 2.3, 0.1))                          # oak mantel
    for e in (-1, 1):
        m.cyl("g_gold", (fx0 + 1.05, fy + e * 0.85, F + 1.91), 0.04, 0.22, sides=8)
        m.cyl("t_white", (fx0 + 1.05, fy + e * 0.85, F + 2.13), 0.018, 0.12, sides=6)
        m.cyl("lamp_bulb", (fx0 + 1.05, fy + e * 0.85, F + 2.26), 0.01, 0.025, sides=6)
    m.box("t_wood_old", (fx0 + 1.05, fy + 0.3, F + 2.06), (0.12, 0.2, 0.3))                     # mantel clock
    m.cyl("t_white", (fx0 + 1.12, fy + 0.3, F + 2.1), 0.07, 0.01, sides=12, rot=RY(90))
    for k in range(3):
        table(m, -5.0 + k * 3.0, -2.6 + (k % 2) * 3.0, F, w=1.0, d=1.0, top="t_wood_old", legs="t_wood")
        for q in range(4):
            a = q * math.pi / 2
            chair(m, -5.0 + k * 3.0 + math.cos(a) * 0.8, -2.6 + (k % 2) * 3.0 + math.sin(a) * 0.8, F, rot=a - math.pi / 2)
    m.cyl("t_red", (x1 - 0.06, -2.0, F + 1.8), 0.25, 0.05, sides=16, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    for k in range(5):
        m.cyl("g_gold", (x0 + 0.03, 2.0 + k * 0.5, F + 2.6), 0.12, 0.02, sides=10, rot=Matrix.Rotation(math.radians(90), 4, 'Y'))
    stair(m, x1 - 1.0, y0 + 0.6, F, F + BAYm, w=1.2, axis='y', sgn=1, mat="t_wood_old", rail="t_wood")
    # realism pass: the tavern's sign over the bar, ceiling beams, lanterns, barrels, a horseshoe over the
    # fireplace, logs, mugs on the bar, candles on the tables, a painting and a rug by the fire
    m.box("t_wood_old", (3.0, y1 - 0.06, F + 3.3), (5.2, 0.06, 0.65))      # B1271: a green board, readable gilt letters
    m.box("t_green", (3.0, y1 - 0.1, F + 3.3), (4.9, 0.03, 0.5))
    text(m, "OLD HORSESHOE", 3.0, y1 - 0.13, F + 3.3, 0.26, "g_gold", depth=0.01)
    for k in range(5):
        m.box("t_wood_old", (x0 + 1.0 + k * (x1 - x0 - 2.0) / 4, 0, F + BAYm + 0.44), (0.3, y1 - y0 - 0.2, 0.3))
    for k in range(3):
        lx = -4.0 + k * 3.0
        m.beam("t_iron", (lx, -1.0, F + BAYm + 0.6), (lx, -1.0, F + BAYm - 0.7), 0.01)
        zl = F + BAYm - 0.85                                       # B1271: iron lanterns with glass sides and a cap
        m.box("lamp_bulb", (lx, -1.0, zl), (0.12, 0.12, 0.2))
        for ex in (-1, 1):
            for ey in (-1, 1):
                m.box("g_black", (lx + ex * 0.12, -1.0 + ey * 0.12, zl), (0.025, 0.025, 0.32))
        m.box("lamp_glass", (lx, -1.0, zl), (0.22, 0.22, 0.28))
        m.box("g_black", (lx, -1.0, zl - 0.17), (0.28, 0.28, 0.03))
        m.cyl("g_black", (lx, -1.0, zl + 0.15), 0.21, 0.12, sides=4, r1=0.03, rot=RZ(45))
        m.cyl("g_black", (lx, -1.0, zl + 0.29), 0.04, 0.05, sides=8)
    for k in range(3):                                                    # barrels by the bar
        m.cyl("t_wood_old", (7.8, y1 - 2.4 - k * 0.9, F), 0.38, 0.9, sides=12)
        m.cyl("t_iron", (7.8, y1 - 2.4 - k * 0.9, F + 0.2), 0.39, 0.05, sides=12)
        m.cyl("t_iron", (7.8, y1 - 2.4 - k * 0.9, F + 0.7), 0.39, 0.05, sides=12)
    m.cyl("t_iron", (x0 + 0.99, -1.0, F + 2.6), 0.25, 0.03, sides=12, rot=RY(90))      # horseshoe on the breast
    m.cyl("t_stone", (x0 + 1.01, -1.0, F + 2.6), 0.15, 0.03, sides=12, rot=RY(90))
    for q in range(4):
        m.cyl("t_wood_old", (x0 + 0.95, -2.65, F + 0.1 + q * 0.17), 0.08, 0.6, sides=8, rot=RY(90))   # logs
    for k in range(4):
        m.cyl("t_glass", (1.2 + k * 1.4, y1 - 1.1, F + 1.16), 0.05, 0.14, sides=8)
    for k in range(3):
        m.cyl("t_white", (-5.0 + k * 3.0, -2.6 + (k % 2) * 3.0, F + 0.76), 0.03, 0.12, sides=6)
        m.cyl("lamp_bulb", (-5.0 + k * 3.0, -2.6 + (k % 2) * 3.0, F + 0.9), 0.015, 0.03, sides=6)
    # B1395: tankards and plates on every table, and iron lantern sconces with warm halos between the prints on the
    # back wall (the upper walls were bare in Unity run 51728781361)
    for k in range(3):
        tx_, ty_ = -5.0 + k * 3.0, -2.6 + (k % 2) * 3.0
        for q in range(2):
            a_ = q * math.pi + 0.6 + k
            px_, py_ = tx_ + 0.3 * math.cos(a_), ty_ + 0.3 * math.sin(a_)
            m.cyl("t_white", (px_, py_, F + 0.752), 0.13, 0.012, sides=16)                      # plate
            m.cyl("t_steel", (px_ + 0.18 * math.cos(a_ + 1.2), py_ + 0.18 * math.sin(a_ + 1.2), F + 0.752), 0.05, 0.13, sides=10)
            m.box("t_steel", (px_ + 0.24 * math.cos(a_ + 1.2), py_ + 0.24 * math.sin(a_ + 1.2), F + 0.83), (0.02, 0.02, 0.08))
    for sx_ in (-5.9, -3.3, -0.7):
        m.box("g_black", (sx_, y1 - 0.06, F + 2.2), (0.1, 0.04, 0.24))                        # wall plate
        m.box("g_black", (sx_, y1 - 0.18, F + 2.3), (0.03, 0.22, 0.03))                       # bracket
        m.box("lamp_bulb", (sx_, y1 - 0.3, F + 2.18), (0.1, 0.1, 0.16))
        m.box("lamp_glass", (sx_, y1 - 0.3, F + 2.18), (0.16, 0.16, 0.22))
        m.cyl("g_black", (sx_, y1 - 0.3, F + 2.29), 0.13, 0.08, sides=4, r1=0.02, rot=RZ(45))
        m.box("g_black", (sx_, y1 - 0.3, F + 2.06), (0.18, 0.18, 0.02))
        glow(m, sx_, y1 - 0.08, F + 2.2, 0.7, 'y', -1)
    painting(m, x1, 2.0, F + 2.1, 1.0, 0.7, axis='y', sgn=-1, seed=741, frame="t_wood")
    for k, px in enumerate((-7.2, -4.6, -2.0)):                          # hunting and horse prints on the back wall
        painting(m, px, y1, F + 2.15, 1.0, 0.75, axis='x', sgn=-1, seed=752 + k * 2, frame="t_wood")
    m.box("t_wood_old", (x0 + 0.05, 2.5, F + 2.75), (0.08, 3.2, 0.06))            # a shelf of horse brasses over the fire side
    rug(m, x0 + 2.4, -1.0, F, 1.6, 2.6, "t_red", "g_gold")
    # small-paned windows of daylight on the right wall, plates and tankards on the plate rail, horse prints
    for wy in (y0 + 2.2, y1 - 3.2):
        m.box("lamp_glass", (x1 - 0.05, wy, F + 2.2), (0.04, 1.2, 1.3))
        m.box("t_wood_old", (x1 - 0.08, wy, F + 2.2), (0.05, 1.36, 0.06))
        m.box("t_wood_old", (x1 - 0.08, wy, F + 2.2), (0.05, 0.06, 1.42))
        for zz in (F + 1.52, F + 2.88):
            m.box("t_wood_old", (x1 - 0.1, wy, zz), (0.12, 1.5, 0.08))
    for k in range(14):
        px = x0 + 0.8 + k * (x1 - x0 - 1.6) / 13
        if k % 3 == 1:
            m.cyl("t_iron", (px, y1 - 0.13, F + 1.38), 0.07, 0.16, sides=8)                   # pewter tankard
        else:
            m.cyl(("t_white", "t_blue", "g_cream")[k % 3], (px, y1 - 0.1, F + 1.56), 0.15, 0.02, sides=12, rot=RXq(80))
    for k, py in enumerate((y0 + 4.2, (y0 + y1) / 2 + 1.0)):
        painting(m, x0 + 0.04, py, F + 2.1, 0.8, 0.6, axis='y', sgn=1, seed=750 + k * 3, frame="t_wood_old")
    return W, D, H + 6.9




def _market_crate(m, x, y, z, word, k, sg, cols):
    """What one tipped crate on a market stall holds (B1522: every stall sold the same colored drums): round fruit and
    vegetables, cheese wheels, loaves, fish on ice, honey jars, eggs, sacks of spice, cuts of meat, or pots of flowers."""
    c = lambda q: cols[q % len(cols)]
    if word in ("FRUIT", "VEG", "EGGS"):
        rr = {"FRUIT": 0.115, "VEG": 0.125, "EGGS": 0.075}[word]
        nx, ny = (4, 3) if word != "EGGS" else (6, 4)
        for q in range(nx * ny):
            ball(m, c(k) if word != "EGGS" else c(q // nx), x - 0.38 + 0.76 * (q % nx) / (nx - 1), y - 0.28 + 0.56 * (q // nx) / (ny - 1), z + rr * 0.8, rr, sides=8)
        if word != "EGGS":
            for q in range(4):
                ball(m, c(k), x - 0.22 + 0.44 * (q % 2), y - 0.13 + 0.26 * (q // 2), z + rr * 2.2, rr, sides=8)
    elif word == "CHEESE":
        for q in range(4):
            xx, yy = x - 0.22 + 0.44 * (q % 2), y - 0.2 + 0.4 * (q // 2)
            for t in range(1 + (q + k) % 3):
                m.cyl(c(q + t), (xx, yy, z + t * 0.105), 0.19, 0.1, sides=16)
    elif word == "BREAD":
        for q in range(5):
            xx, e = x - 0.36 + 0.18 * q, 0.32 if k % 2 else 0.2
            rod(m, c(q % 2), (xx, y, z + 0.07), (xx, y + e, z + 0.07), 0.085, 0.035, sides=10)
            rod(m, c(q % 2), (xx, y, z + 0.07), (xx, y - e, z + 0.07), 0.085, 0.035, sides=10)
    elif word == "FISH":
        m.box("t_white", (x, y, z + 0.03), (0.94, 0.84, 0.08))                    # crushed ice
        for q in range(4):
            xx, yy = x - 0.33 + 0.22 * q, y - 0.05
            rod(m, "t_steel", (xx, yy, z + 0.1), (xx, yy + 0.22, z + 0.1), 0.065, 0.02, sides=10)
            rod(m, "t_steel", (xx, yy, z + 0.1), (xx, yy - 0.3, z + 0.1), 0.065, 0.018, sides=10)
            m.box("t_wall_gray", (xx, yy - 0.34, z + 0.1), (0.13, 0.1, 0.015))
    elif word == "HONEY":
        for q in range(12):
            xx, yy = x - 0.36 + 0.24 * (q % 4), y - 0.26 + 0.26 * (q // 4)
            m.cyl(("g_orange", "t_petal", "g_clay")[(q + k) % 3], (xx, yy, z), 0.075, 0.17, sides=12)
            m.cyl("t_white", (xx, yy, z + 0.17), 0.078, 0.03, sides=12)
    elif word == "SPICES":
        for q in range(4):
            xx, yy = x - 0.22 + 0.44 * (q % 2), y - 0.2 + 0.4 * (q // 2)
            m.cyl("g_tan", (xx, yy, z), 0.16, 0.18, sides=14, r1=0.19)
            m.cyl(c(q + k), (xx, yy, z + 0.17), 0.175, 0.13, sides=14, r1=0.02)
    elif word == "MEAT":
        for q in range(4):
            if k % 2:
                rod(m, "g_leather", (x - 0.36, y - 0.27 + 0.18 * q, z + 0.05), (x + 0.36, y - 0.27 + 0.18 * q, z + 0.05), 0.05, sides=10)
            else:
                m.box("t_red", (x - 0.3 + 0.2 * q, y, z + 0.05), (0.13, 0.55, 0.1))
                m.box("g_cream", (x - 0.235 + 0.2 * q, y, z + 0.05), (0.02, 0.55, 0.102))
    else:                                                                         # flowers: tin pots of leaves and blooms
        for q in range(2):
            xx = x - 0.24 + 0.48 * q
            m.cyl("t_steel", (xx, y, z), 0.15, 0.26, sides=14, r1=0.18)
            fronds(m, xx, y, z + 0.22, 0.34, tiers=((7, 40, 0.9),))
            for t in range(6):
                a = t * 1.05 + q
                ball(m, c(k + t % 2), xx + 0.14 * math.cos(a), y + 0.14 * math.sin(a), z + 0.52 + 0.05 * (t % 3), 0.065, sides=8)
                m.beam("g_leaf", (xx + 0.05 * math.cos(a), y + 0.05 * math.sin(a), z + 0.24),
                       (xx + 0.14 * math.cos(a), y + 0.14 * math.sin(a), z + 0.5 + 0.05 * (t % 3)), 0.014)


@landmark("LmMarketHall", "Market Hall")
def lm_markethall_in(m):
    m.box("t_cobble", (0, 0, 0.02), (50, 30, 0.04))
    for x in range(-24, 25, 6):
        for y in (-14, 14):
            if (x, y) != (0, -14):                                     # the gateway stands in place of the middle post
                m.cyl("t_iron", (x, y, 0), 0.22, 7.0, sides=12)
    market_outside(m)
    m.box("t_iron", (0, -14, 7.1), (49, 0.3, 0.4))
    m.box("t_iron", (0, 14, 7.1), (49, 0.3, 0.4))
    _P(m, "t_pane", (0, 0, 7.2), 50, 29, 6.5)
    for x in range(-24, 25, 6):
        m.beam("t_iron", (x, -14.5, 7.2), (x, 0, 13.7), 0.2)
        m.beam("t_iron", (x, 14.5, 7.2), (x, 0, 13.7), 0.2)
    m.box("t_iron", (0, 0, 13.75), (50, 0.4, 0.3))
    # the stalls (B760 realism): produce in crates, hanging name boards, scales, a flower stall, a cheese counter,
    # a bakery stall, and a cafe corner with tables under the glass roof
    cols = ["t_red", "t_green", "t_canvas", "t_blue"]
    names = ["FRUIT", "VEG", "FLOWERS", "CHEESE", "BREAD", "FISH", "HONEY", "EGGS", "SPICES", "MEAT"]
    goods = (("g_orange", "g_leaf", "t_petal", "t_red"), ("t_green", "g_leaf", "g_orange", "g_tan"),
             ("t_red", "t_plaster_rose", "t_petal", "t_white"), ("t_petal", "t_white", "t_petal", "g_orange"),
             ("t_wood", "g_tan", "t_wood", "t_petal"), ("t_wall_gray", "t_white", "t_blue", "t_wall_gray"),
             ("t_petal", "g_orange", "t_petal", "g_clay"), ("t_white", "g_tan", "t_white", "g_tan"),
             ("t_red", "g_orange", "g_clay", "t_petal"), ("t_red", "t_plaster_rose", "t_red", "t_white"))
    n = 0
    for i, x in enumerate(range(-20, 21, 8)):
        for j, y in enumerate((-7, 7)):
            if i == 5:
                continue
            sg = -1 if y < 0 else 1
            m.box("t_wood", (x, y, 0.5), (5, 2.2, 1.0))
            tip = math.radians(10 if y < 0 else -10)
            for q in range(9):                                      # a striped canvas awning with a hanging edge
                mt = cols[(i + j) % 4] if q % 2 == 0 or cols[(i + j) % 4] == "t_canvas" and q % 4 == 1 else "t_white"
                if cols[(i + j) % 4] == "t_canvas":
                    mt = ("t_canvas", "g_orange")[q % 2]
                m.box(mt, (x - 2.4 + 0.6 * q, y, 2.6), (0.6, 2.8, 0.05), rot=(tip, 0, 0))
                m.box(mt, (x - 2.4 + 0.6 * q, y - sg * 1.38, 2.6 - 0.24 - 0.1), (0.58, 0.03, 0.22 + 0.05 * (q % 2)))
            g = goods[n % len(goods)]
            for k in range(4):                                      # crates of goods, tipped toward the aisle
                m.box("t_wood_old", (x - 1.8 + 1.2 * k, y - sg * 0.35, 1.08), (1.0, 0.9, 0.16))
                _market_crate(m, x - 1.8 + 1.2 * k, y - sg * 0.35, 1.16, names[n % len(names)], k, sg, g)
            m.cyl("t_wood", (x - 2.4, y + sg * 1.2, 0), 0.06, 2.6, sides=6)
            m.cyl("t_wood", (x + 2.4, y + sg * 1.2, 0), 0.06, 2.6, sides=6)
            m.box("t_wood_old", (x, y - sg * 1.25, 1.98), (2.6, 0.05, 0.42))     # the stall's name board
            text(m, names[n % len(names)], x, y - sg * 1.28, 1.98, 0.26, "t_white", depth=0.02)
            m.box("t_iron", (x + 1.8, y + sg * 0.5, 1.15), (0.5, 0.35, 0.3))  # scales
            m.cyl("t_iron", (x + 1.8, y + sg * 0.5, 1.3), 0.22, 0.03, sides=12)
            for k in range(3):                                      # crates stacked behind
                m.box("t_wood_old", (x - 1.5 + k * 1.5, y + sg * 1.6, 0.3), (0.9, 0.6, 0.6))
            n += 1
    for k in range(4):                                              # the cafe at the east end
        cafe_set(m, 19.0 + (k % 2) * 3.0, -4.0 + (k // 2) * 4.0, 0.0)
    m.box("t_wood", (23.0, 0.0, 0.55), (0.8, 5.0, 1.1))
    m.box("t_plaster", (23.0, 0.0, 1.13), (0.95, 5.1, 0.06))
    m.box("t_iron", (23.0, -1.5, 1.45), (0.45, 0.6, 0.6))
    for x in (-12, 0, 12):                                          # hanging lamps under the roof
        for y in (-7, 7):
            pendant(m, x, y, 7.2, drop=3.2, shade="t_green")
    LAMPS["LmMarketHall"] = [(-8, 0, 5.0), (8, 0, 5.0)]
    LAMPS["LmMarketHall:floor"] = 0.0
    return 50, 30, 14.0



def write_sign_report():
    """Data/sign_report.json (B1425): every line of landmark lettering with its ink, its board and their contrast."""
    sys.path.insert(0, HERE)
    import sign_check
    cols = sign_check.material_colors(os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")))
    path = os.path.join(DATA, "sign_report.json")
    old = json.load(open(path)).get("signs", []) if os.path.exists(path) else []
    built = {e["model"] for e in SIGN_REPORT}
    rows = [e for e in old if e["model"] not in built]
    for e in SIGN_REPORT:
        ink = cols.get("sl_gold" if e["ink"] == "g_gold" else e["ink"])
        back = cols.get(e["back"]) if e["back"] else sign_check.SKY        # free-standing letters: against the sky
        e = dict(e, contrast=round(sign_check.contrast(ink, back), 2) if ink and back else 0.0)
        rows.append(e)
    rows.sort(key=lambda e: (e["model"], e["text"]))
    json.dump({"note": "Landmark lettering and the board behind it (Tools/world/build_landmarks.py, B1425); checked by"
                       " Tools/world/sign_check.py.", "signs": rows}, open(path, "w"), indent=1)


# ------------------------------------------------------------------ the Lantern District (B1512)
# User, Dec 26: "Lantern District in the city is currently kinda silly.  Make it something more befitting of its name."
# It was one red gate on an empty block. Now the block is an old quarter: a timber gate at each end, a cobbled lane you
# can ride down under strings of paper lanterns, eight timber-and-plaster shops to walk into, and a square with a lantern
# tree, a pond of floating lanterns and stalls. The lantern paper is t_litglass_*, which Unity draws unlit, so it glows.

LANTERN_DOORS = []                                                   # (side, middle of the shop along the lane)


def quick_mesh(m):
    """Swap m's box, beam and cyl for ones that add their faces directly. The bmesh operators walk the whole mesh on
    every call, so a model of ten thousand parts took minutes; the shapes are the same."""
    bm = m.bm
    quads = ((0, 3, 2, 1), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7))
    cube = [Vector(v) for v in ((-.5, -.5, -.5), (.5, -.5, -.5), (.5, .5, -.5), (-.5, .5, -.5),
                                (-.5, -.5, .5), (.5, -.5, .5), (.5, .5, .5), (-.5, .5, .5))]

    def put(mat, pts, faces):
        vs = [bm.verts.new(p) for p in pts]
        i = m.slot(mat)
        for f in faces:
            face = bm.faces.new([vs[k] for k in f])
            face.material_index = i
            face.normal_update()                                  # text() looks for the board behind it by its normal

    def box(mat, c, s, rot=(0, 0, 0)):
        M = Matrix.Translation(Vector(c)) @ Matrix.Rotation(rot[2], 4, 'Z') @ Matrix.Rotation(rot[1], 4, 'Y') @ \
            Matrix.Rotation(rot[0], 4, 'X') @ Matrix.Diagonal((s[0], s[1], s[2], 1))
        put(mat, [M @ v for v in cube], quads)

    def beam(mat, a, b, w, t=None):
        a, b = Vector(a), Vector(b)
        d = b - a
        M = Matrix.Translation((a + b) / 2) @ d.normalized().to_track_quat('Z', 'Y').to_matrix().to_4x4() @ \
            Matrix.Diagonal((w, t or w, d.length, 1))
        put(mat, [M @ v for v in cube], quads)

    def cyl(mat, c, r0, h, sides=12, r1=None, cap=True, rot=None):
        r1 = r0 if r1 is None else r1
        M = Matrix.Translation(Vector(c)) if rot is None else Matrix.Translation(Vector(c)) @ rot
        ang = [2 * math.pi * k / sides for k in range(sides)]
        pts = [M @ Vector((-r * math.sin(a), r * math.cos(a), z)) for r, z in ((r0, 0.0), (r1, h)) for a in ang]
        faces = [(k, (k + 1) % sides, sides + (k + 1) % sides, sides + k) for k in range(sides)]
        if cap:
            faces += [tuple(range(sides))[::-1], tuple(range(sides, 2 * sides))]
        put(mat, pts, faces)
    m.box, m.beam, m.cyl = box, beam, cyl


def paper_lantern(m, x, y, z, r=0.24, h=0.5, red=False, drop=0.0, sides=12):
    """A ribbed paper lantern hung with its top at z (after a cord of length drop): bellied paper, brighter in the
    middle, dark hoops, end caps and a tassel."""
    mid, end = ("t_litglass_lantern", "t_litglass_ember") if red else ("t_litglass_paper", "t_litglass_amber")
    if drop:
        m.beam("g_black", (x, y, z), (x, y, z - drop), 0.012)
    z = z - drop
    small = r < 0.26                                                       # there are hundreds: few sides, open tubes
    sides = min(sides, 8 if small else 12 if r < 0.4 else 16)
    m.cyl("t_wood_old", (x, y, z - 0.05), r * 0.56, 0.05, sides=6 if small else sides)
    prof = (0.55, 0.9, 1.0, 0.9, 0.55) if small else (0.55, 0.84, 0.98, 1.0, 0.98, 0.84, 0.55)
    n = len(prof) - 1
    hh = (h - 0.1) / n
    for k in range(n):
        m.cyl(mid if 0 < k < n - 1 else end, (x, y, z - 0.05 - (k + 1) * hh), r * prof[k + 1], hh, sides=sides, r1=r * prof[k], cap=False)
        if 0 < k and (k != 2 or not small):
            m.cyl("t_wood_old", (x, y, z - 0.056 - k * hh), r * prof[k] * 1.015, 0.012, sides=sides, cap=False)
    m.cyl("t_wood_old", (x, y, z - h), r * 0.56, 0.05, sides=6 if small else sides)
    m.cyl("t_red" if red else "g_gold", (x, y, z - h - 0.2), 0.024, 0.2, sides=4, r1=0.012, cap=False)


def lantern_string(m, x0, y0, z0, x1, y1, z1, n, sag=0.55, r=0.24, seed=0):
    """A cord hung between two points with n lanterns spaced along its sag."""
    def at(t):
        return (x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, z0 + (z1 - z0) * t - sag * 4 * t * (1 - t))
    seg = (n + 1) * 2
    for k in range(seg):
        m.beam("g_black", at(k / seg), at((k + 1) / seg), 0.016)
    for k in range(n):
        x, y, z = at((k + 1) / (n + 1))
        big = (k + seed) % 3 == 0
        paper_lantern(m, x, y, z, r=r * (1.2 if big else 0.95), h=0.6 if big else 0.46, red=(k + seed) % 4 == 1, drop=0.06)


def stone_lantern(m, x, y, z, s=1.0):
    """A garden lantern of carved stone: foot, post, a fire box with four lit windows, a spreading cap and a finial."""
    m.cyl("t_stone", (x, y, z), 0.36 * s, 0.16 * s, sides=6, r1=0.3 * s)
    m.cyl("t_stone", (x, y, z + 0.16 * s), 0.13 * s, 0.7 * s, sides=10)
    m.cyl("t_stone", (x, y, z + 0.86 * s), 0.16 * s, 0.14 * s, sides=6, r1=0.34 * s)
    m.box("t_litglass_paper", (x, y, z + 1.17 * s), (0.31 * s, 0.31 * s, 0.32 * s))
    for u in (-1, 1):
        for v in (-1, 1):
            m.box("t_stone", (x + u * 0.16 * s, y + v * 0.16 * s, z + 1.17 * s), (0.09 * s, 0.09 * s, 0.34 * s))
    m.cyl("t_stone", (x, y, z + 1.33 * s), 0.48 * s, 0.09 * s, sides=6, r1=0.42 * s)
    m.cyl("t_stone", (x, y, z + 1.42 * s), 0.42 * s, 0.22 * s, sides=6, r1=0.1 * s)
    m.cyl("t_stone", (x, y, z + 1.62 * s), 0.09 * s, 0.17 * s, sides=8, r1=0.03 * s)


def lantern_post(m, x, y, z, sx):
    """A timber lane post on a stone foot, a braced arm over the lane (toward -sx) with a lantern hung from it."""
    m.box("t_stone", (x, y, z + 0.16), (0.42, 0.42, 0.32))
    m.box("t_beam_dark", (x, y, z + 1.85), (0.17, 0.17, 3.1))
    m.box("t_beam_dark", (x - sx * 0.35, y, z + 3.2), (1.1, 0.12, 0.13))
    m.beam("t_beam_dark", (x, y, z + 2.65), (x - sx * 0.55, y, z + 3.14), 0.08)
    m.box("t_roof_slate", (x - sx * 0.35, y, z + 3.36), (1.35, 0.5, 0.05))
    m.box("t_beam_dark", (x - sx * 0.35, y, z + 3.29), (1.2, 0.3, 0.06))
    paper_lantern(m, x - sx * 0.72, y, z + 3.13, r=0.27, h=0.62, drop=0.08)


def tile_roof(m, x0, x1, y0, y1, z, rise, over=0.7, mat="t_roof_slate"):
    """A pitched tile roof, ridge along y: two slopes that flatten toward the eaves, rolled tile rows, ridge tiles,
    bargeboards and rafter ends."""
    cx, hw = (x0 + x1) / 2, (x1 - x0) / 2
    ya, yb = y0 - 0.35, y1 + 0.35
    kx, kz = hw * 0.62, rise * 0.42                                      # the knee, where the slope eases
    for s in (-1, 1):
        for (ua, za), (ub, zb) in (((0.0, z + rise), (kx, z + kz)), ((kx - 0.04, z + kz + 0.012), (hw + over, z - 0.12))):
            L, a = math.hypot(ub - ua, zb - za), math.atan2(za - zb, ub - ua)
            c = (cx + s * (ua + ub) / 2, (ya + yb) / 2, (za + zb) / 2)
            m.box(mat, c, (L, yb - ya, 0.12), rot=(0, s * a, 0))
            for q in range(int((yb - ya) / 0.8) + 1):                   # rolls of cover tiles down the slope
                yy = ya + 0.1 + q * 0.8
                if yy < yb:
                    m.beam(mat, (cx + s * ua, yy, za + 0.075), (cx + s * ub, yy, zb + 0.075), 0.09)
            for yy in (ya, yb):
                m.beam("t_beam_dark", (cx + s * ua, yy, za - 0.12), (cx + s * ub, yy, zb - 0.12), 0.07, 0.2)
        for q in range(int((yb - ya) / 0.9) + 1):                        # rafter ends under the eaves
            m.box("t_beam_dark", (cx + s * (hw + over * 0.5), ya + 0.2 + q * 0.9, z - 0.16), (over * 0.9, 0.08, 0.1))
    m.cyl(mat, (cx, ya - 0.05, z + rise + 0.08), 0.17, yb - ya + 0.1, sides=10, rot=RXq(-90))
    for yy in (ya, yb):
        m.cyl("t_stone", (cx, yy, z + rise + 0.05), 0.12, 0.36, sides=8, r1=0.05)


def lattice(m, x, y0, y1, z0, z1, sx, nx=4, nz=3, lit=True):
    """A lattice window in a wall along y at x, facing the lane (-sx): paper behind dark timber bars."""
    d = -sx
    if lit:
        m.box("t_litglass_window", (x + d * 0.01, (y0 + y1) / 2, (z0 + z1) / 2), (0.03, y1 - y0, z1 - z0))
    else:
        m.box("t_pane", (x, (y0 + y1) / 2, (z0 + z1) / 2), (0.02, y1 - y0, z1 - z0))
    for yy in (y0, y1):
        m.box("t_beam_dark", (x + d * 0.03, yy, (z0 + z1) / 2), (0.1, 0.09, z1 - z0 + 0.09))
    for zz in (z0, z1):
        m.box("t_beam_dark", (x + d * 0.03, (y0 + y1) / 2, zz), (0.1, y1 - y0 + 0.09, 0.09))
    for k in range(1, nx):
        m.box("t_beam_dark", (x + d * 0.03, y0 + (y1 - y0) * k / nx, (z0 + z1) / 2), (0.045, 0.035, z1 - z0))
    for k in range(1, nz):
        m.box("t_beam_dark", (x + d * 0.03, (y0 + y1) / 2, z0 + (z1 - z0) * k / nz), (0.045, y1 - y0, 0.035))


def lantern_gate(m, y, sgn):
    """The district's gate across the lane at y; sgn -1 = its name faces -y (the street), +1 = the canal."""
    for x in (-6.1, -3.3, 3.3, 6.1):
        tall = 6.7 if abs(x) < 4 else 4.9
        m.box("t_stone", (x, y, 0.3), (0.95, 0.95, 0.6))
        m.box("t_stone", (x, y, 0.68), (0.72, 0.72, 0.16))
        m.cyl("t_beam_dark", (x, y, 0.76), 0.25, tall - 0.76, sides=16, r1=0.22)
        for zz in (0.95, tall - 0.55):
            m.cyl("t_iron", (x, y, zz), 0.262, 0.09, sides=16)
        for s in (-1, 1):                                                # braces fore and aft
            m.beam("t_beam_dark", (x, y + s * 0.95, 0.12), (x, y + s * 0.2, 2.3), 0.15)
            m.box("t_stone", (x, y + s * 0.98, 0.1), (0.34, 0.34, 0.2))
    m.box("t_beam_dark", (0, y, 5.0), (7.6, 0.34, 0.36))
    m.box("t_beam_dark", (0, y, 6.35), (8.0, 0.34, 0.34))
    for k in range(7):                                                   # struts either side of the board
        x = -3.0 + k
        if abs(x) > 2.9:
            m.box("t_beam_dark", (x, y, 5.68), (0.14, 0.2, 1.0))
    m.box("t_beam_dark", (0, y, 5.68), (5.6, 0.16, 0.92))
    for zz in (5.24, 6.12):
        m.box("g_gold", (0, y, zz), (5.5, 0.2, 0.05))
    text(m, "LANTERN DISTRICT", 0, y + sgn * 0.1, 5.68, 0.36, "sl_gold", font="yeseva", depth=0.03, yaw=0.0 if sgn < 0 else math.pi)
    for s in (-1, 1):
        m.box("t_beam_dark", (s * 4.8, y, 4.05), (3.4, 0.26, 0.28))
        m.box("t_beam_dark", (s * 4.8, y, 4.7), (3.6, 0.26, 0.26))
        lattice_n = 7
        for k in range(1, lattice_n):
            m.box("t_beam_dark", (s * (3.5 + 2.5 * k / lattice_n), y, 4.38), (0.06, 0.08, 0.4))
    # tiled roofs, ridge along x: each is two slopes easing toward the eave, with rolls, ridge and lifted ends
    for cx, w, zz, rise, dep in ((0.0, 8.6, 6.6, 1.0, 1.35), (-5.0, 3.6, 4.9, 0.7, 1.05), (5.0, 3.6, 4.9, 0.7, 1.05)):
        for s in (-1, 1):
            for (ua, za), (ub, zb) in (((0.0, zz + rise), (dep * 0.6, zz + rise * 0.4)),
                                       ((dep * 0.57, zz + rise * 0.41), (dep, zz + rise * 0.12))):
                L, a = math.hypot(ub - ua, zb - za), math.atan2(za - zb, ub - ua)
                m.box("t_roof_slate", (cx, y + s * (ua + ub) / 2, (za + zb) / 2), (w, L, 0.11), rot=(-s * a, 0, 0))
                for q in range(int(w / 0.5) + 1):
                    xx = cx - w / 2 + 0.05 + q * 0.5
                    m.beam("t_roof_slate", (xx, y + s * ua, za + 0.06), (xx, y + s * ub, zb + 0.06), 0.08)
            m.box("t_beam_dark", (cx, y + s * dep * 0.55, zz + 0.12), (w - 0.5, 0.12, 0.16))
        m.box("t_beam_dark", (cx, y, zz + 0.2), (w - 0.6, dep * 1.2, 0.14))
        m.cyl("t_roof_slate", (cx - w / 2 - 0.05, y, zz + rise + 0.07), 0.14, w + 0.1, sides=10, rot=RY(90))
        for s in (-1, 1):
            m.beam("t_roof_slate", (cx + s * (w / 2 - 0.25), y, zz + rise + 0.1), (cx + s * (w / 2 + 0.3), y, zz + rise + 0.42), 0.16)
    for x, big in ((-2.6, True), (2.6, True), (-4.7, False), (4.7, False)):
        paper_lantern(m, x, y, 4.8 if big else 3.9, r=0.42 if big else 0.3, h=0.95 if big else 0.66, red=big, drop=0.12, sides=16)


def _crock(m, x, y, z, r, h, mat="g_clay", lid=True):
    m.cyl(mat, (x, y, z), r * 0.7, h * 0.55, sides=10, r1=r, cap=False)
    m.cyl(mat, (x, y, z + h * 0.55), r, h * 0.35, sides=10, r1=r * 0.62)
    if lid:
        m.cyl("t_wood", (x, y, z + h * 0.9), r * 0.66, h * 0.08, sides=10)


def lantern_shop(m, sx, y0, y1, word, theme, seed, wall="t_plaster_ochre", He=6.3):
    """One old timber-and-plaster shop on side sx of the lane, from y0 to y1: a room 9 m deep behind an open middle
    bay with lattice shopfronts, an eave of tiles over the pavement, a lit upper floor and a tiled roof. The back half
    is the house behind it. The keeper stands behind the counter."""
    U0, UR, UB = 7.0, 16.0, 26.6                                          # front, back wall of the room, back of the house
    F, CE = 0.16, 3.35
    L, cy = y1 - y0, (y0 + y1) / 2
    X = lambda u: sx * u
    def bx(mat, u0, u1, ya, yb, za, zb):
        m.box(mat, (X((u0 + u1) / 2), (ya + yb) / 2, (za + zb) / 2), (abs(u1 - u0), yb - ya, zb - za))
    bx("t_stone", U0 - 0.3, UB + 0.15, y0, y1, 0.0, F - 0.02)
    bx("t_wood", U0 - 0.05, UR, y0 + 0.1, y1 - 0.1, F - 0.02, F)
    bx("t_stone", U0 - 0.75, U0 - 0.3, cy - 1.6, cy + 1.6, 0.0, 0.08)       # a doorstep
    for yy in (y0 + 0.09, y1 - 0.09):                                      # side walls
        bx(wall, U0 + 0.05, UR, yy - 0.09, yy + 0.09, F, CE)
    bx(wall, UR, UR + 0.2, y0, y1, F, CE)
    bx("t_wood", U0, UR + 0.2, y0, y1, CE, CE + 0.14)                       # ceiling boards under the upper floor
    for k in range(4):
        u = U0 + 1.4 + k * 2.2
        bx("t_beam_dark", u - 0.09, u + 0.09, y0 + 0.18, y1 - 0.18, CE - 0.24, CE)
    # the front: corner and bay posts, a tie beam, low panelled walls with lattice above, the middle bay open
    bay = 1.55
    for yy in (y0 + 0.12, cy - bay, cy + bay, y1 - 0.12):
        bx("t_beam_dark", U0 - 0.12, U0 + 0.12, yy - 0.12, yy + 0.12, 0.0, CE + 0.2)
        bx("t_stone", U0 - 0.18, U0 + 0.18, yy - 0.18, yy + 0.18, 0.0, 0.24)
    bx("t_beam_dark", U0 - 0.14, U0 + 0.14, y0, y1, 2.62, 2.86)
    bx("t_beam_dark", U0 - 0.14, U0 + 0.14, y0, y1, CE, CE + 0.3)
    for ya, yb in ((y0 + 0.24, cy - bay - 0.12), (cy + bay + 0.12, y1 - 0.24)):
        bx("t_beam_dark", U0 - 0.06, U0 + 0.06, ya, yb, F, 0.95)
        n = 3
        for q in range(n):
            w = (yb - ya) / n
            bx("t_wood", U0 - 0.09, U0 - 0.05, ya + q * w + 0.09, ya + (q + 1) * w - 0.09, F + 0.14, 0.83)
        bx("t_beam_dark", U0 - 0.2, U0 + 0.12, ya, yb, 0.95, 1.02)
        lattice(m, X(U0), ya, yb, 1.07, 2.58, sx, nx=6, nz=4, lit=False)
        lattice(m, X(U0), ya, yb, 2.9, CE - 0.04, sx, nx=9, nz=1)
    lattice(m, X(U0), cy - bay + 0.16, cy + bay - 0.16, 2.9, CE - 0.04, sx, nx=9, nz=1)
    # tiled eave over the pavement, on brackets
    a = math.atan2(0.75, 1.75)
    m.box("t_roof_slate", (X(U0 - 0.75), cy, 3.72), (1.92, L - 0.04, 0.1), rot=(0, -sx * a, 0))
    for q in range(int(L / 0.5)):
        yy = y0 + 0.27 + q * 0.5
        m.beam("t_roof_slate", (X(U0 + 0.1), yy, 4.14), (X(U0 - 1.62), yy, 3.4), 0.085)
    for yy in (y0 + 0.14, cy - bay, cy + bay, y1 - 0.14):
        m.beam("t_beam_dark", (X(U0 - 0.1), yy, 2.75), (X(U0 - 1.25), yy, 3.4), 0.1)
    bx("t_beam_dark", U0 - 1.5, U0 - 1.38, y0 + 0.05, y1 - 0.05, 3.33, 3.45)
    # upper floor: plaster panels between timbers, lit lattice windows
    bx(wall, U0 + 0.1, UR + 0.2, y0, y1, CE + 0.14, He)
    for zz in (4.2, 5.75, He - 0.12):
        bx("t_beam_dark", U0 - 0.02, U0 + 0.1, y0, y1, zz - 0.08, zz + 0.08)
    for q in range(5):
        yy = y0 + 0.1 + (L - 0.2) * q / 4
        bx("t_beam_dark", U0 - 0.03, U0 + 0.1, yy - 0.09, yy + 0.09, CE + 0.3, He)
    for q in range(4):
        w = (L - 0.2) / 4
        ya = y0 + 0.1 + q * w
        if (q + seed) % 4 != 3:
            lattice(m, X(U0 + 0.08), ya + 0.35, ya + w - 0.35, 4.5, 5.5, sx, nx=4, nz=3)
        else:
            lattice(m, X(U0 + 0.08), ya + 0.35, ya + w - 0.35, 4.5, 5.5, sx, nx=4, nz=3, lit=False)
            bx("g_black", U0 + 0.092, U0 + 0.1, ya + 0.35, ya + w - 0.35, 4.5, 5.5)
    # the house behind: plaster over a brick base, timbers, a back door and small windows on the outer street
    bx(wall, UR + 0.2, UB, y0, y1, 0.96, He - 0.5)
    bx("t_brick_worn", UR + 0.2, UB + 0.06, y0, y1, 0.0, 1.0)
    for zz in (3.2, He - 0.62):
        bx("t_beam_dark", UB, UB + 0.08, y0, y1, zz - 0.09, zz + 0.09)
    for q in range(5):
        yy = y0 + 0.1 + (L - 0.2) * q / 4
        bx("t_beam_dark", UB, UB + 0.09, yy - 0.09, yy + 0.09, 1.0, He - 0.5)
    for q in range(4):
        w = (L - 0.2) / 4
        ya = y0 + 0.1 + q * w
        lattice(m, X(UB + 0.02), ya + 0.5, ya + w - 0.5, 3.8, 4.9, -sx, nx=3, nz=3)
        if q == (seed % 2) + 1:
            bx("t_wood_old", UB + 0.02, UB + 0.1, ya + w / 2 - 0.5, ya + w / 2 + 0.5, 0.1, 2.3)
            bx("t_beam_dark", UB + 0.02, UB + 0.13, ya + w / 2 - 0.6, ya + w / 2 + 0.6, 2.3, 2.44)
            m.cyl("g_gold", (X(UB + 0.12), ya + w / 2 + 0.36, 1.15), 0.035, 0.05, sides=8)
        else:
            lattice(m, X(UB + 0.02), ya + 0.55, ya + w - 0.55, 1.5, 2.6, -sx, nx=3, nz=3)
    ua, ub = sorted((X(U0 + 0.1), X(UR + 0.4)))
    tile_roof(m, ua, ub, y0, y1, He, 2.5, over=0.85)
    ua, ub = sorted((X(UR + 0.9), X(UB)))
    tile_roof(m, ua, ub, y0, y1, He - 0.5, 2.3, over=0.45)
    for yy in (y0, y1):                                                    # plaster gables with a king post
        for u0, u1, zb, rise in ((U0 + 0.1, UR + 0.4, He, 2.5), (UR + 0.9, UB, He - 0.5, 2.3)):
            hw, c = (u1 - u0) / 2, X((u0 + u1) / 2)
            m.prism(wall, [(c - hw, zb - 0.14), (c + hw, zb - 0.14), (c + hw * 0.62, zb + rise * 0.42 - 0.07), (c, zb + rise - 0.09),
                           (c - hw * 0.62, zb + rise * 0.42 - 0.07)], 'y', yy - 0.06, yy + 0.06)
            m.box("t_beam_dark", (c, yy, zb + rise / 2 - 0.1), (0.16, 0.2, rise - 0.2))
            m.box("t_beam_dark", (c, yy, zb - 0.05), (hw * 2, 0.2, 0.18))
    for yy, s in ((y0, -1), (y1, 1)):                                      # end walls on the street and the square
        if abs(yy) > 24 or abs(yy) < 6:
            bx("t_brick_worn", U0 + 0.1, UB, min(yy, yy + s * 0.07), max(yy, yy + s * 0.07), 0.0, 1.0)
            for zz, uu in ((1.05, UB), (CE + 0.1, UB), (4.2, UR + 0.4), (5.75, UR + 0.4)):
                m.box("t_beam_dark", (X((U0 + uu) / 2), yy + s * 0.04, zz), (uu - U0, 0.1, 0.17))
            for u in (U0 + 0.1, 9.3, 11.6, 13.9, UR + 0.3, 18.7, 21.3, 24.0, UB - 0.05):
                top = He if u < UR + 0.5 else He - 0.5
                m.box("t_beam_dark", (X(u), yy + s * 0.045, (1.0 + top) / 2), (0.18, 0.11, top - 1.0))
            for u, zb in ((10.45, 1.6), (12.75, 4.45), (10.45, 4.45), (20.0, 1.6), (22.65, 3.75), (20.0, 3.75)):
                m.box("t_litglass_window", (X(u), yy + s * 0.012, zb + 0.5), (1.3, 0.03, 1.0))
                for t in (-1, 1):
                    m.box("t_beam_dark", (X(u + t * 0.66), yy + s * 0.04, zb + 0.5), (0.09, 0.09, 1.1))
                    m.box("t_beam_dark", (X(u), yy + s * 0.04, zb + 0.5 + t * 0.5), (1.4, 0.09, 0.09))
                for t in range(1, 4):
                    m.box("t_beam_dark", (X(u - 0.65 + t * 0.325), yy + s * 0.035, zb + 0.5), (0.035, 0.05, 1.0))
                for t in (1, 2):
                    m.box("t_beam_dark", (X(u), yy + s * 0.035, zb + t / 3), (1.3, 0.05, 0.035))
            for q, u in enumerate((8.2, 17.4, 25.2)):                       # a lantern on a bracket here and there
                m.beam("t_beam_dark", (X(u), yy, 3.05), (X(u), yy + s * 0.62, 3.05), 0.07)
                paper_lantern(m, X(u), yy + s * 0.52, 3.0, r=0.24, h=0.56, red=q == 1, drop=0.05)
    # the shop's name on a board over the door, two lanterns by it and a row under the eave
    m.box("t_beam_dark", (X(U0 - 0.2), cy, 3.1), (0.07, 2.7, 0.42))
    for zz in (2.88, 3.32):
        m.box("g_gold", (X(U0 - 0.2), cy, zz), (0.09, 2.7, 0.03))
    text(m, word, X(U0 - 0.245), cy, 3.1, 0.24, "g_gold", depth=0.02, yaw=-sx * math.pi / 2)
    for q, yy in enumerate((y0 + 0.9, y0 + 2.2, cy - bay, cy + bay, y1 - 2.2, y1 - 0.9)):
        door_side = q in (2, 3)
        paper_lantern(m, X(U0 - 1.3), yy, 3.32, r=0.27 if door_side else 0.19, h=0.62 if door_side else 0.42, red=door_side, drop=0.05)
    # the room: a panelled counter with the keeper's space behind it, shelves, lanterns under the beams
    uc = 13.0
    bx("t_beam_dark", uc - 0.36, uc + 0.36, y0 + 1.9, y1 - 0.2, F, F + 0.98)
    n = 6
    for q in range(n):
        w = (L - 2.1) / n
        bx("t_wood", uc - 0.39, uc - 0.35, y0 + 1.9 + q * w + 0.1, y0 + 1.9 + (q + 1) * w - 0.1, F + 0.16, F + 0.84)
    bx("t_wood", uc - 0.46, uc + 0.42, y0 + 1.8, y1 - 0.2, F + 0.98, F + 1.04)
    T = F + 1.04
    for q in range(3):
        paper_lantern(m, X(9.0 + 0.6 * (q % 2)), y0 + 1.7 + q * (L - 3.4) / 2, CE - 0.24, r=0.26, h=0.56, drop=0.15)
    paper_lantern(m, X(14.3), cy, CE - 0.24, r=0.26, h=0.56, drop=0.1)
    runner(m, X(9.9), cy, F - 0.03, 2.2, 3.6, field=("t_red", "t_blue", "t_green")[seed % 3], motif=False)
    if theme != "books":                                                    # framed prints on the side walls
        for k, (u, yy, s) in enumerate(((9.0, y0 + 0.18, 1), (11.4, y0 + 0.18, 1), (9.0, y1 - 0.18, -1), (11.4, y1 - 0.18, -1))):
            painting(m, X(u), yy, 1.95, 0.9, 0.62, axis='x', sgn=s, seed=(seed + k) * 3)
    for wy, wd in ((y0 + 0.18, 1), (y1 - 0.18, -1)):                         # side walls: boards to waist height, a rail, posts
        bx("t_wood", U0 + 0.15, UR, min(wy, wy + wd * 0.025), max(wy, wy + wd * 0.025), F, F + 0.95)
        bx("t_beam_dark", U0 + 0.15, UR, min(wy, wy + wd * 0.06), max(wy, wy + wd * 0.06), F + 0.95, F + 1.03)
        for q in range(4):
            u = U0 + 1.4 + q * 2.2                                          # under each ceiling beam
            bx("t_beam_dark", u - 0.08, u + 0.08, min(wy, wy + wd * 0.05), max(wy, wy + wd * 0.05), F, CE - 0.24)
    if theme == "lanterns":                                                 # shelves and ceiling full of lanterns, frames
        for z in (0.7, 1.45, 2.2):
            bx("t_wood", UR - 0.55, UR - 0.05, y0 + 0.4, y1 - 0.4, F + z, F + z + 0.04)
            for q in range(9):
                paper_lantern(m, X(UR - 0.3), y0 + 0.9 + q * (L - 1.8) / 8, F + z + 0.62, r=0.19 + 0.03 * (q % 3), h=0.5 + 0.03 * (q % 2),
                              red=(q + int(z * 4)) % 3 == 0)
        for q in range(8):
            paper_lantern(m, X(8.2 + 1.35 * (q % 4)), (y0 + 0.9) if q < 4 else (y1 - 0.9), CE - 0.24, r=0.2 + 0.05 * (q % 3), h=0.46 + 0.1 * (q % 3), red=q % 3 == 1, drop=0.1 + 0.18 * (q % 2))
        table(m, X(9.2), y1 - 2.0, F, w=1.0, d=2.0, top="t_wood", legs="t_wood")       # the workbench: a bare frame, paper, paste
        for q in range(8):
            t = math.pi * 2 * q / 8
            for za, zb, ra, rb in ((0, 0.14, 0.12, 0.21), (0.14, 0.34, 0.21, 0.21), (0.34, 0.48, 0.21, 0.12)):
                m.beam("g_tan", (X(9.2) + ra * math.cos(t), y1 - 2.4 + ra * math.sin(t), F + 0.78 + za),
                       (X(9.2) + rb * math.cos(t), y1 - 2.4 + rb * math.sin(t), F + 0.78 + zb), 0.012)
        for q in range(4):
            m.cyl(("g_cream", "t_red", "g_orange", "g_cream")[q], (X(9.0 + q * 0.12), y1 - 1.75, F + 0.82), 0.04, 0.6, sides=10, rot=RXq(-90))
        _crock(m, X(9.5), y1 - 1.35, F + 0.77, 0.08, 0.14, "t_blue", lid=False)
        chair(m, X(8.25), y1 - 2.0, F, rot=sx * math.pi / 2)
        for q in range(3):
            paper_lantern(m, X(uc), y0 + 3.0 + q * 2.2, T + 0.44, r=0.17, h=0.42, red=q == 1)
    elif theme == "tea":
        shelves(m, X(UR - 0.3), cy, F, w=L - 1.0, h=2.4, axis='y', seed=seed, goods=False, mat="t_wood_old", n=4)
        for r_ in range(4):
            for q in range(15):
                _crock(m, X(UR - 0.32), y0 + 0.95 + q * (L - 1.9) / 14, F + 0.12 + r_ * 0.575, 0.12, 0.3 + 0.05 * ((q + r_) % 3),
                       ("g_clay", "t_green", "g_cream", "t_blue")[(q // 3 + r_) % 4])
        for k in range(4):                                                   # tables of four, a pot and cups on each
            tx, ty = 8.75 + 2.3 * (k % 2), (y0 + 1.7) if k < 2 else (y1 - 1.7)
            table(m, X(tx), ty, F, w=0.9, d=0.9, h=0.74, top="t_wood", legs="t_wood")
            for q in range(4):
                t = q * math.pi / 2
                chair(m, X(tx) + math.cos(t) * 0.78, ty + math.sin(t) * 0.78, F, rot=t - math.pi / 2)
            _crock(m, X(tx), ty, F + 0.755, 0.1, 0.17, "t_iron")
            for q in range(3):
                m.cyl("t_white", (X(tx) + 0.26 * math.cos(q * 2.1), ty + 0.26 * math.sin(q * 2.1), F + 0.755), 0.03, 0.06, sides=10, r1=0.042)
        for q in range(5):
            _crock(m, X(uc), y0 + 2.6 + q * 0.42, T, 0.11, 0.2, ("t_iron", "g_clay")[q % 2])
        m.cyl("t_steel", (X(uc), y1 - 1.6, T), 0.2, 0.42, sides=16)            # the hot water urn
        m.cyl("t_steel", (X(uc), y1 - 1.6, T + 0.42), 0.2, 0.09, sides=16, r1=0.05)
        m.cyl("g_gold", (X(uc - 0.24), y1 - 1.6, T + 0.08), 0.02, 0.08, sides=8)
    elif theme == "noodles":
        for q in range(6):                                                   # stools along the counter
            yy = y0 + 2.5 + q * 1.2
            m.cyl("t_wood", (X(12.05), yy, F + 0.62), 0.19, 0.05, sides=16)
            for t in range(4):
                v = math.pi / 4 + t * math.pi / 2
                m.beam("t_beam_dark", (X(12.05) + 0.17 * math.cos(v), yy + 0.17 * math.sin(v), F), (X(12.05) + 0.1 * math.cos(v), yy + 0.1 * math.sin(v), F + 0.62), 0.035)
            seat_at(X(12.05), yy, F + 0.67, sx, 0.0, 0.38, 0.38, 0.67, back=False)
            m.cyl(("t_white", "t_blue")[q % 2], (X(12.75), yy, T), 0.06, 0.09, sides=14, r1=0.13)      # bowls
            m.cyl("g_cream", (X(12.75), yy, T + 0.075), 0.112, 0.006, sides=14)
        bx("t_brick_worn", UR - 0.95, UR - 0.1, y0 + 2.4, y1 - 1.2, F, F + 0.85)      # the range, three pots on it
        bx("t_iron", UR - 0.97, UR - 0.08, y0 + 2.38, y1 - 1.18, F + 0.85, F + 0.89)
        for q in range(3):
            yy = y0 + 3.3 + q * 1.8
            m.cyl("t_steel", (X(UR - 0.52), yy, F + 0.89), 0.3, 0.4, sides=18)
            m.cyl("t_wood", (X(UR - 0.52), yy, F + 1.29), 0.31, 0.05, sides=18)
            m.box("g_ember", (X(UR - 0.955), yy, F + 0.32), (0.02, 0.34, 0.16))
        bx("t_iron", UR - 1.0, UR - 0.05, y0 + 2.4, y1 - 1.2, 2.55, 2.75)
        for q in range(9):                                                   # ladles and pans on a rail
            m.beam("t_steel", (X(UR - 0.1), y0 + 2.7 + q * 0.62, 2.2), (X(UR - 0.1), y0 + 2.7 + q * 0.62, 1.85), 0.018)
            m.cyl("t_steel", (X(UR - 0.12), y0 + 2.7 + q * 0.62, 1.78), 0.07, 0.06, sides=12)
        table(m, X(9.0), y1 - 1.9, F, w=1.0, d=1.8, top="t_wood", legs="t_wood")
        for t in (-1, 1):
            for q in (-0.5, 0.5):
                chair(m, X(9.0) + t * 0.82, y1 - 1.9 + q, F, rot=-t * math.pi / 2)
    elif theme == "books":
        for ax_, xx, yy, w in (('y', X(UR - 0.3), cy, L - 1.0), ('x', X(10.6), y0 + 0.45, 4.4), ('x', X(9.6), y1 - 0.45, 3.4)):
            shelves(m, xx, yy, F, w=w, h=2.5, axis=ax_, seed=seed + int(w), goods=True, mat="t_wood_old", n=6, plain=True)
        table(m, X(9.6), cy + 2.4, F, w=1.0, d=1.5, top="t_wood", legs="t_wood")
        chair(m, X(8.75), cy + 2.4, F, rot=sx * math.pi / 2, mat="g_leather")
        bankers_lamp(m, X(9.7), cy + 2.9, F + 0.77)
        for q in range(7):
            m.box(("g_leather", "t_red", "t_green", "t_blue")[q % 4], (X(uc), y0 + 2.7 + 0.5 * (q // 4) * 3 + 0.02 * q, T + 0.025 + 0.05 * (q % 4)), (0.3, 0.22, 0.045), rot=(0, 0, 0.1 * q))
    elif theme == "herbs":                                                  # a wall of small drawers, jars, scales
        bx("t_beam_dark", UR - 0.55, UR - 0.05, y0 + 0.3, y1 - 0.3, F, 2.75)
        ny = 14
        for r_ in range(6):
            for q in range(ny):
                w = (L - 0.8) / ny
                yy = y0 + 0.4 + (q + 0.5) * w
                m.box("t_wood", (X(UR - 0.565), yy, F + 0.22 + r_ * 0.29), (0.03, w - 0.05, 0.25))
                m.cyl("g_gold", (X(UR - 0.6), yy, F + 0.2 + r_ * 0.29), 0.022, 0.03, sides=8)
        for q in range(16):
            _crock(m, X(UR - 0.3), y0 + 0.7 + q * (L - 1.4) / 15, 2.75, 0.11, 0.3, ("t_blue", "t_white", "g_clay")[q % 3])
        for q in range(6):                                                   # bundles hung to dry
            for t in range(5):
                m.beam("g_leaf" if q % 2 else "g_tan", (X(10.0), y0 + 1.2 + q * 1.45, CE - 0.3),
                       (X(10.0) + 0.08 * math.cos(t * 1.26), y0 + 1.2 + q * 1.45 + 0.08 * math.sin(t * 1.26), CE - 0.72), 0.03)
        for q in range(4):                                                   # open sacks along the side wall
            xx = X(8.1 + q * 0.95)
            m.cyl("g_tan", (xx, y0 + 0.75, F), 0.3, 0.55, sides=14, r1=0.34)
            m.cyl(("g_orange", "g_leaf", "t_red", "g_cream")[q], (xx, y0 + 0.75, F + 0.5), 0.31, 0.08, sides=14, r1=0.16)
        m.cyl("g_gold", (X(uc), cy + 1.2, T), 0.1, 0.03, sides=14)
        m.cyl("g_gold", (X(uc), cy + 1.2, T + 0.03), 0.015, 0.42, sides=8)
        m.beam("g_gold", (X(uc), cy + 0.95, T + 0.42), (X(uc), cy + 1.45, T + 0.42), 0.02)
        for t in (-1, 1):
            m.cyl("g_gold", (X(uc), cy + 1.2 + t * 0.24, T + 0.14), 0.05, 0.03, sides=14, r1=0.1)
            m.beam("g_gold", (X(uc), cy + 1.2 + t * 0.24, T + 0.17), (X(uc), cy + 1.2 + t * 0.24, T + 0.42), 0.008)
        table(m, X(9.1), y1 - 1.7, F, w=1.0, d=1.9, top="t_wood", legs="t_wood")       # packing table: jars and paper twists
        for q in range(6):
            _crock(m, X(8.9 + 0.36 * (q % 2)), y1 - 2.4 + 0.27 * q, F + 0.765, 0.09, 0.22, ("t_white", "t_blue", "g_clay")[q % 3])
    elif theme == "pottery":
        for z in (0.35, 1.0, 1.65, 2.3):
            bx("t_wood", UR - 0.55, UR - 0.05, y0 + 0.4, y1 - 0.4, F + z, F + z + 0.04)
            for q in range(13):
                _crock(m, X(UR - 0.3), y0 + 0.8 + q * (L - 1.6) / 12, F + z + 0.04, 0.12 + 0.04 * ((q * 5 + int(z * 9)) % 3), 0.28 + 0.09 * ((q * 3) % 3),
                       ("g_clay", "t_blue", "g_cream", "t_green", "t_white")[(q + int(z * 7)) % 5], lid=q % 3 == 0)
        for q in range(8):
            _crock(m, X(8.2 + (q % 4) * 1.0), (y0 + 0.75) if q < 4 else (y1 - 0.75), F, 0.24 + 0.05 * (q % 3), 0.6 + 0.14 * (q % 3), ("g_clay", "t_blue", "g_leather", "g_clay")[q % 4], lid=False)
        for q in range(5):
            _crock(m, X(uc), y0 + 2.8 + q * 0.6, T, 0.11, 0.24, ("t_blue", "g_cream", "g_clay")[q % 3], lid=q % 2 == 0)
        for k in range(2):                                                   # sets laid out on two tables
            tx, ty = 9.4, (y0 + 2.2) if k == 0 else (y1 - 2.2)
            table(m, X(tx), ty, F, w=1.6, d=0.9, top="t_wood", legs="t_wood")
            for q in range(5):
                m.cyl(("t_blue", "g_cream", "g_clay")[(q + k) % 3], (X(tx - 0.6 + q * 0.3), ty + 0.2, F + 0.765), 0.06, 0.07, sides=14, r1=0.12)
            for q in range(3):
                _crock(m, X(tx - 0.45 + q * 0.45), ty - 0.2, F + 0.765, 0.11, 0.24 + 0.05 * q, ("g_cream", "g_clay", "t_blue")[(q + k) % 3], lid=q == 1)
    elif theme == "sweets":                                                 # trays of buns and glass jars
        shelves(m, X(UR - 0.3), cy, F, w=L - 1.0, h=2.4, axis='y', seed=seed, goods=False, mat="t_wood_old", n=4)
        for r_ in range(4):
            for q in range(17):
                yy = y0 + 0.9 + q * (L - 1.8) / 16
                if r_ % 2:
                    m.cyl(("t_red", "g_orange", "g_cream", "t_green")[(q + r_) % 4], (X(UR - 0.32), yy, F + 0.12 + r_ * 0.575), 0.09, 0.2, sides=12)
                    m.cyl("g_gold", (X(UR - 0.32), yy, F + 0.32 + r_ * 0.575), 0.092, 0.03, sides=12)
                else:
                    m.cyl("g_tan", (X(UR - 0.32), yy, F + 0.12 + r_ * 0.575), 0.12, 0.08, sides=12, r1=0.06)
        for q in range(4):
            yy = y0 + 2.8 + q * 1.35
            m.box("t_wood_old", (X(uc), yy, T + 0.02), (0.56, 1.0, 0.04))
            for t in range(10):
                m.cyl(("g_tan", "g_cream", "g_orange", "g_tan")[q], (X(uc - 0.14 + 0.28 * (t % 2)), yy - 0.38 + (t // 2) * 0.19, T + 0.04), 0.075, 0.06, sides=10, r1=0.04)
        for q in range(2):
            _crock(m, X(8.2 + q), y0 + 0.75, F, 0.26, 0.7, "g_clay")
        for k in range(2):                                                   # two small tables to eat at
            tx, ty = 8.9 + 2.2 * k, y1 - 1.5
            table(m, X(tx), ty, F, w=0.8, d=0.8, h=0.74, top="t_wood", legs="t_wood")
            for t in (-1, 1):
                chair(m, X(tx), ty + t * 0.74, F, rot=math.pi if t < 0 else 0.0)
            m.cyl("t_white", (X(tx), ty, F + 0.755), 0.13, 0.02, sides=16)
            for t in range(3):
                m.cyl("g_cream", (X(tx) + 0.06 * math.cos(t * 2.1), ty + 0.06 * math.sin(t * 2.1), F + 0.775), 0.05, 0.05, sides=10, r1=0.028)
    else:                                                                    # candles
        for z in (0.35, 1.0, 1.65, 2.3):
            bx("t_wood", UR - 0.55, UR - 0.05, y0 + 0.4, y1 - 0.4, F + z, F + z + 0.04)
            for q in range(24):
                h_ = 0.14 + 0.07 * ((q * 7 + int(z * 5)) % 4)
                m.cyl(("g_cream", "t_red", "g_cream", "g_orange", "t_blue")[(q // 3 + int(z * 6)) % 5], (X(UR - 0.3), y0 + 0.7 + q * (L - 1.4) / 23, F + z + 0.04), 0.045 + 0.015 * (q % 3), h_, sides=7)
        for q in range(9):                                                   # dipped tapers hung in pairs on a rack
            for t in range(2):
                m.cyl("g_cream", (X(9.0 + t * 0.5), y0 + 0.6 + 0.0 + q * 0.16, 1.55), 0.02, 0.42, sides=8, r1=0.012)
        for t in range(2):
            m.beam("t_wood", (X(9.0 + t * 0.5), y0 + 0.4, 2.0), (X(9.0 + t * 0.5), y0 + 2.1, 2.0), 0.035)
            for yy in (y0 + 0.42, y0 + 2.08):
                m.beam("t_wood", (X(9.0 + t * 0.5), yy, F), (X(9.0 + t * 0.5), yy, 2.0), 0.05)
        table(m, X(9.2), y1 - 2.0, F, w=1.0, d=2.0, top="t_wood", legs="t_wood")       # a table of candles in brass sticks
        for q in range(12):
            xx, yy, h_ = X(8.95 + 0.25 * (q % 3)), y1 - 2.75 + 0.5 * (q // 3), 0.16 + 0.07 * ((q * 5) % 4)
            m.cyl("g_gold", (xx, yy, F + 0.765), 0.055, 0.03, sides=10, r1=0.02)
            m.cyl(("g_cream", "t_red", "g_cream", "g_orange")[(q // 3 + q) % 4], (xx, yy, F + 0.795), 0.022, h_, sides=8)
        for q in range(7):
            h_ = 0.12 + 0.05 * (q % 3)
            m.cyl("g_cream", (X(uc), y0 + 2.8 + q * 0.5, T), 0.045, h_, sides=10)
            m.cyl("t_litglass_paper", (X(uc), y0 + 2.8 + q * 0.5, T + h_), 0.014, 0.05, sides=6, r1=0.002)
    LANTERN_DOORS.append((sx, cy))


def lantern_stall(m, x, y, z, rot_s, seed):
    """A market stall 2.4 m wide: posts, a striped canvas roof, a trestle counter with goods and lanterns on its rail."""
    for u in (-1.15, 1.15):
        for v in (-0.7, 0.7):
            m.box("t_beam_dark", (x + u, y + v, z + 1.2), (0.08, 0.08, 2.4 - 0.2 * (v * rot_s < 0)))
    for k in range(6):
        cx = x - 1.35 + 0.45 * k + 0.225
        for s in (-1, 1):
            m.box(("t_red", "t_canvas")[k % 2] if seed % 2 else ("t_green", "t_canvas")[k % 2], (cx, y + s * 0.5, z + 2.5), (0.45, 1.12, 0.03), rot=(-s * 0.42, 0, 0))
    m.box("t_wood", (x, y - rot_s * 0.35, z + 0.86), (2.4, 0.75, 0.05))
    m.box("t_wood_old", (x, y - rot_s * 0.7, z + 0.55), (2.3, 0.03, 0.56))
    for u in (-1.0, 1.0):
        m.box("t_beam_dark", (x + u, y - rot_s * 0.35, z + 0.42), (0.07, 0.6, 0.84))
    for q in range(10):
        gx, gy = x - 0.98 + 0.435 * (q % 5), y - rot_s * (0.2 if q < 5 else 0.52)
        if seed == 0:
            for t in range(5):
                m.cyl(("g_orange", "t_red", "g_leaf")[q % 3], (gx + 0.07 * math.cos(t * 1.26), gy + 0.07 * math.sin(t * 1.26), z + 0.89), 0.05, 0.08, sides=8, r1=0.03)
        elif seed == 1:
            _crock(m, gx, gy, z + 0.885, 0.1, 0.2, ("t_blue", "g_clay", "g_cream")[q % 3])
        elif seed == 2:
            m.box(("t_weave_red", "t_weave_blue", "t_weave_green")[q % 3], (gx, gy, z + 0.95), (0.36, 0.26, 0.13))
        else:
            paper_lantern(m, gx, gy, z + 1.2, r=0.1, h=0.3, red=q % 2 == 0)
    for u in (-0.8, 0.0, 0.8):
        paper_lantern(m, x + u, y - rot_s * 0.72, z + 2.2, r=0.15, h=0.34, red=u == 0.0)


@landmark("LmLanternGate", "Lantern District")
def lantern_district(m):
    quick_mesh(m)
    del LANTERN_DOORS[:]
    E = 27.4
    m.box("c_pave", (0, 0, 0.02), (2 * E, 2 * E, 0.04))                     # flagged ground, the cobbled lane down the middle
    m.box("t_cobble", (0, 0, 0.05), (9.4, 2 * E, 0.06))
    m.box("t_cobble", (0, 0, 0.049), (2 * E, 9.6, 0.06))
    for s in (-1, 1):
        for ya, yb in ((-E, -4.9), (4.9, E)):                                # gutters of dressed stone along the lane
            m.box("t_stone", (s * 4.75, (ya + yb) / 2, 0.055), (0.34, yb - ya, 0.09))
    shops = [(-1, -25.0, -15.0, "LANTERN MAKER", "lanterns", "t_plaster_ochre", 6.3), (-1, -15.0, -5.0, "TEA HOUSE", "tea", "t_plaster", 6.8),
             (1, -25.0, -15.0, "NOODLES", "noodles", "t_plaster", 6.7), (1, -15.0, -5.0, "BOOKS AND PRINTS", "books", "t_plaster_ochre", 6.2),
             (-1, 5.0, 15.0, "HERBS AND SPICE", "herbs", "t_plaster_ochre", 6.2), (-1, 15.0, 25.0, "POTTERY", "pottery", "t_plaster", 6.7),
             (1, 5.0, 15.0, "SWEETS AND BUNS", "sweets", "t_plaster", 6.8), (1, 15.0, 25.0, "CANDLES", "candles", "t_plaster_ochre", 6.3)]
    for k, (sx, ya, yb, word, theme, wall, He) in enumerate(shops):
        lantern_shop(m, sx, ya + 0.02, yb - 0.02, word, theme, 700 + k, wall, He)
        shop_point("Lantern District " + {"lanterns": "Lanterns", "tea": "Tea House", "noodles": "Noodles", "books": "Books", "herbs": "Herbs",
                                          "pottery": "Pottery", "sweets": "Sweets", "candles": "Candles"}[theme],
                   sx * 11.5, (ya + yb) / 2, 0.16, 4.4, 4.8)                 # the room, front to back (B1595)
    lantern_gate(m, -26.2, -1)
    lantern_gate(m, 26.2, 1)
    for k, y in enumerate((-23.0, -19.5, -16.0, -12.5, -9.0, -5.6, 5.6, 9.0, 12.5, 16.0, 19.5, 23.0)):   # strings over the lane, eave to eave
        lantern_string(m, -5.55, y - 0.5 * (-1) ** k, 5.15, 5.55, y + 0.5 * (-1) ** k, 5.15, 6, sag=0.7, seed=k)
        for s in (-1, 1):                                                    # iron hooks on the fronts
            yy = y + s * 0.5 * (-1) ** k
            m.beam("t_iron", (s * 7.05, yy, 5.3), (s * 5.5, yy, 5.15), 0.035)
    for s in (-1, 1):
        for y in (-15.0, -5.6, 5.6, 15.0):                                    # between the shops, clear of every door
            lantern_post(m, s * 5.0, y, 0.08, s)
    # the square: a lantern tree, an old mast on a stepped stone base with rings of lanterns
    for k in range(3):
        m.cyl("t_stone", (0, 0, 0.08 + 0.16 * k), 1.7 - 0.38 * k, 0.16, sides=8)
    m.cyl("t_beam_dark", (0, 0, 0.56), 0.2, 8.2, sides=14, r1=0.11)
    for zz in (0.7, 3.6, 5.2, 6.6, 7.8):
        m.cyl("t_iron", (0, 0, zz), 0.215 - 0.011 * zz, 0.1, sides=14)
    for r, z, n, lr in ((2.3, 5.2, 10, 0.27), (1.65, 6.6, 8, 0.24), (1.0, 7.8, 6, 0.2)):
        for k in range(n):
            a, b = 2 * math.pi * k / n, 2 * math.pi * (k + 1) / n
            m.beam("t_beam_dark", (r * math.cos(a), r * math.sin(a), z), (r * math.cos(b), r * math.sin(b), z), 0.06)
            if k % 2 == 0:
                m.beam("t_beam_dark", (0, 0, z), (r * math.cos(a), r * math.sin(a), z), 0.07)
                m.beam("g_black", (0, 0, z + 1.0), (r * math.cos(a), r * math.sin(a), z), 0.014)
            paper_lantern(m, r * math.cos(a), r * math.sin(a), z - 0.03, r=lr, h=lr * 2.2, red=k % 2 == 1, drop=0.1)
    paper_lantern(m, 0, 0, 9.75, r=0.42, h=1.0, red=True, sides=16)
    for k in range(4):                                                       # strings from the tree to the corner shops
        sx, sy = (-1, 1)[k % 2], (-1, 1)[k // 2]
        lantern_string(m, sx * 0.15, sy * 0.15, 7.7, sx * 6.9, sy * 5.3, 5.2, 5, sag=0.6, seed=k)
    # west court: a stone pond with floating lanterns, garden lanterns and benches
    px, pw, pd = -17.0, 11.0, 5.0
    for s in (-1, 1):
        m.box("t_stone", (px, s * (pd / 2 + 0.2), 0.32), (pw + 0.8, 0.4, 0.5))
        m.box("t_stone", (px + s * (pw / 2 + 0.2), 0, 0.32), (0.4, pd, 0.5))
    m.box("g_black", (px, 0, 0.1), (pw, pd, 0.03))
    m.box("t_water", (px, 0, 0.42), (pw, pd, 0.03))
    for k in range(11):
        fx, fy = px - 4.5 + 0.9 * k, 1.6 * math.sin(k * 2.4)
        m.box("t_wood", (fx, fy, 0.45), (0.36, 0.36, 0.04), rot=(0, 0, k * 0.5))
        m.box("t_litglass_paper" if k % 3 else "t_litglass_lantern", (fx, fy, 0.6), (0.24, 0.24, 0.26), rot=(0, 0, k * 0.5))
        for zz in (0.49, 0.73):
            m.box("t_wood_old", (fx, fy, zz), (0.27, 0.27, 0.025), rot=(0, 0, k * 0.5))
    for k in range(9):
        m.cyl("g_leaf", (px - 4.6 + 1.15 * k, 1.9 * math.cos(k * 1.9), 0.437), 0.2 + 0.04 * (k % 3), 0.012, sides=12)
    for x_ in (px - pw / 2 - 1.2, px + pw / 2 + 1.2):
        for s in (-1, 1):
            stone_lantern(m, x_, s * 3.4, 0.08, 1.15)
    benches(m, px - 2.6, -3.75, 0.08, 3, gap=2.6)
    benches(m, px - 2.6, 3.75, 0.08, 3, gap=2.6)
    # east court: four stalls round a clear middle, with strings over them
    for k, (x_, y_, s) in enumerate(((13.0, -3.2, -1), (18.5, -3.2, -1), (13.0, 3.2, 1), (18.5, 3.2, 1))):
        lantern_stall(m, x_, y_, 0.08, s, k)
    benches(m, 24.3, 0.0, 0.08, 1, axis='y')
    for k, x_ in enumerate((9.6, 15.7, 21.8)):
        lantern_string(m, x_, -4.7, 4.6, x_, 4.7, 4.6, 5, sag=0.5, seed=k)
    for k, x_ in enumerate((-9.6, -13.5, -20.5, -24.4)):
        lantern_string(m, x_, -4.7, 4.6, x_, 4.7, 4.6, 5, sag=0.5, seed=k)
    LAMPS["LmLanternGate"] = [(0.0, -20.0, 4.2), (0.0, -9.5, 4.2), (0.0, 0.0, 4.6), (0.0, 9.5, 4.2), (0.0, 20.0, 4.2), (-17.0, 0.0, 3.6), (15.7, 0.0, 3.6)] \
        + [(sx * 10.6, (ya + yb) / 2, 2.6) for sx, ya, yb, *_ in shops]
    LAMPS["LmLanternGate"] += [(0.0, -28.6, 4.4), (0.0, 28.6, 4.4)]          # the names on the gates
    LAMPS["LmLanternGate:floor"] = 0.08
    for x_, y_ in [(0.0, y_) for y_ in (-31.5, -20.5, -10.0, 0.0, 10.0, 20.5, 31.5)] + [(-14.0, 0.0), (-24.5, 0.0), (13.0, 0.0), (23.5, 0.0)]:
        night_lamp(x_, y_, 0.04, 4.2, halo=False)                          # the strings of lanterns light the lane and the courts
    LAMPS["LmLanternGate:power"] = (3.0, 13.0)                              # many small lamps, not one hall's
    return 2 * E, 2 * E, 10.0


def sweep(m, mat, path, sides=10):
    """A smooth body along a path of (point, half width across x, half height the other way): birds, necks and flippers
    (B1545). The ends close to a point."""
    ends = [(Vector(p), rx, rz) for p, rx, rz in path]
    path = [ends[0]]
    for k in range(1, len(ends) - 2):                                  # curve through the points (Catmull-Rom), not straight between
        q = [(*p, rx, rz) for p, rx, rz in (ends[k - 1], ends[k], ends[k + 1], ends[k + 2])]
        for t in (0.0, 0.5):
            c = [0.5 * (2 * b + (c_ - a) * t + (2 * a - 5 * b + 4 * c_ - d) * t * t + (3 * b - a - 3 * c_ + d) * t ** 3) for a, b, c_, d in zip(*q)]
            path.append((Vector(c[:3]), max(c[3], 0.001), max(c[4], 0.001)))
    path += [ends[-2], ends[-1]]
    if ends[1][1] > 0.03:                                              # round the blunt ends off instead of a cone
        path.insert(1, (ends[0][0].lerp(ends[1][0], 0.3), ends[1][1] * 0.68, ends[1][2] * 0.68))
    if ends[-2][1] > 0.03:
        path.insert(-1, (ends[-1][0].lerp(ends[-2][0], 0.3), ends[-2][1] * 0.68, ends[-2][2] * 0.68))
    P = [p for p, _, _ in path]
    loops = []
    for k, (p, rx, rz) in enumerate(path):
        d = (P[min(k + 1, len(P) - 1)] - P[max(k - 1, 0)]).normalized()
        u = Vector((1, 0, 0)) - d * d.x
        u = u.normalized() if u.length > 0.05 else Vector((0, 1, 0))
        v = d.cross(u)
        if k in (0, len(P) - 1):
            loops.append([m.bm.verts.new(P[k])])
        else:
            loops.append([m.bm.verts.new(P[k] + u * (rx * math.cos(2 * math.pi * i / sides)) + v * (rz * math.sin(2 * math.pi * i / sides)))
                          for i in range(sides)])
    slot = m.slot(mat)
    for a, b in zip(loops, loops[1:]):
        for i in range(sides):
            j = (i + 1) % sides
            q = [a[0], b[j], b[i]] if len(a) == 1 else [a[i], a[j], b[0]] if len(b) == 1 else [a[i], a[j], b[j], b[i]]
            f = m.bm.faces.new(q)
            f.material_index = slot
            f.smooth = True


def penguin(m):
    """A king penguin 0.85 m tall, facing -y, its feet at the origin (B1545)."""
    sweep(m, "b_slate", [((0, 0.03, 0.02), 0, 0), ((0, 0.03, 0.06), 0.10, 0.09), ((0, 0.01, 0.2), 0.145, 0.13), ((0, 0, 0.34), 0.155, 0.14),
                         ((0, 0.0, 0.48), 0.135, 0.12), ((0, 0.005, 0.6), 0.085, 0.08), ((0, 0.0, 0.67), 0.062, 0.064),
                         ((0, -0.01, 0.74), 0.066, 0.076), ((0, -0.015, 0.8), 0.05, 0.058), ((0, -0.015, 0.835), 0, 0)], 14)
    sweep(m, "b_feather", [((0, -0.02, 0.03), 0, 0), ((0, -0.035, 0.08), 0.085, 0.075), ((0, -0.05, 0.2), 0.122, 0.105), ((0, -0.05, 0.34), 0.13, 0.112),
                           ((0, -0.045, 0.46), 0.11, 0.095), ((0, -0.03, 0.56), 0.066, 0.066), ((0, -0.03, 0.62), 0, 0)], 12)
    sweep(m, "b_macaw_gold", [((0, -0.05, 0.5), 0, 0), ((0, -0.047, 0.545), 0.055, 0.045), ((0, -0.04, 0.59), 0.05, 0.043), ((0, -0.03, 0.64), 0, 0)], 10)
    for s in (-1, 1):
        sweep(m, "b_macaw_gold", [((s * 0.045, 0.0, 0.655), 0, 0), ((s * 0.052, -0.005, 0.69), 0.016, 0.026), ((s * 0.054, -0.005, 0.735), 0.017, 0.03),
                                  ((s * 0.05, -0.005, 0.77), 0, 0)], 8)                               # the gold ear patches
        sweep(m, "b_slate", [((s * 0.125, 0.0, 0.53), 0, 0), ((s * 0.155, 0.0, 0.48), 0.018, 0.05), ((s * 0.185, 0.005, 0.36), 0.016, 0.055),
                             ((s * 0.205, 0.015, 0.26), 0.011, 0.04), ((s * 0.215, 0.025, 0.2), 0, 0)], 8)   # flippers
        m.box("g_black", (s * 0.06, -0.045, 0.022), (0.075, 0.15, 0.032))                              # feet
        m.cyl("g_black", (s * 0.056, -0.045, 0.755), 0.008, 0.012, sides=6, rot=RY(90) @ Matrix.Translation((0, 0, -0.006)))
    sweep(m, "g_black", [((0, -0.06, 0.755), 0, 0), ((0, -0.075, 0.752), 0.017, 0.019), ((0, -0.13, 0.735), 0.01, 0.011), ((0, -0.185, 0.71), 0, 0)], 8)
    m.beam("b_macaw_gold", (0, -0.085, 0.737), (0, -0.155, 0.717), 0.014, 0.006)
    sweep(m, "b_slate", [((0, 0.09, 0.1), 0, 0), ((0, 0.13, 0.07), 0.04, 0.02), ((0, 0.19, 0.03), 0, 0)], 6)      # tail


def flamingo_body(m, feed=False):
    """A flamingo's body and long legs, facing -y, its feet at the origin; the neck is its own part (B1545)."""
    sweep(m, "b_flamingo", [((0, -0.21, 0.88), 0, 0), ((0, -0.17, 0.87), 0.065, 0.07), ((0, -0.08, 0.85), 0.115, 0.12), ((0, 0.03, 0.845), 0.125, 0.125),
                            ((0, 0.14, 0.84), 0.1, 0.095), ((0, 0.24, 0.815), 0.05, 0.05), ((0, 0.33, 0.77), 0, 0)], 14)
    for s in (-1, 1):
        sweep(m, "b_flamingo_deep", [((s * 0.075, -0.14, 0.9), 0, 0), ((s * 0.105, -0.06, 0.885), 0.03, 0.075), ((s * 0.115, 0.06, 0.86), 0.03, 0.085),
                                     ((s * 0.085, 0.18, 0.835), 0.028, 0.055), ((s * 0.045, 0.31, 0.79), 0, 0)], 10)       # folded wings
        sweep(m, "g_black", [((s * 0.075, 0.16, 0.81), 0, 0), ((s * 0.06, 0.25, 0.795), 0.016, 0.026), ((s * 0.03, 0.36, 0.755), 0, 0)], 6)
    legs = ((-0.05, None), (0.05, None if feed else "up"))
    for x, up in legs:
        if up:                                                                                          # one leg tucked up
            sweep(m, "b_flamingo_deep", [((x, 0.02, 0.77), 0, 0), ((x, 0.01, 0.73), 0.014, 0.014), ((x, -0.09, 0.6), 0.013, 0.013), ((x, -0.1, 0.58), 0, 0)], 7)
            sweep(m, "b_flamingo_deep", [((x, -0.1, 0.59), 0, 0), ((x, -0.08, 0.6), 0.012, 0.012), ((x, 0.12, 0.68), 0.011, 0.011), ((x, 0.14, 0.69), 0, 0)], 7)
        else:
            sweep(m, "b_flamingo_deep", [((x, 0.03, 0.78), 0, 0), ((x, 0.03, 0.74), 0.017, 0.017), ((x, 0.045, 0.44), 0.012, 0.012), ((x, 0.047, 0.41), 0.018, 0.018),
                                         ((x, 0.045, 0.38), 0.012, 0.012), ((x, 0.02, 0.03), 0.011, 0.011), ((x, 0.02, 0.0), 0, 0)], 7)
            for a in (-0.45, 0, 0.45):
                m.beam("b_flamingo_deep", (x, 0.02, 0.012), (x + math.sin(a) * 0.09, 0.02 - math.cos(a) * 0.09, 0.008), 0.014, 0.01)


def flamingo_neck(m, feed=False):
    """The neck and head, its root at the origin (it joins the body at y -0.17, z 0.88)."""
    if feed:                                                                       # reaching down to sift the shallows
        c = [(0.03, -0.01), (-0.06, 0.02), (-0.15, 0.0), (-0.2, -0.12), (-0.19, -0.28), (-0.17, -0.44), (-0.19, -0.58), (-0.235, -0.665)]
        head, tip, side = (-0.245, -0.7), (-0.2, -0.79), 1
    else:
        c = [(0.03, -0.01), (-0.06, 0.03), (-0.13, 0.12), (-0.12, 0.24), (-0.05, 0.34), (-0.015, 0.45), (-0.04, 0.55), (-0.095, 0.585)]
        head, tip, side = (-0.125, 0.583), (-0.225, 0.525), -1
    n = len(c)
    sweep(m, "b_flamingo", [((0, y, z), 0 if k in (0, n - 1) else 0.045 - 0.0045 * k, 0 if k in (0, n - 1) else 0.045 - 0.0045 * k)
                            for k, (y, z) in enumerate(c)], 10)
    H, T = Vector((0, *head)), Vector((0, *tip))
    d = (T - H).normalized()
    sweep(m, "b_flamingo", [(H - d * 0.055, 0, 0), (H - d * 0.03, 0.026, 0.028), (H, 0.031, 0.034), (H + d * 0.03, 0.022, 0.024), (H + d * 0.05, 0, 0)], 10)
    bend = Vector((0, d.z, -d.y)) * (0.022 * side)
    sweep(m, "b_feather", [(H + d * 0.025, 0, 0), (H + d * 0.035, 0.019, 0.021), (H + d * 0.075 + bend * 0.3, 0.015, 0.018), (H + d * 0.085 + bend * 0.3, 0, 0)], 8)
    sweep(m, "g_black", [(H + d * 0.07 + bend * 0.3, 0, 0), (H + d * 0.078 + bend * 0.3, 0.015, 0.018), (T, 0.009, 0.01), (T + d * 0.012 - bend, 0, 0)], 8)
    for s in (-1, 1):
        ball(m, "b_macaw_gold", s * 0.027, H.y, H.z + 0.006, 0.007, sides=6)


MACAW = {"Red": ("b_macaw_red", "b_macaw_gold", "b_macaw_blue"), "Blue": ("b_macaw_blue", "b_macaw_gold", "b_macaw_blue")}


def macaw(m, color, fly=False):
    """A macaw facing -y: perched upright with its claws at the origin, or stretched out in flight about the origin with
    its wings left off (they are their own part) (B1545)."""
    main_, mid, tip = MACAW[color]
    belly = main_ if color == "Red" else "b_macaw_gold"
    def at(u, w):                                                                   # u along the body from the claws, w out to the front
        return Vector((0, -u, -w)) if fly else Vector((0, -0.02 - u * 0.34 - w * 0.94, 0.05 + u * 0.94 - w * 0.34))
    o = -0.12 if fly else 0.0
    sweep(m, main_, [(at(-0.04 + o, 0), 0, 0), (at(0.0 + o, 0), 0.05, 0.05), (at(0.09 + o, 0.012), 0.075, 0.08), (at(0.2 + o, 0.01), 0.078, 0.078), (at(0.29 + o, 0), 0.055, 0.056),
                     (at(0.34 + o, 0.005), 0.054, 0.06), (at(0.4 + o, 0.012), 0.046, 0.052), (at(0.435 + o, 0.01), 0, 0)], 12)
    sweep(m, belly, [(at(0.02 + o, 0.035), 0, 0), (at(0.09 + o, 0.045), 0.055, 0.054), (at(0.2 + o, 0.042), 0.058, 0.052), (at(0.28 + o, 0.028), 0.036, 0.036), (at(0.32 + o, 0.02), 0, 0)], 10)
    for q, (mat, wid, ln) in enumerate(((tip, 0.03, 0.42), (main_, 0.022, 0.5), (tip, 0.012, 0.56))):                        # the long tail
        sweep(m, mat, [(at(0.02 + o, -0.02), 0, 0), (at(-0.08 + o, -0.025 - 0.004 * q), wid * 1.1, 0.012), (at(-ln * 0.7 + o, -0.03 - 0.004 * q), wid, 0.008), (at(-ln + o, -0.03 - 0.004 * q), 0, 0)], 8)
    for s in (-1, 1):
        f = at(0.37 + o, 0.03)
        sweep(m, "b_feather", [(f + Vector((s * 0.034, 0, 0)) + (at(-0.03, 0) - at(0, 0)), 0, 0), (f + Vector((s * 0.037, 0, 0)), 0.013, 0.027),
                               (f + Vector((s * 0.034, 0, 0)) + (at(0.03, 0) - at(0, 0)), 0, 0)], 8)                             # bare white cheeks
        e = at(0.385 + o, 0.028)
        ball(m, "g_black", s * 0.049, e.y, e.z, 0.007, sides=6)
        if not fly:
            for mat, a, b, w in ((main_, 0.27, 0.1, 0.05), (mid, 0.17, 0.02, 0.046), (tip, 0.1, -0.17, 0.038)):                # folded wings
                p, q = at(a, 0.0), at(b, -0.02)
                sweep(m, mat, [(p + Vector((s * 0.06, 0, 0)), 0, 0), (p.lerp(q, 0.3) + Vector((s * 0.076, 0, 0)), 0.02, w), (p.lerp(q, 0.7) + Vector((s * 0.068, 0, 0)), 0.018, w * 0.85),
                               (q + Vector((s * 0.045, 0, 0)), 0, 0)], 8)
            m.beam("g_black", (s * 0.03, -0.03, 0.075), (s * 0.03, -0.015, 0.0), 0.018)
            m.box("g_black", (s * 0.03, -0.02, 0.008), (0.03, 0.075, 0.016))
    b0 = at(0.385 + o, 0.05)
    out_, down = at(0, 1) - at(0, 0), at(-1, 0) - at(0, 0)
    if fly:
        out_, down = Vector((0, -1, 0)), Vector((0, 0, -1))
        b0 = Vector((0, -0.425 - o, 0.0))
    sweep(m, "b_feather", [(b0 - out_ * 0.02, 0, 0), (b0, 0.022, 0.03), (b0 + out_ * 0.04 + down * 0.012, 0.016, 0.022), (b0 + out_ * 0.058 + down * 0.05, 0.007, 0.01),
                           (b0 + out_ * 0.05 + down * 0.075, 0, 0)], 8)                                                        # the hooked bill
    sweep(m, "g_black", [(b0 + down * 0.03 - out_ * 0.01, 0, 0), (b0 + down * 0.038 + out_ * 0.004, 0.015, 0.015), (b0 + down * 0.052 + out_ * 0.032, 0, 0)], 6)


def macaw_wing(m, color):
    """An open wing reaching out along +x from its root at the origin, leading edge toward -y."""
    main_, mid, tip = MACAW[color]
    for mat, x0, x1, y0, y1, z in ((main_, 0.0, 0.3, -0.05, 0.05, 0.0), (mid, 0.02, 0.36, 0.02, 0.12, -0.004), (tip, 0.02, 0.46, 0.08, 0.22, -0.008)):
        sl = m.slot(mat)
        n = 6
        for zz, flip in ((z + 0.004, False), (z - 0.004, True)):
            row = []
            for k in range(n + 1):
                t = k / n
                x = x0 + (x1 - x0) * t
                bow = -0.05 * math.sin(math.pi * min(1, t * 1.15)) + 0.05 * t
                row.append((m.bm.verts.new((x, y0 + bow, zz)), m.bm.verts.new((x, y1 + bow - (y1 - y0) * 0.75 * t ** 3 + 0.02 * (k % 2), zz))))
            for (a, b), (c, d) in zip(row, row[1:]):
                f = m.bm.faces.new((a, c, d, b) if not flip else (b, d, c, a))
                f.material_index = sl


def build_zoo_birds():
    """ZooBirds.fbx (B1545): each bird or bird part at the origin, its head toward Unity +Z (Blender -y), for
    WorldTown.AddAnimals to copy into the zoo."""
    clear()
    obs = []
    parts = [("Penguin", penguin), ("Flamingo", flamingo_body), ("FlamingoFeed", lambda m: flamingo_body(m, True)),
             ("FlamingoNeck", flamingo_neck), ("FlamingoFeedNeck", lambda m: flamingo_neck(m, True))]
    for c in MACAW:
        parts += [("Macaw" + c, lambda m, c=c: macaw(m, c)), ("Macaw" + c + "Fly", lambda m, c=c: macaw(m, c, True)),
                  ("Macaw" + c + "Wing", lambda m, c=c: macaw_wing(m, c))]
    for name, f in parts:
        m = Mesh(name)
        f(m)
        obs.append(m.finish(recalc=not name.endswith("Wing")))          # wings are two open sheets
    export(obs, "ZooBirds", smooth=True)


def build_swimmers():
    """Swimmers.fbx (B1427): one fish per color, a shark and a ray, each at the origin with its head toward Unity +Z
    (Blender -y), for World.TankSwimmers to copy into the tanks."""
    clear()
    obs = []
    for mat in ("m_fish", "g_orange", "t_blue", "g_gold", "t_white"):
        m = Mesh("Swim_" + mat)
        fish(m, 0, 0, 0, 1.0, mat, 'y', 1)
        obs.append(m.finish())
    m = Mesh("Swim_shark")
    shark(m, 0, 0, 0, 1.0, "t_steel", 1)
    obs.append(m.finish())
    m = Mesh("Swim_ray")
    m.box("t_wall_gray", (0, 0, 0.0), (0.7, 0.7, 0.05), rot=(0, 0, math.pi / 4))       # a diamond, pale below,
    m.box("t_white", (0, 0, -0.03), (0.48, 0.48, 0.02), rot=(0, 0, math.pi / 4))
    m.beam("t_wall_gray", (0, 0.45, 0.0), (0, 1.1, 0.02), 0.025, 0.025)                  # and a whip tail
    m.cyl("g_black", (-0.12, -0.36, 0.03), 0.02, 0.02, sides=6)
    m.cyl("g_black", (0.12, -0.36, 0.03), 0.02, 0.02, sides=6)
    obs.append(m.finish())
    export(obs, "Swimmers")


def main():
    out = {}
    path = os.path.join(DATA, "landmarks.json")
    if os.path.exists(path):
        out = {e["m"]: e for e in json.load(open(path)).get("landmarks", [])}
    for name, (title, f) in LANDMARKS.items():
        if WANT and name not in WANT:
            continue
        clear()
        CUR_LM[0] = name
        SWIM.pop(name, None)
        m = Mesh(name)
        _box = m.box
        def box(mat, c, sz, rot=(0, 0, 0), _box=_box):
            # Unity stills (run 51465766631): big panes of the plain dark t_glass read as flat black slabs, so any
            # pane over 3 m uses the city's glass facade (sky reflections and mullions) instead
            if mat == "t_glass" and max(sz) > 3.0:
                mat = "c_fac_glass"
            _box(mat, c, sz, rot)
        m.box = box
        res = f(m)
        w, d, h = res[:3]
        ob = m.finish(recalc="out")
        fix_clocks(ob)
        fix_art(ob)
        fix_glass(ob)
        check_doorways(ob, name)
        BUILT.append(name)
        parts = split_rooms(ob, LAMPS.get(name))
        export(parts + list(res[3]() if len(res) > 3 else []), name)
        if name.startswith("Lm"):                         # the world thread's own models: only their hall lamps
            out[name] = {"m": name}
        else:
            out[name] = {"m": name, "title": title, "w": round(w, 1), "d": round(d, 1), "h": round(h, 1),
                         "door": [0.0, round(d / 2, 1)], "blocks": 4 if w > 60 else 1}
        if name in LAMPS:
            # Blender (x, y, z above the hall floor) -> Unity local (-x, floor + z, -y), with intensity and range
            fl = LAMPS[name + ":floor"] if name + ":floor" in LAMPS else 0.9
            # flat (x, y, z, intensity, range, x, y, z, ...): Unity's JsonUtility cannot read nested arrays
            out[name].pop("lamps", None)
            power, reach = LAMPS.get(name + ":power") or lamp_power(LAMPS[name])
            out[name]["lampsFlat"] = [v for x, y, z in LAMPS[name] for v in (round(-x, 2), round(fl + z, 2), round(-y, 2), power, reach)]
            if name in SHADOW_HALLS:                      # B1038: the first lamp casts soft shadows (4 GB+ devices)
                out[name]["shadowLamp"] = True
        out[name].pop("carsFlat", None)
        if CARS.get(name):
            out[name]["carsFlat"] = [round(v, 3) for x, y, z, model, yaw in CARS[name] for v in (-x, z, -y, yaw, model)]
        out[name].pop("animalsFlat", None)
        if BEASTS.get(name):
            out[name]["animalsFlat"] = [round(v, 3) for x, y, z, yaw, kind, roam in BEASTS[name] for v in (-x, z, -y, -yaw, kind, roam)]
        SHOPS.setdefault(name, []).extend(COUNTERS.get(name, ()))
        out[name].pop("shopNames", None)
        out[name].pop("shopsFlat", None)
        if SHOPS.get(name):                                    # B1568: where a landmark's shops sell
            out[name]["shopNames"] = [p[0] for p in SHOPS[name]]
            out[name]["shopsFlat"] = [round(v, 3) for n, x, y, z, hx, hy in SHOPS[name] for v in (-x, z, -y, hx, hy)]
        out[name].pop("nightFlat", None)
        if NIGHT.get(name):
            out[name]["nightFlat"] = [round(v, 3) for x, y, z, head in NIGHT[name] for v in (-x, z, -y, head)]
        out[name].pop("clearFlat", None)
        if CLEAR.get(name):
            out[name]["clearFlat"] = list(CLEAR[name])
        out[name].pop("treesFlat", None)
        if TREES.get(name):                               # across and along only: the trunk stands on the terrain
            out[name]["treesFlat"] = [round(v, 3) for x, y, kind, s, yaw in TREES[name] for v in (-x, -y, kind, s, yaw)]
        out[name].pop("swimFlat", None)
        if SWIM.get(name):
            # B1427: Blender (x, y, z) -> Unity local (-x, z, -y): min x and z come from the max corner's x and y
            out[name]["swimFlat"] = [round(v, 3) for lo, hi, n, kind, size in SWIM[name]
                                     for v in (-hi[0], lo[2], -hi[1], -lo[0], hi[2], -lo[1], n, kind, size)]
        print("LANDMARK", name, title, "footprint", round(w, 1), "x", round(d, 1), "height", round(h, 1))
    if not WANT or "Swimmers" in WANT:
        build_swimmers()
    if not WANT or "ZooBirds" in WANT:
        build_zoo_birds()
    write_sign_report()
    write_door_report()
    json.dump({"note": "City landmarks from Tools/world/build_landmarks.py. Unity local: x, z footprint w x d centred on the"
                       " origin at the paving top; door at +z (front); blocks 4 = a 2 x 2 group (126 m).",
               "landmarks": sorted(out.values(), key=lambda e: e["m"])}, open(path, "w"), indent=1)


main()
