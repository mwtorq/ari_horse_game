"""The City Horse Market grounds (user, Dec 24, 2026: "city horse market needs to be MUCH bigger and more substantial";
backlog B1080).

Run from unity/ (Blender's bpy module):
  python -I Tools/world/build_horse_market.py -- /tmp/none Assets/World/Data Assets/World/Art
Writes Assets/World/Art/Models/Town/LM_HorseMarket.fbx and its entry in Assets/World/Data/landmarks.json (hall lamps),
leaving every other landmark's entry as it is. Reuses the mesh tools and materials of build_landmarks.py and
build_town_art.py (loaded without running their mains).

One model covers a 2 x 2 group of city blocks (134 x 134 m): the gate where the country road comes in, a walk-in sale
hall with an auction ring and stands, two stable barns with 24 stalls each, four paddocks, a try-out arena with a
viewing stand, a hay barn, wash racks, a bunkhouse to stay the night, and parked horse trailers. The market office
(the Shop_Horse store, where the dealer sells) and the loose props (lamps, troughs, trucks) are placed by
make_world.py. Empties SaleSlot<i>_<yaw> mark where the horses for sale stand (CityMarket.CityMarketPens reads them).

Blender front = -y (the gate, which faces west in the world: make_world places it at yaw -90). Blender +x is south.
"""
import json, math, os, sys
import bpy  # noqa: F401
from mathutils import Vector, Matrix
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wheelbarrow import wheelbarrow, _tube  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "build_landmarks.py")).read()
_src = _src[:_src.rindex("\nmain()")]
L = {"__file__": os.path.join(HERE, "build_landmarks.py"), "__name__": "build_landmarks"}
exec(compile(_src, "build_landmarks.py", "exec"), L)
L["LANDMARKS"].clear()                                  # build only the market
L["_ns"]["UVS"].update({"t_yard": 3.5, "t_gravel": 3.0, "t_arena": 3.0, "t_turf": 4.0, "t_sawdust": 2.0, "t_skylight": 1.0, "t_hall_ceiling": 1.0,
                        "t_barn_red": 2.4, "t_planks_w": 2.4})
landmark, wall_x, wall_y, pendant, text, LAMPS = L["landmark"], L["wall_x"], L["wall_y"], L["pendant"], L["text"], L["LAMPS"]
_P, RXq, RY = L["_P"], L["RXq"], L["RY"]
seat_at, seats_along = L["seat_at"], L["seats_along"]   # sit points (B1444)

HALF = 67.0          # the model's half size (two city blocks less a street)
FENCE = 64.0         # the perimeter fence line
SLOTS = []           # (name, x, y, facing x, facing y) for the horses for sale


def slot(x, y, fx, fy, day=False):
    """day: a horse being handled (in the ring, the arena, the round pen, the wash rack, tied at a rail), put away when the market shuts at 8 PM (user, Dec 31, 2026: "The horse should leave the sale arena at 8pm too").
    The name carries it as a "d" after the number; CityMarket.CityMarketPens reads it."""
    SLOTS.append(("SaleSlot%d%s" % (len(SLOTS), "d" if day else ""), x, y, fx, fy))


def board_fence(m, a, b, gaps=(), h=1.45, mat="t_white", post="t_white", step=2.4):
    """A three-board fence from a to b (x, y) on square posts; gaps = (t0, t1) runs along it left open."""
    ax, ay = a
    bx, by = b
    Ln = math.hypot(bx - ax, by - ay)
    ux, uy = (bx - ax) / Ln, (by - ay) / Ln
    yaw = math.atan2(uy, ux)
    n = max(1, int(round(Ln / step)))
    seg = Ln / n
    for i in range(n + 1):
        t = i * seg
        if any(g0 + 0.3 < t < g1 - 0.3 for g0, g1 in gaps):
            continue
        m.box(post, (ax + ux * t, ay + uy * t, h / 2 + 0.05), (0.16, 0.16, h + 0.1))
    for i in range(n):
        t0, t1 = i * seg, (i + 1) * seg
        if any(t0 < g1 and t1 > g0 for g0, g1 in gaps):
            continue
        cx, cy = ax + ux * (t0 + t1) / 2, ay + uy * (t0 + t1) / 2
        for z in (0.45, 0.88, h - 0.12):
            m.box(mat, (cx, cy, z), (seg + 0.02, 0.045, 0.15), rot=(0, 0, yaw))


def tube_gate(m, hinge, yaw, w=3.6, open_deg=0.0):
    """A galvanized tube gate hung on a heavy post at hinge (x, y), swinging open by open_deg (hinged on posts, not
    sliding: the user's stall-gate rule applies to gates too)."""
    hx, hy = hinge
    m.box("t_wood_old", (hx, hy, 0.95), (0.22, 0.22, 1.9))
    a = yaw + math.radians(open_deg)
    ux, uy = math.cos(a), math.sin(a)
    for z in (0.35, 0.7, 1.05, 1.4):
        m.box("t_iron", (hx + ux * w / 2, hy + uy * w / 2, z), (w - 0.1, 0.05, 0.05), rot=(0, 0, a))
    for t in (0.12, w - 0.05):
        m.box("t_iron", (hx + ux * t, hy + uy * t, 0.88), (0.06, 0.06, 1.15), rot=(0, 0, a))
    m.box("t_iron", (hx + ux * w * 0.5, hy + uy * w * 0.5, 0.88), (0.04, 0.04, 1.1), rot=(0, 0, a))
    for z in (0.5, 1.25):                                               # strap hinges on the post
        m.box("g_black", (hx + ux * 0.1, hy + uy * 0.1, z), (0.22, 0.08, 0.06), rot=(0, 0, a))


def gable_roof(m, cx, cy, w, d, eave, rise, roof, gable, over=0.6, along="y", sky=None):
    """Walls' gable ends filled in `gable`, two roof slabs in `roof` with an overhang, ridge cap on top. sky=(band, n)
    (along "y" only): a band `band` m wide down from the ridge on each slope is clear roof panels in `n` bays, with
    roofing strips and iron glazing bars between them. With sky, only the two end gables are filled (a walk-in hall
    open to its roof); without it, the whole roof space is one solid prism with a flat ceiling at the eaves."""
    if sky and along == "y":
        for e in (-1, 1):
            _P(m, gable, (cx, cy + e * (d / 2 - 0.2), eave), w, 0.4, rise, along=along)
    else:
        _P(m, gable, (cx, cy, eave), w, d, rise, along=along)
    ang = math.atan2(rise, w / 2)
    sl = math.hypot(w / 2, rise) + over
    if sky and along == "y":
        band, n = sky
        for s in (-1, 1):
            lo = sl - band                                                 # solid roofing from the overhang edge up
            def at(u):                                                     # point u m up the slope from the eave edge
                return (cx + s * (w / 2 + over * math.cos(ang) - u * math.cos(ang)),
                        eave - over * math.sin(ang) + u * math.sin(ang) + 0.09)
            px, pz = at(lo / 2)
            m.box(roof, (px, cy, pz), (lo, d + 2 * over, 0.14), rot=(0, s * ang, 0))
            px, pz = at(lo + band / 2)
            bay = (d + 2 * over) / n
            for k in range(n):
                yk = cy - (d + 2 * over) / 2 + (k + 0.5) * bay
                m.box("t_skylight", (px, yk, pz), (band, bay * 0.7, 0.04), rot=(0, s * ang, 0))
                for e in (-1, 1):                                          # roofing strips between the panels
                    m.box(roof, (px, yk + e * bay * 0.425, pz), (band, bay * 0.15, 0.14), rot=(0, s * ang, 0))
                for g in (-1, 0, 1):                                       # glazing bars down the panel
                    m.box("t_iron", (px, yk + g * bay * 0.33, pz + 0.04), (band, 0.06, 0.06), rot=(0, s * ang, 0))
        m.box("t_iron", (cx, cy, eave + rise + 0.12), (0.3, d + 2 * over, 0.12))
        return
    for s in (-1, 1):
        off = (sl / 2 - over) * math.cos(ang)
        zc = eave + (sl / 2 - over) * math.sin(ang) + 0.09
        if along == "y":
            m.box(roof, (cx + s * (w / 2 - off - over * math.cos(ang) / 2), cy, zc - over * math.sin(ang) / 2 + 0.0),
                  (sl, d + 2 * over, 0.14), rot=(0, s * ang, 0))
        else:
            m.box(roof, (cx, cy + s * (w / 2 - off - over * math.cos(ang) / 2), zc - over * math.sin(ang) / 2),
                  (d + 2 * over, sl, 0.14), rot=(-s * ang, 0, 0))
    m.box("t_iron", (cx, cy, eave + rise + 0.12), (0.3, d + 2 * over, 0.12) if along == "y" else (d + 2 * over, 0.3, 0.12))


def trailer(m, x, y, yaw, paint="t_white"):
    """A two-horse trailer: body with a rounded nose, windows, fenders over two axles, the hitch frame and a ramp."""
    c, s = math.cos(yaw), math.sin(yaw)
    def P(u, v):                                                         # u along the trailer (nose +u), v across
        return (x + u * c - v * s, y + u * s + v * c)
    def B(mat, u, v, z, su, sv, sz):
        px, py = P(u, v)
        m.box(mat, (px, py, z), (su, sv, sz), rot=(0, 0, yaw))
    # B1380: rounded, not a box: the body stops short of the roof and two long rounded edges carry the roof, the
    # nose is a rounded gooseneck front, with roof vents, slatted vents, a side door, tail lights and ramp hinges
    ALONG = Matrix.Rotation(yaw, 4, 'Z') @ RY(90) @ Matrix.Translation((0, 0, -2.3))
    B(paint, 0.0, 0.0, 1.4, 4.6, 2.05, 1.8)
    B(paint, 0.0, 0.0, 2.45, 4.6, 1.65, 0.3)
    for v in (-0.82, 0.82):
        px, py = P(0.0, v)
        m.cyl(paint, (px, py, 2.3), 0.2, 4.6, sides=10, rot=ALONG)
    px, py = P(2.15, 0.0)                                                # rounded nose
    m.cyl(paint, (px, py, 0.55), 1.0, 1.9, sides=20)
    B("t_pane", 2.85, 0.0, 2.05, 0.5, 1.2, 0.32)                         # front window
    for u in (-1.2, 0.6):                                                # roof vents
        B("t_galv", u, 0.0, 2.64, 0.6, 0.5, 0.08)
        B("t_galv", u - 0.32, 0.0, 2.62, 0.04, 0.5, 0.05)
    for v in (-1.04, 1.04):
        for k in range(5):                                               # slatted vents over the stalls
            B("g_black", -1.6 + k * 0.18, v * 1.003, 2.15, 0.08, 0.03, 0.4)
        B("t_iron", 1.75, v * 1.003, 1.4, 0.03, 0.03, 1.5) if v > 0 else None   # side door seam
        B("t_iron", 2.3, v * 1.003, 1.4, 0.03, 0.03, 1.5) if v > 0 else None
        B("t_iron", 2.05, v * 1.006, 1.4, 0.18, 0.03, 0.04) if v > 0 else None  # handle
        B("lamp_bulb", -2.32, v * 0.85, 0.75, 0.04, 0.18, 0.1)          # tail lights (red under glow)
        B("t_red", -2.33, v * 0.85, 0.75, 0.03, 0.22, 0.14)
        B("t_iron", -2.36, v * 0.6, 0.55, 0.08, 0.12, 0.08)              # ramp hinges
    B("t_iron", 0.0, 0.0, 0.47, 4.7, 2.1, 0.16)                          # chassis rail
    for v in (-1.04, 1.04):
        B("t_pane", 1.2, v, 2.15, 0.9, 0.04, 0.4)
        # B1954 (user, Dec 30, 2026: "Trailer decals extend beyond"): the stripes ran 20 cm past the back of the body
        # and stood 3 cm proud of it. They now stop inside the corner trim and lie on the panel.
        B("t_iron", -0.72, v * 0.991, 1.15, 2.9, 0.012, 0.08)           # trim stripe
        B("t_red", -0.72, v * 0.991, 1.3, 2.9, 0.012, 0.06)
        # B1383: round tires with steel rims and hubs (they were eight-sided gray drums), an arched tandem fender
        # over each pair, and bright trim down the body corners
        AX = Matrix.Rotation(yaw, 4, 'Z') @ RXq(90)
        sg = 1 if v > 0 else -1
        for u in (-0.55, 0.55):
            px, py = P(u, v * 0.96)
            m.cyl("g_black", (px, py, 0.37), 0.37, 0.24, sides=24, rot=AX @ Matrix.Translation((0, 0, -0.12)))
            px, py = P(u, v * 0.96 + sg * 0.125)
            m.cyl("t_galv", (px, py, 0.37), 0.22, 0.02, sides=18, rot=AX @ Matrix.Translation((0, 0, -0.01)))
            px, py = P(u, v * 0.96 + sg * 0.145)
            m.cyl("t_iron", (px, py, 0.37), 0.08, 0.04, sides=10, rot=AX @ Matrix.Translation((0, 0, -0.02)))
        arch = [(-1.12, 0.52), (-0.98, 0.76), (-0.7, 0.86), (0.7, 0.86), (0.98, 0.76), (1.12, 0.52)]
        for (u0, z0), (u1, z1) in zip(arch, arch[1:]):
            ax_, ay_ = P(u0, v * 1.0 + sg * 0.1)
            bx_, by_ = P(u1, v * 1.0 + sg * 0.1)
            m.beam(paint, (ax_, ay_, z0), (bx_, by_, z1), 0.3, 0.05)
        for u in (-2.28, 2.1):                                           # corner trim
            B("t_galv", u, v * 1.012, 1.4, 0.07, 0.03, 1.8)
        B("t_galv", 0.0, v * 1.012, 0.56, 4.6, 0.03, 0.06)               # bottom rail
    B("t_iron", 3.4, 0.0, 0.55, 1.4, 0.12, 0.1)                          # hitch tongue
    for v in (-0.4, 0.4):
        px, py = P(3.0, v)
        p2x, p2y = P(3.9, 0.0)
        m.beam("t_iron", (px, py, 0.55), (p2x, p2y, 0.55), 0.09)
    px, py = P(3.6, 0.3)
    m.cyl("t_iron", (px, py, 0.02), 0.05, 0.75, sides=10)                # jack stand with a foot and a crank
    m.cyl("t_iron", (px, py, 0.0), 0.12, 0.03, sides=12)
    B("t_iron", 3.6, 0.38, 0.74, 0.03, 0.16, 0.03)
    px, py = P(4.05, 0.0)
    m.cyl("t_galv", (px, py, 0.5), 0.07, 0.12, sides=12)                 # coupler
    # B1954: the back was a plank and a black slab that stood above the roof. Now: a ribbed aluminum ramp in a galvanized
    # frame, held up by two latch bars, with a rubber kick strip; over it two painted top doors with barred openings,
    # hinges at the corners and a center latch, all below the roof line.
    B("t_galv", -2.33, 0.0, 1.12, 0.05, 1.86, 1.3)                       # ramp, up
    for k in range(9):
        B("t_steel", -2.362, 0.0, 0.56 + k * 0.14, 0.014, 1.74, 0.035)   # ribs
    for v in (-0.9, 0.9):
        B("t_iron", -2.365, v, 1.12, 0.03, 0.06, 1.3)                    # side frame
        B("t_iron", -2.38, v * 0.78, 1.55, 0.03, 0.035, 0.5)             # latch bar
        B("t_iron", -2.39, v * 0.78, 1.34, 0.04, 0.09, 0.05)             # its handle
    B("g_black", -2.366, 0.0, 0.5, 0.03, 1.8, 0.09)                      # rubber kick strip
    for v in (-0.46, 0.46):
        B(paint, -2.33, v, 2.1, 0.05, 0.9, 0.6)                          # a top door
        B("g_black", -2.358, v, 2.13, 0.012, 0.62, 0.34)                 # its opening
        for q in range(5):
            B("t_galv", -2.366, v - 0.24 + q * 0.12, 2.13, 0.014, 0.02, 0.34)    # bars
        for z in (1.9, 2.32):
            B("t_iron", -2.362, v + (0.4 if v > 0 else -0.4), z, 0.02, 0.1, 0.035)   # hinges
    B("t_iron", -2.366, 0.0, 2.1, 0.03, 0.05, 0.3)                       # center latch


def hay_wagon(m, x, y, yaw):
    """A flatbed farm wagon loaded with bales (B1389): plank bed on two axles, four spoked wheels, a tongue."""
    c, s = math.cos(yaw), math.sin(yaw)
    def P(u, v):
        return (x + u * c - v * s, y + u * s + v * c)
    def B(mat, u, v, z, su, sv, sz):
        px, py = P(u, v)
        m.box(mat, (px, py, z), (su, sv, sz), rot=(0, 0, yaw))
    AX = Matrix.Rotation(yaw, 4, 'Z') @ RXq(90)
    B("t_wood_old", 0.0, 0.0, 0.86, 3.6, 1.7, 0.08)                      # bed
    for v in (-0.6, 0.6):
        B("t_wood", 0.0, v, 0.76, 3.4, 0.1, 0.14)                        # bed rails underneath
    for u in (-1.75, 1.75):
        B("t_wood", u, 0.0, 1.2, 0.08, 1.7, 0.7)                         # end racks
        for v in (-0.8, 0.8):
            B("t_wood", u, v, 1.3, 0.1, 0.1, 0.9)
    for u in (-1.2, 1.2):
        px, py = P(u, 0.0)
        m.cyl("t_iron", (px, py, 0.5), 0.04, 2.0, sides=8, rot=AX @ Matrix.Translation((0, 0, -1.0)))   # axle
        B("t_wood", u, 0.0, 0.62, 0.16, 1.3, 0.16)                       # bolster
        for v in (-0.97, 0.97):
            px, py = P(u, v)
            R = 0.5
            for k in range(24):                                          # the rim (B1942: 24 pieces, it read as a 12-sided wheel)
                a0, a1 = 2 * math.pi * k / 24, 2 * math.pi * (k + 1) / 24
                p0 = P(u + R * math.cos(a0), v)
                p1 = P(u + R * math.cos(a1), v)
                m.beam("t_wood", (p0[0], p0[1], 0.5 + R * math.sin(a0)), (p1[0], p1[1], 0.5 + R * math.sin(a1)), 0.07, 0.07)
                if k % 2 == 0:                                           # twelve spokes
                    m.beam("t_wood", (px, py, 0.5), (p0[0], p0[1], 0.5 + R * math.sin(a0)), 0.04, 0.04)
            m.cyl("t_iron", (px, py, 0.5), 0.09, 0.16, sides=10, rot=AX @ Matrix.Translation((0, 0, -0.08)))   # hub
    a, b = P(1.8, 0.0), P(3.9, 0.0)
    m.beam("t_wood", (a[0], a[1], 0.6), (b[0], b[1], 0.22), 0.09, 0.09)  # tongue, resting on the ground
    for k, (u, v, z, t) in enumerate(((-1.05, -0.3, 0.9, 0), (0.1, -0.3, 0.9, 0), (1.2, -0.3, 0.9, 0), (-1.05, 0.3, 0.9, 0),
                                      (0.1, 0.3, 0.9, 0), (1.2, 0.3, 0.9, 0), (-0.5, -0.1, 1.32, 0.12), (0.7, 0.1, 1.32, -0.1), (0.1, 0.0, 1.74, 0.3))):
        px, py = P(u, v)
        m.box("t_hay", (px, py, z + 0.21), (1.08, 0.54, 0.41), rot=(0, 0, yaw + t))


def bales(m, x0, y0, nx, ny, nz, z0=0.0, bw=1.1, bd=0.55, bh=0.42, turn=False):
    """A stack of small square bales, alternate layers turned."""
    # bales you cannot see (inside the stack) are one filler block, to keep the triangle count down
    if nx > 2 and ny > 2 and nz > 1:
        m.box("t_hay", (x0 + (nx - 1) * bw / 2, y0 + (ny - 1) * bd / 2, z0 + (nz - 1) * bh / 2),
              ((nx - 2) * bw, (ny - 2) * bd, (nz - 1) * bh))
    for k in range(nz):
        swap = (k % 2 == 1) if turn else False
        for i in range(nx):
            for j in range(ny):
                if 0 < i < nx - 1 and 0 < j < ny - 1 and k < nz - 1:
                    continue
                if swap:
                    m.box("t_hay", (x0 + i * bw, y0 + j * bd, z0 + bh / 2 + k * bh), (bw * 0.98, bd * 0.97, bh * 0.98), rot=(0, 0, 0.0))
                else:
                    m.box("t_hay", (x0 + i * bw, y0 + j * bd, z0 + bh / 2 + k * bh), (bw * 0.98, bd * 0.97, bh * 0.98))


# ------------------------------------------------------------------ the sale hall (auction barn)
def barn_doors(m, x, y, w, h, axis):
    """A pair of boarded sliding doors standing open either side of a doorway w wide and h high: an iron rail above,
    two hangers a leaf, ledges and a brace on each leaf. axis = the way the wall runs ('x' or 'y'); (x, y) is the
    middle of the doorway, just outside the wall."""
    def B(mat, u, z, su, sz, th, out=0.0):
        if axis == 'x':
            m.box(mat, (x + u, y + out, z), (su, th, sz))
        else:
            m.box(mat, (x + out, y + u, z), (th, su, sz))
    lw = w / 2 + 0.1
    B("t_iron", 0.0, h + 0.32, w * 2 + 0.6, 0.06, 0.05)                      # rail
    for e in (-1, 1):
        u0 = e * (w / 2 + 0.2 + lw / 2)
        B("t_wood_old", u0, (h + 0.12) / 2 + 0.06, lw, h + 0.12, 0.06)
        for q in range(int(lw / 0.22)):                                      # board joints
            B("t_wood", u0 - lw / 2 + 0.22 * (q + 0.5), (h + 0.12) / 2 + 0.06, 0.012, h + 0.1, 0.064)
        for z in (0.35, h * 0.5, h - 0.2):                                   # ledges
            B("t_wood", u0, z, lw - 0.04, 0.16, 0.035, out=0.045 if (axis == 'x') == (True) else 0.045)
        for q in (-1, 1):                                                    # hangers up to the rail
            B("t_iron", u0 + q * lw * 0.3, h + 0.2, 0.06, 0.3, 0.02, out=0.04)
        B("t_iron", u0 - e * (lw / 2 - 0.12), h * 0.45, 0.04, 0.3, 0.03, out=0.06)    # pull handle


def sale_hall(m):
    cx, cy, W, D, E, T = -38.0, -12.0, 36.0, 48.0, 7.5, 0.35
    x0, x1, y0, y1 = cx - W / 2, cx + W / 2, cy - D / 2, cy + D / 2
    # brick walls with a stone plinth, wide doors at the front (the gate end), the drive side and the back (paddocks)
    wall_x(m, "t_brick", y0 + T / 2, x0, x1, 0.0, E, T, [(cx, 5.0, 4.6), (cx - 11.0, 1.6, 2.6), (cx + 11.0, 1.6, 2.6)])
    wall_x(m, "t_brick", y1 - T / 2, x0, x1, 0.0, E, T, [(cx, 4.0, 4.0)])
    # long walls in two bands: the lower one with the side doors, the upper one a row of clerestory windows, open to
    # the sky as in a real sale barn, so daylight falls across the stands and the ring (URP lights each room piece with
    # only a few lamps, so lamps alone left the hall dim)
    WZ, WH = 4.7, 1.7
    wins = [(y0 + 4.0 + k * (D - 8.0) / 6, 2.6, WH) for k in range(7)]
    wall_y(m, "t_brick", x0 + T / 2, y0 + T, y1 - T, 0.0, WZ, T)
    wall_y(m, "t_brick", x1 - T / 2, y0 + T, y1 - T, 0.0, WZ, T, [(y0 + 9.0, 3.4, 3.6), (cy + 13.2, 3.4, 3.6)])
    for xw in (x0 + T / 2, x1 - T / 2):
        wall_y(m, "t_brick", xw, y0 + T, y1 - T, WZ, E, T, wins)
        for wy, ww, _ in wins:
            m.box("t_stone", (xw, wy, WZ + 0.05), (T + 0.16, ww + 0.2, 0.1))                 # sill
            m.box("t_wood", (xw, wy, WZ + WH - 0.04), (T + 0.04, ww, 0.08))                # head
            for k in (-1, 0, 1):                                                           # frame and mullions
                m.box("t_wood", (xw, wy + k * (ww / 2 - 0.04), WZ + WH / 2), (T + 0.04, 0.08, WH))
    # inside, the brick is limewashed and the roof is lined with whitewashed boards, as in old sale barns: pale
    # surfaces carry the lamplight into the far corners, which no number of URP lamps reached (3 GB iPads light a
    # room piece with only two)
    L_, LT = T / 2 + 0.012, 0.02
    wall_x(m, "t_plaster_worn", y0 + T + 0.012, x0 + T, x1 - T, 0.0, E, LT, [(cx, 5.0, 4.6), (cx - 11.0, 1.6, 2.6), (cx + 11.0, 1.6, 2.6)])
    wall_x(m, "t_plaster_worn", y1 - T - 0.012, x0 + T, x1 - T, 0.0, E, LT, [(cx, 4.0, 4.0)])
    wall_y(m, "t_plaster_worn", x0 + T + 0.012, y0 + T, y1 - T, 0.0, WZ, LT)
    wall_y(m, "t_plaster_worn", x1 - T - 0.012, y0 + T, y1 - T, 0.0, WZ, LT, [(y0 + 9.0, 3.4, 3.6), (cy + 13.2, 3.4, 3.6)])
    for xw in (x0 + T + 0.012, x1 - T - 0.012):
        wall_y(m, "t_plaster_worn", xw, y0 + T, y1 - T, WZ, E, LT, wins)
    ang_ = math.atan2(6.0, W / 2)
    for s_ in (-1, 1):                                                   # boarded roof lining (t_hall_ceiling: drawn unlit at a mid warm white, standing in for bounce light) just under the slates (their underside is ~0.24 m below the slope line), crossed by the rafters
        # from the eaves up to the clear ridge panels (4 m below the ridge, as the roof's sky band), which stay open
        u0, u1 = 4.2, math.hypot(W / 2, 6.0) - 0.1                       # distances down the slope from the ridge
        um = (u0 + u1) / 2
        m.box("t_hall_ceiling", (cx + s_ * um * math.cos(ang_), cy, E + 6.0 - um * math.sin(ang_) - 0.30),
              (u1 - u0, D - 2 * T, 0.03), rot=(0, s_ * ang_, 0))
    # B1952 (user, Dec 30, 2026: "What is this opening?"): the stone plinth ran straight across every doorway, so a wide
    # door read as a bare square hole behind a low wall. The plinth now stops at each door, and every door has a timber
    # frame, a stone step and (the wide ones) a pair of boarded barn doors slid open on an iron rail.
    def run(lo, hi, gaps):                                               # the stretches of lo..hi left between doors
        out, at = [], lo
        for c_, w_ in sorted(gaps):
            if c_ - w_ / 2 > at:
                out.append((at, c_ - w_ / 2))
            at = c_ + w_ / 2
        if hi > at:
            out.append((at, hi))
        return out
    front = [(cx, 5.0, 4.6), (cx - 11.0, 1.6, 2.6), (cx + 11.0, 1.6, 2.6)]
    back = [(cx, 4.0, 4.0)]
    side = [(y0 + 9.0, 3.4, 3.6), (cy + 13.2, 3.4, 3.6)]
    for ay, doors_, sg in ((y0 - 0.02, front, -1), (y1 + 0.02, back, 1)):
        for a_, b_ in run(cx - W / 2 - 0.05, cx + W / 2 + 0.05, [(c_, w_ + 0.36) for c_, w_, _ in doors_]):
            m.box("t_stone", ((a_ + b_) / 2, ay, 0.45), (b_ - a_, 0.3, 0.9))               # plinth
        for c_, w_, h_ in doors_:
            yo = ay + sg * 0.03
            for e in (-1, 1):
                m.box("t_wood", (c_ + e * (w_ / 2 + 0.09), yo, h_ / 2), (0.18, 0.44, h_))        # jambs
            m.box("t_wood", (c_, yo, h_ + 0.11), (w_ + 0.5, 0.46, 0.22))                         # head
            m.box("t_stone", (c_, ay + sg * 0.2, 0.03), (w_ + 0.4, 0.7, 0.06))                   # step
            if w_ > 3.0:
                barn_doors(m, c_, ay + sg * 0.3, w_, h_, 'x')
            else:                                                            # a boarded door swung open against the wall
                m.box("t_wood_old", (c_ + w_ / 2 + 0.2 + w_ / 2, ay + sg * 0.28, h_ / 2 + 0.03), (w_, 0.05, h_ - 0.06))
                for z in (0.35, h_ - 0.4):
                    m.box("t_iron", (c_ + w_ / 2 + 0.2 + w_ * 0.3, ay + sg * 0.31, z), (w_ * 0.6, 0.012, 0.06))
    for xx, doors_, sg in ((x0 - 0.02, [], -1), (x1 + 0.02, side, 1)):
        for a_, b_ in run(cy - D / 2 - 0.05, cy + D / 2 + 0.05, [(c_, w_ + 0.36) for c_, w_, _ in doors_]):
            m.box("t_stone", (xx, (a_ + b_) / 2, 0.45), (0.3, b_ - a_, 0.9))
        for c_, w_, h_ in doors_:
            xo = xx + sg * 0.03
            for e in (-1, 1):
                m.box("t_wood", (xo, c_ + e * (w_ / 2 + 0.09), h_ / 2), (0.44, 0.18, h_))
            m.box("t_wood", (xo, c_, h_ + 0.11), (0.46, w_ + 0.5, 0.22))
            m.box("t_stone", (xx + sg * 0.2, c_, 0.03), (0.7, w_ + 0.4, 0.06))
            barn_doors(m, xx + sg * 0.3, c_, w_, h_, 'y')
    for yy in (y0 - 0.06, y1 + 0.06):                                  # corbel band under the eaves
        m.box("t_trim", (cx, yy, E - 0.35), (W + 0.2, 0.14, 0.3))
    for xx in (x0 - 0.06, x1 + 0.06):
        m.box("t_trim", (xx, cy, E - 0.35), (0.14, D + 0.2, 0.3))
    for k in range(8):                                                 # brick pilasters along the long walls
        py = y0 + 3.0 + k * (D - 6.0) / 7
        for xx in (x0 - 0.16, x1 + 0.16):
            # B1953: no pilaster in a doorway. One stood in the middle of each side door, and the second door opened
            # onto the end of the stands; that door moved 3.2 m along the wall, clear of them.
            if xx > cx and any(abs(py - c_) < w_ / 2 + 0.5 for c_, w_, _ in side):
                continue
            m.box("t_brick", (xx, py, E / 2), (0.32, 0.8, E))
    # tall arched-look windows between the pilasters, high up (stands inside)
    for k in range(7):
        py = y0 + 3.0 + (k + 0.5) * (D - 6.0) / 7
        for xx, sg in ((x0, -1), (x1, 1)):
            if xx == x1 and abs(py - (y0 + 9.0)) < 3.5 or xx == x1 and abs(py - (cy + 13.2)) < 3.5:
                continue
            m.box("t_glass", (xx + sg * 0.02, py, 5.4), (0.06, 1.6, 2.4))
            m.box("t_trim", (xx + sg * 0.1, py, 6.7), (0.14, 1.9, 0.2))
            m.box("t_trim", (xx + sg * 0.12, py, 4.15), (0.2, 1.9, 0.12))
    gable_roof(m, cx, cy, W + 0.1, D + 0.1, E, 6.0, "t_roof_slate", "t_brick", over=0.8, along="y", sky=(4.0, 8))
    for k in range(3):                                                 # vent cupolas on the ridge
        vy = cy - 14.0 + k * 14.0
        m.box("t_white", (cx, vy, E + 6.6), (1.8, 1.8, 1.4))
        for sx in (-1, 1):
            m.box("t_wood_old", (cx + sx * 0.91, vy, E + 6.6), (0.04, 1.4, 0.9))
        _P(m, "t_roof_slate", (cx, vy, E + 7.3), 2.4, 2.4, 1.0, along="y")
    # the front: a big sign and lettering over the doors, lanterns, a canopy
    m.box("t_wood_old", (cx, y0 - 0.12, E + 2.2), (14.0, 0.12, 1.6))
    text(m, "HORSE SALE", cx, y0 - 0.2, E + 2.2, 1.0, "t_white", depth=0.05)
    m.box("t_wood", (cx, y0 - 0.1, 5.4), (9.0, 0.1, 0.9))
    text(m, "SALES EVERY DAY", cx, y0 - 0.17, 5.4, 0.5, "g_gold", depth=0.04)
    m.box("t_roof_green", (cx, y0 - 1.6, 4.95), (8.0, 3.2, 0.14), rot=(math.radians(-8), 0, 0))
    for sx in (-1, 1):
        m.beam("t_iron", (cx + sx * 3.8, y0 - 0.1, 4.5), (cx + sx * 3.8, y0 - 3.0, 4.75), 0.06)
        m.box("t_iron", (cx + sx * 3.4, y0 - 0.2, 3.9), (0.25, 0.25, 0.45))
        m.box("lamp_glass", (cx + sx * 3.4, y0 - 0.2, 3.9), (0.18, 0.3, 0.3))
    # B1085: the front wall gets the build of an old brick sale barn, so it no longer reads as one flat wall from the
    # gate: brick piers with stone caps, a stone string course at the eaves, painted rake boards up the gable, a round
    # gable window, tall sash windows with stone sills and brick heads between the doors, and gooseneck lamps
    yf = y0 - 0.02
    for px in (-17.6, -13.5, -9.3, 9.3, 13.5, 17.6):
        pw = 0.9 if abs(px) > 17 else 0.7
        m.box("t_brick", (cx + px, yf - 0.16, E / 2), (pw, 0.32, E))
        m.box("t_stone", (cx + px, yf - 0.2, E - 0.05), (pw + 0.16, 0.42, 0.14))
        m.box("t_stone", (cx + px, yf - 0.2, 0.5), (pw + 0.12, 0.44, 1.0))
    m.box("t_stone", (cx, yf - 0.12, E + 0.08), (W + 0.6, 0.26, 0.22))
    for sx in (-1, 1):
        m.beam("t_trim", (cx + sx * (W / 2 + 0.3), yf - 0.18, E + 0.2), (cx, yf - 0.18, E + 6.25), 0.28, 0.12)
    m.cyl("t_trim", (cx, yf - 0.02, E + 4.35), 1.05, 0.12, sides=24, rot=RXq(90) @ Matrix.Translation((0, 0, -0.06)))
    m.cyl("g_black", (cx, yf - 0.08, E + 4.35), 0.88, 0.05, sides=24, rot=RXq(90) @ Matrix.Translation((0, 0, -0.025)))
    for a_ in (0, 45, 90, 135):                                        # the round window's glazing bars
        m.box("t_trim", (cx, yf - 0.12, E + 4.35), (1.76, 0.04, 0.07), rot=(0, math.radians(a_), 0))
    for wx in (-15.6, -7.0, 7.0, 15.6):
        m.box("g_black", (cx + wx, yf - 0.03, 2.4), (1.5, 0.05, 2.2))       # dark sash windows set in the brick
        m.box("t_pane", (cx + wx, yf - 0.07, 2.4), (1.5, 0.02, 2.2))
        m.box("t_white", (cx + wx, yf - 0.09, 2.4), (1.6, 0.06, 0.08))    # meeting rail
        for e in (-1, 1):
            m.box("t_white", (cx + wx + e * 0.77, yf - 0.09, 2.4), (0.08, 0.06, 2.3))
            m.box("t_white", (cx + wx, yf - 0.09, 2.4 + e * 1.12), (1.6, 0.06, 0.08))
        for q in (-1, 1):
            m.box("t_white", (cx + wx + q * 0.25, yf - 0.09, 2.4), (0.04, 0.05, 2.2))
        m.box("t_stone", (cx + wx, yf - 0.14, 1.24), (1.9, 0.28, 0.12))   # sill
        m.box("t_brick_worn", (cx + wx, yf - 0.07, 3.66), (1.9, 0.14, 0.32))  # brick head
    for sx in (-1, 1):                                                 # gooseneck lamps on the piers by the big door
        px = cx + sx * 9.3
        # B1953: a real gooseneck (the arm was one straight stick, so the shade seemed to hang off the wall at an
        # angle): a plate screwed to the pier, a round pipe that rises, bends over and drops into the shade's collar
        m.box("g_black", (px, yf - 0.335, 4.0), (0.16, 0.03, 0.26))
        _tube(m, "g_black", [(px, yf - 0.34, 4.0), (px, yf - 0.48, 4.05), (px, yf - 0.62, 4.3), (px, yf - 0.78, 4.42),
                             (px, yf - 0.93, 4.4), (px, yf - 1.0, 4.28), (px, yf - 1.0, 4.1)], 0.022, sides=8)
        m.cyl("g_black", (px, yf - 1.0, 4.04), 0.05, 0.08, sides=12)
        m.cyl("g_black", (px, yf - 1.0, 3.85), 0.27, 0.2, sides=20, r1=0.05)
        m.box("lamp_bulb", (px, yf - 1.0, 3.84), (0.2, 0.2, 0.04))
    # B1355, B1358: a timber porch over each of the two side doors onto the drive, big enough to read from the
    # drive: a green roof on two posts with knee braces, a white fascia with the door's name, a lamp and a stone step
    D_, W_ = 3.4, 6.2
    ang = math.atan2(0.75, D_)
    for dy, word in ((y0 + 9.0, "SALE RING"), (cy + 13.2, "STANDS")):
        zi, zo = 4.55, 4.55 - 0.75
        m.box("t_roof_green", (x1 + D_ / 2, dy, (zi + zo) / 2 + 0.06), (D_ / math.cos(ang) + 0.2, W_, 0.1), rot=(0, ang, 0))
        m.box("t_timber", (x1 + D_ / 2, dy, (zi + zo) / 2), (D_ / math.cos(ang), W_ - 0.1, 0.03), rot=(0, ang, 0))
        m.box("t_white", (x1 + D_ + 0.08, dy, zo - 0.2), (0.07, W_ + 0.05, 0.45))                         # fascia
        L["text_yaw"](m, word, x1 + D_ + 0.13, dy, zo - 0.2, 0.26, "g_black", yaw=math.pi / 2, depth=0.02)
        m.box("t_wood", (x1 + 0.06, dy, zi - 0.1), (0.12, W_, 0.2))                                         # ledger
        for e in (-1, 1):
            px, py = x1 + D_ - 0.1, dy + e * (W_ / 2 - 0.2)
            m.box("t_wood", (px, py, (zo - 0.4) / 2), (0.18, 0.18, zo - 0.4))                               # post
            m.box("t_stone", (px, py, 0.12), (0.32, 0.32, 0.24))
            m.box("t_wood", ((x1 + px) / 2, py, zo - 0.35), (D_ - 0.1, 0.14, 0.2))                          # beam to wall
            m.beam("t_wood", (px, py - e * 0.05, zo - 1.3), (px, py - e * 0.75, zo - 0.45), 0.09)          # knee brace
            m.beam("t_wood", (px - 0.05, py, zo - 1.3), (px - 0.75, py, zo - 0.45), 0.09)
        for k in range(5):
            ry = dy - W_ / 2 + 0.3 + k * (W_ - 0.6) / 4
            m.beam("t_wood", (x1 + 0.1, ry, zi - 0.05), (x1 + D_, ry, zo - 0.05), 0.08)
        m.cyl("g_black", (x1 + 1.2, dy, zi - 0.65), 0.24, 0.18, sides=12, r1=0.06)
        m.box("g_black", (x1 + 1.2, dy, zi - 0.35), (0.02, 0.02, 0.3))
        m.box("lamp_bulb", (x1 + 1.2, dy, zi - 0.66), (0.2, 0.2, 0.04))
        m.box("t_stone", (x1 + 0.45, dy, 0.07), (0.9, 3.8, 0.14))
    # --- inside: packed earth floor, open trusses, the ring, the stands, the auctioneer's box, the sale office
    m.box("t_yard", (cx, cy, 0.01), (W - 2 * T, D - 2 * T, 0.02))             # packed earth, pale and matte
    for k in range(9):                                                 # king-post trusses
        ty = y0 + 1.5 + k * (D - 3.0) / 8
        m.box("t_wood", (cx, ty, E - 0.2), (W - 2 * T, 0.25, 0.32))
        m.beam("t_wood", (x0 + T, ty, E), (cx, ty, E + 5.6), 0.22)
        m.beam("t_wood", (x1 - T, ty, E), (cx, ty, E + 5.6), 0.22)
        m.box("t_wood", (cx, ty, E + 2.7), (0.22, 0.22, 5.4))
        for sx in (-1, 1):
            m.beam("t_wood", (cx, ty, E + 0.2), (cx + sx * W / 4, ty, E + 2.9), 0.16)
    # the sale ring: oval of sawdust inside a solid kickboard wall with a steel top rail, two gates at the back
    rcx, rcy, ra, rb = cx, cy + 4.0, 7.5, 6.0
    m.cyl("t_sawdust", (rcx, rcy, 0.0), 1.0, 0.06, sides=32, rot=Matrix.Diagonal((ra, rb, 1.0, 1.0)))
    N = 28
    for k in range(N):
        a0, a1 = 2 * math.pi * k / N, 2 * math.pi * (k + 1) / N
        am = (a0 + a1) / 2
        if abs(am - math.radians(62)) < 0.15 or abs(am - math.radians(118)) < 0.15:
            continue                                                   # the in and out gates (toward the back door)
        p0 = (rcx + ra * math.cos(a0), rcy + rb * math.sin(a0))
        p1 = (rcx + ra * math.cos(a1), rcy + rb * math.sin(a1))
        mx, my = (p0[0] + p1[0]) / 2, (p0[1] + p1[1]) / 2
        Lk = math.hypot(p1[0] - p0[0], p1[1] - p0[1]) + 0.04
        yaw = math.atan2(p1[1] - p0[1], p1[0] - p0[0])
        m.box("t_wood", (mx, my, 0.7), (Lk, 0.12, 1.4), rot=(0, 0, yaw))
        m.box("t_wood_old", (mx, my, 1.42), (Lk, 0.2, 0.06), rot=(0, 0, yaw))
        m.box("t_iron", (mx, my, 1.9), (Lk, 0.06, 0.06), rot=(0, 0, yaw))
        if k % 2 == 0:
            m.cyl("t_iron", (p0[0], p0[1], 1.4), 0.03, 0.52, sides=6)
    slot(rcx - 2.0, rcy - 0.5, 1.0, -0.3, day=True)                               # a horse being shown in the ring
    # tiered stands on three sides, stepped solid blocks with plank seats
    def stand(xa, xb, ya, yb, face, n=6, rise=0.45, run=0.85):
        """Rows rising away from the ring. face: the direction the seats look ('+x', '-x', '+y')."""
        for k in range(n):
            h = rise * (k + 1)
            if face == "+x":
                xx = xb - run * (k + 0.5)
                m.box("t_wood_old", (xx, (ya + yb) / 2, h / 2), (run, yb - ya, h))
                m.box("t_wood", (xx + run * 0.3, (ya + yb) / 2, h + 0.03), (run * 0.4, yb - ya, 0.06))
                seats_along(xx + run * 0.3, ya + 0.4, xx + run * 0.3, yb - 0.4, h + 0.06, 1.0, 0.0, run * 0.4, rise + 0.06, back=False, each=0.8)
            elif face == "-x":
                xx = xa + run * (k + 0.5)
                m.box("t_wood_old", (xx, (ya + yb) / 2, h / 2), (run, yb - ya, h))
                m.box("t_wood", (xx - run * 0.3, (ya + yb) / 2, h + 0.03), (run * 0.4, yb - ya, 0.06))
                seats_along(xx - run * 0.3, ya + 0.4, xx - run * 0.3, yb - 0.4, h + 0.06, -1.0, 0.0, run * 0.4, rise + 0.06, back=False, each=0.8)
            else:
                yy = ya + run * (k + 0.5) if face == "-y" else yb - run * (k + 0.5)
                m.box("t_wood_old", ((xa + xb) / 2, yy, h / 2), (xb - xa, run, h))
                m.box("t_wood", ((xa + xb) / 2, yy + (run * 0.3 if face == "+y" else -run * 0.3), h + 0.03), (xb - xa, run * 0.4, 0.06))
                py_ = yy + (run * 0.3 if face == "+y" else -run * 0.3)
                seats_along(xa + 0.4, py_, xb - 0.4, py_, h + 0.06, 0.0, 1.0 if face == "+y" else -1.0, run * 0.4, rise + 0.06, back=False, each=0.8)
    stand(x0 + T + 0.2, x0 + T + 0.2 + 6 * 0.85, rcy - 8.0, rcy + 7.0, "+x")
    stand(x1 - T - 0.2 - 6 * 0.85, x1 - T - 0.2, rcy - 8.0, rcy + 7.0, "-x")
    # the front stand is in two halves with an aisle between them, so the way in from the doors looks onto the ring
    stand(rcx - 6.5, rcx - 1.5, rcy - 13.0, rcy - 13.0 + 6 * 0.85, "+y")
    stand(rcx + 1.5, rcx + 6.5, rcy - 13.0, rcy - 13.0 + 6 * 0.85, "+y")
    # B1387: the backs of the two front stands were blank dark blocks facing the doors; now framed boarding with
    # posts, rails and a cap, a painted board on each, and a guard rail along the top row
    yb_ = rcy - 13.0
    for sx in (-1, 1):
        xa_, xb_ = (rcx - 6.5, rcx - 1.5) if sx < 0 else (rcx + 1.5, rcx + 6.5)
        xm_ = (xa_ + xb_) / 2
        for i in range(5):
            m.box("t_wood", (xa_ + i * 1.25, yb_ - 0.05, 1.38), (0.14, 0.1, 2.76))          # posts
        for z_ in (0.12, 1.35, 2.64):
            m.box("t_wood", (xm_, yb_ - 0.04, z_), (5.0, 0.08, 0.2 if z_ < 1 else 0.12))    # kick board, rail, head
        m.box("t_wood", (xm_, yb_ - 0.02, 2.76), (5.2, 0.24, 0.06))                         # cap
        for i in range(6):                                                                   # guard rail behind the top row
            m.cyl("t_iron", (xa_ + 0.05 + i * 0.98, yb_ + 0.06, 2.7), 0.025, 0.95, sides=8)
        for z_ in (3.2, 3.65):
            m.box("t_iron", (xm_, yb_ + 0.06, z_), (5.0, 0.05, 0.05))
    # B1941 (user, Dec 29, 2026: "Signs mispositioned"): the boards on the stand backs pointed at nothing. One sign
    # hangs over the aisle between the stands instead, where you walk through to the ring: a beam on two posts,
    # iron hangers, a green board with a gold edge, lettered on the door side
    for sx in (-1, 1):
        m.box("t_wood", (rcx + sx * 1.42, yb_ - 0.05, 2.76 + 0.55), (0.14, 0.14, 1.1))      # posts up from the stand corners
        m.box("t_iron", (rcx + sx * 0.95, yb_ - 0.05, 3.62), (0.03, 0.03, 0.18))            # hangers
    m.box("t_wood", (rcx, yb_ - 0.05, 3.78), (3.2, 0.16, 0.16))                             # beam
    m.box("g_gold", (rcx, yb_ - 0.05, 3.22), (2.5, 0.05, 0.66))
    m.box("t_green", (rcx, yb_ - 0.065, 3.22), (2.4, 0.05, 0.56))
    text(m, "SALE RING", rcx, yb_ - 0.13, 3.22, 0.32, "g_gold", depth=0.02)                # text() centers on x and z
    # Hand rails up the stands' open sides (user, Dec 31, 2026: "Floating bar overhead"): they were level bars with no
    # posts, at one height over steps that rise 2.25 m, so they hung in the air at the low end and ran into the stand at
    # the high end. Now each climbs with the rows, 0.9 m above them, on a post at every row.
    def climb_rail(rows):
        """rows: (x, y, step top) of each row along the open side, lowest first."""
        for x_, y_, h_ in rows:
            m.cyl("t_iron", (x_, y_, h_), 0.025, 0.92, sides=8)
        for (xa_, ya_, ha_), (xb_, yb2_, hb_) in zip(rows, rows[1:]):
            m.beam("t_iron", (xa_, ya_, ha_ + 0.92), (xb_, yb2_, hb_ + 0.92), 0.05)
            m.beam("t_iron", (xa_, ya_, ha_ + 0.48), (xb_, yb2_, hb_ + 0.48), 0.035)
    for sx in (-1, 1):                                                 # the aisle between the front stands
        x_ = rcx + sx * 1.56
        climb_rail([(x_, rcy - 13.0 + 6 * 0.85 - 0.85 * (k + 0.5), 0.45 * (k + 1)) for k in range(6)])
    for xa_, xb_, face in ((x0 + T + 0.2, x0 + T + 0.2 + 6 * 0.85, "+x"), (x1 - T - 0.2 - 6 * 0.85, x1 - T - 0.2, "-x")):
        for yy in (rcy - 8.0 + 0.1, rcy + 7.0 - 0.1):                 # the ends of the side stands
            climb_rail([((xb_ - 0.85 * (k + 0.5)) if face == "+x" else (xa_ + 0.85 * (k + 0.5)), yy, 0.45 * (k + 1)) for k in range(6)])
    # the auctioneer's box behind the ring: a raised booth with a desk, a microphone and the SOLD board
    ay = rcy + rb + 2.4
    m.box("t_wood_old", (rcx, ay, 0.6), (5.0, 2.2, 1.2))
    m.box("t_wood", (rcx, ay - 0.9, 1.75), (4.6, 0.12, 1.1))
    m.box("t_wood", (rcx, ay - 0.65, 2.3), (4.8, 0.6, 0.06))
    m.cyl("g_black", (rcx - 0.6, ay - 0.6, 2.33), 0.02, 0.4, sides=6)
    m.cyl("g_black", (rcx - 0.6, ay - 0.6, 2.73), 0.05, 0.08, sides=8)
    for sx in (-1, 1):
        L["chair"](m, rcx + sx * 1.0, ay + 0.2, 1.2, rot=math.pi)
    m.box("g_black", (rcx, y1 - T - 0.08, 4.4), (6.0, 0.08, 2.0))      # the sale board on the back wall
    text(m, "LOT", rcx - 1.6, y1 - T - 0.14, 4.95, 0.42, "g_gold", depth=0.02)      # the board faces the stands (-y)
    text(m, "SOLD", rcx + 1.4, y1 - T - 0.14, 4.95, 0.42, "t_red", depth=0.02)
    for k in range(3):
        m.box("t_white", (rcx, y1 - T - 0.13, 4.25 - k * 0.38), (4.8, 0.01, 0.06))
    # the sale office and catalog board inside the front doors, benches, a coffee counter
    m.box("t_wood", (x0 + 4.0, y0 + 2.4, 0.55), (5.0, 0.8, 1.1))
    m.box("t_plaster", (x0 + 4.0, y0 + 2.4, 1.13), (5.1, 0.95, 0.06))
    m.box("t_wood", (x0 + 4.0, y0 + T + 0.06, 2.6), (4.0, 0.06, 0.6))
    L["text_yaw"](m, "SALE OFFICE", x0 + 4.0, y0 + T + 0.1, 2.6, 0.32, "t_white", yaw=math.pi, depth=0.02)   # read from inside
    m.box("t_wood_old", (x1 - 4.0, y0 + 2.4, 0.55), (5.0, 0.8, 1.1))
    m.box("t_plaster", (x1 - 4.0, y0 + 2.4, 1.13), (5.1, 0.95, 0.06))
    for k in range(3):
        m.cyl("t_glass", (x1 - 5.0 + k * 0.9, y0 + 2.4, 1.16), 0.25, 0.3, sides=10)
    # The catalog board on a stand, beside the way in: the lots in today's sale, pinned up on both faces (user, Dec 31,
    # 2026: "What is the board?"; from inside the hall it showed only a blank black back). A wood-framed board on two
    # posts with feet, a painted heading, and catalog sheets with lines of print and a lot number on each.
    bx_ = cx - 9.5
    m.box("g_black", (bx_, y0 + 6.0, 1.75), (3.6, 0.06, 1.9))
    for zz in (0.8, 2.7):
        m.box("t_wood", (bx_, y0 + 6.0, zz), (3.7, 0.1, 0.08))                         # frame top and bottom
    for sx in (-1, 1):
        m.box("t_wood", (bx_ + sx * 1.9, y0 + 6.0, 1.42), (0.09, 0.09, 2.84))          # posts
        m.box("t_wood", (bx_ + sx * 1.9, y0 + 6.0, 0.04), (0.1, 0.7, 0.08))            # feet
        for sy in (-1, 1):
            m.box("t_wood", (bx_ + sx * 1.9, y0 + 6.0 + sy * 0.2, 0.25), (0.05, 0.05, 0.42), rot=(sy * 0.6, 0, 0))   # braces
    for side, yaw in ((-1, 0.0), (1, math.pi)):
        fy = y0 + 6.0 + side * 0.035
        L["text_yaw"](m, "TODAY’S LOTS", bx_, fy + side * 0.01, 2.48, 0.2, "g_gold", yaw=yaw, depth=0.01)
        for k in range(6):
            sx_ = bx_ + (-1.05 + (k % 3) * 1.05) * (1 if side < 0 else -1)
            sz = 1.95 - (k // 3) * 0.8
            m.box("t_white", (sx_, fy + side * 0.004, sz), (0.8, 0.008, 0.62))           # catalog sheet
            m.box("t_iron", (sx_, fy + side * 0.009, sz + 0.27), (0.04, 0.008, 0.04))     # tack
            L["text_yaw"](m, "LOT %d" % (k + 1 + (0 if side < 0 else 6)), sx_, fy + side * 0.012, sz + 0.16, 0.09, "g_black", yaw=yaw, depth=0.004)
            for q in range(4):                                                         # lines of print
                m.box("g_black", (sx_ - 0.05 * (q % 2), fy + side * 0.01, sz + 0.02 - q * 0.08), (0.6 - 0.1 * (q % 2), 0.004, 0.018))
    L["benches"](m, cx - 8.0, y0 + 9.0, 0.0, 2, gap=3.0, axis='x')
    L["benches"](m, cx + 6.0, y0 + 9.0, 0.0, 2, gap=3.0, axis='x')
    # holding alley behind the ring to the back door
    for sx in (-1, 1):
        m.box("t_wood", (cx + sx * 2.4, y1 - 2.2, 0.75), (0.1, 3.6, 1.5))
    for k in range(6):
        pendant(m, cx + (-6.0 if k % 2 else 6.0), y0 + 8.0 + (k // 2) * 12.0, E, drop=1.8, shade="t_iron")
    # four lamps in all: the model is cut into rooms for URP's per-object light limit (4 lights), and with more lamps the
    # room pieces picked different ones, which drew a hard bright edge across the ceiling and the floor
    LAMPS["LM_HorseMarket"] = [(cx, rcy, 6.2), (cx, y0 + 5.0, 4.5), (cx - 6.0, y0 + 14.0, E - 1.6), (cx + 6.0, y1 - 10.0, E - 1.6)]


# ------------------------------------------------------------------ the stable barns
def stable_barn(m, cx, y0, y1, name_x, title, horses):
    W, E, T = 12.6, 3.8, 0.22
    x0, x1 = cx - W / 2, cx + W / 2
    n = 12
    sl = (y1 - y0 - 2 * T) / n                                         # stall length along the barn
    aisle = 3.4
    # walls (painted red boards with white trim) with the aisle doors at both ends
    wall_x(m, "t_siding_red", y0 + T / 2, x0, x1, 0.0, E, T, [(cx, aisle - 0.2, 3.4)])
    wall_x(m, "t_siding_red", y1 - T / 2, x0, x1, 0.0, E, T, [(cx, aisle - 0.2, 3.4)])
    wall_y(m, "t_siding_red", x0 + T / 2, y0 + T, y1 - T, 0.0, E, T)
    wall_y(m, "t_siding_red", x1 - T / 2, y0 + T, y1 - T, 0.0, E, T)
    for xx, sg in ((x0, -1), (x1, 1)):                                   # a window to each stall, white frames
        for k in range(n):
            sy = y0 + T + (k + 0.5) * sl
            m.box("t_glass", (xx + sg * 0.02, sy, 2.4), (0.05, 1.0, 0.8))
            m.box("t_white", (xx + sg * 0.08, sy, 2.86), (0.08, 1.2, 0.1))
            m.box("t_white", (xx + sg * 0.08, sy, 1.96), (0.1, 1.2, 0.08))
            for q in (-1, 1):
                m.box("t_white", (xx + sg * 0.08, sy + q * 0.55, 2.4), (0.08, 0.1, 0.9))
            for q in (-1, 0, 1):                                         # B1354: iron bars over each stall window
                m.box("t_iron", (xx + sg * 0.07, sy + q * 0.25, 2.4), (0.03, 0.03, 0.82))
        # B1354: white corner boards, a base board on a stone footing and a frieze board under the eaves, so the
        # long walls read as a painted board barn and not one flat red sheet
        m.box("t_white", (xx + sg * 0.03, (y0 + y1) / 2, E - 0.18), (0.06, y1 - y0, 0.3))
        m.box("t_white", (xx + sg * 0.04, (y0 + y1) / 2, 0.5), (0.06, y1 - y0, 0.2))
        m.box("t_stone", (xx + sg * 0.06, (y0 + y1) / 2, 0.2), (0.14, y1 - y0 + 0.2, 0.4))
        for yy in (y0, y1):
            m.box("t_white", (xx + sg * 0.03, yy, E / 2), (0.08, 0.3, E))
        for k in range(1, 4):                                          # a few hay hooks and a hose bib between windows
            m.box("t_iron", (xx + sg * 0.1, y0 + T + k * 3 * sl, 1.5), (0.06, 0.04, 0.18))
    for yy, sg in ((y0, -1), (y1, 1)):                                   # white trim, X-braced sliding doors pushed open
        for sx in (-1, 1):
            m.box("t_white", (cx + sx * (aisle / 2 - 0.05), yy + sg * 0.08, 1.7), (0.14, 0.08, 3.4))
            px = cx + sx * (aisle / 2 + 1.6)
            m.box("t_siding_red", (px, yy + sg * 0.22, 1.7), (3.0, 0.08, 3.4))
            for q in (-1, 1):
                m.beam("t_white", (px - 1.4, yy + sg * 0.27, 1.7 + q * 1.6), (px + 1.4, yy + sg * 0.27, 1.7 - q * 1.6), 0.1)
            m.box("t_white", (px, yy + sg * 0.27, 1.7), (3.0, 0.05, 0.12))
        m.box("t_iron", (cx, yy + sg * 0.3, 3.55), (aisle + 6.6, 0.08, 0.1))  # door track
        m.box("t_white", (cx, yy + sg * 0.08, 3.5), (aisle + 0.2, 0.1, 0.14))
        m.box("t_wood_old", (cx, yy + sg * 0.1, E + 0.3), (5.6, 0.08, 0.9))
        L["text_yaw"](m, title, cx, yy + sg * 0.14, E + 0.3, 0.48, "t_white", yaw=0.0 if sg < 0 else math.pi, depth=0.03)
    # the hayloft floor overhead: plain boards over the joists, so the aisle doesn't look up at red siding
    m.box("t_wood_old", (cx, (y0 + y1) / 2, E - 0.03), (W - 2 * T, y1 - y0 - 2 * T, 0.04))
    gable_roof(m, cx, (y0 + y1) / 2, W + 0.05, y1 - y0 + 0.05, E, 3.0, "t_roof_green", "t_siding_red", over=0.5, along="y")
    for k in range(3):
        vy = y0 + (k + 1) * (y1 - y0) / 4
        m.box("t_white", (cx, vy, E + 3.4), (1.2, 1.2, 0.9))
        _P(m, "t_roof_green", (cx, vy, E + 3.85), 1.6, 1.6, 0.6, along="y")
    m.box("t_white", (cx, vy, E + 4.6), (0.04, 0.04, 0.6))           # weathervane
    m.box("g_black", (cx, vy, E + 4.85), (0.9, 0.05, 0.25))
    # inside: brick-paver aisle, straw-bedded stalls, partitions, stall fronts with bars and hinged doors on posts
    m.box("t_cobble", (cx, (y0 + y1) / 2, 0.012), (aisle, y1 - y0 - 2 * T, 0.024))
    for sx in (-1, 1):
        fx = cx + sx * aisle / 2                                       # the stall-front line
        ox = x0 + T if sx < 0 else x1 - T
        for k in range(n):
            sa, sb = y0 + T + k * sl, y0 + T + (k + 1) * sl
            sy = (sa + sb) / 2
            m.box("t_hay", ((fx + ox) / 2, sy, 0.03), (abs(ox - fx) - 0.1, sl - 0.1, 0.05))
            if k:
                m.box("t_wood", ((fx + ox) / 2, sa, 1.1), (abs(ox - fx), 0.08, 2.2))      # partition boards
                m.box("t_iron", ((fx + ox) / 2, sa, 2.25), (abs(ox - fx), 0.1, 0.08))
            # front: posts, kick board and bars, with a hinged door (strap hinges on the post, a latch)
            dw = 1.35
            m.box("t_wood_old", (fx, sa + 0.06, 1.15), (0.16, 0.16, 2.3))
            fixed_a, fixed_b = sa + 0.12, sb - 0.12 - dw
            m.box("t_wood", (fx, (fixed_a + fixed_b) / 2, 0.6), (0.08, fixed_b - fixed_a, 1.2))
            for q in range(int((fixed_b - fixed_a) / 0.18)):
                m.box("t_iron", (fx, fixed_a + 0.09 + q * 0.18, 1.7), (0.03, 0.03, 1.0))
            m.box("t_iron", (fx, (fixed_a + fixed_b) / 2, 2.22), (0.06, fixed_b - fixed_a, 0.06))
            hinge = sb - 0.12                                          # the door hangs on the next post
            m.box("t_wood_old", (fx, hinge, 1.15), (0.14, 0.14, 2.3))
            opened = (k * 7 + (sx > 0) * 3) % 9 == 0 and not any(h_ == (sx, k) for h_ in horses)
            ang = math.radians(78) * (-sx) if opened else 0.0          # open doors swing out into the aisle
            ux, uy = math.sin(ang), -math.cos(ang)
            def D(mat, t, z, su, sz, th=0.07):
                m.box(mat, (fx + ux * t, hinge + uy * t, z), (th, su, sz), rot=(0, 0, -ang))
            D("t_wood", dw / 2, 0.62, dw, 1.2)
            for q in range(7):
                D("t_iron", 0.12 + q * 0.18, 1.7, 0.03, 0.95, th=0.03)
            D("t_iron", dw / 2, 2.2, dw, 0.06, th=0.05)
            for z in (0.35, 1.0, 1.9):
                D("g_black", 0.2, z, 0.38, 0.06, th=0.09)
            D("g_black", dw - 0.08, 1.05, 0.1, 0.12, th=0.11)
            D("t_white", dw / 2, 1.0, 0.36, 0.12, th=0.09)             # name plate
            # a water bucket and a hay net in each stall, a blanket over some doors
            m.cyl("t_blue", (ox - sx * 0.35, sa + 0.45, 0.85), 0.17, 0.3, sides=10)
            m.cyl("t_hay", (ox - sx * 0.35, sb - 0.6, 1.3), 0.28, 0.5, sides=8, r1=0.12)
            if (sx, k) in horses:
                slot((fx + ox) / 2 + sx * 0.0, sy, -sx, 0.0)
            elif k % 4 == 2 and not opened:
                m.box(("t_red", "t_blue", "t_green")[k % 3], (fx - sx * 0.08, hinge - dw / 2, 1.85), (0.06, dw * 0.9, 0.55))
        m.box("t_wood_old", (fx, y1 - T - 0.06, 1.15), (0.16, 0.16, 2.3))
    # rafters, a lamp every few stalls, saddle racks and tack trunks along the aisle walls between doors
    for k in range(n + 1):
        ty = y0 + T + k * sl
        m.box("t_wood", (cx, ty, E - 0.12), (W - 2 * T, 0.16, 0.24))
    for k in range(4):
        pendant(m, cx, y0 + (k + 0.5) * (y1 - y0) / 4, E, drop=0.7, shade="t_iron")
    wheelbarrow(m, cx + 0.8, y1 - 2.3, 0.024, -math.pi / 2)            # B1950: a real one (was a green box with a wheel)
    LAMPS["LM_HorseMarket"] += [(cx, (y0 + y1) / 2 - 10, 3.2), (cx, (y0 + y1) / 2 + 10, 3.2)]


# ------------------------------------------------------------------ paddocks, arena, hay barn, wash racks, bunkhouse
def paddocks(m):
    # four paddocks behind the sale hall, an alley between them to the hall's back door
    pens = [(-62.0, -41.0, 17.0, 39.0), (-37.0, -21.0, 17.0, 39.0), (-62.0, -41.0, 42.0, 62.0), (-37.0, -21.0, 42.0, 62.0)]
    for i, (xa, xb, ya, yb) in enumerate(pens):
        m.box("t_turf", ((xa + xb) / 2, (ya + yb) / 2, 0.012), (xb - xa, yb - ya, 0.02))
        alley_side = xb if xa < -50 else xa                           # the gate faces the alley at x = -39
        board_fence(m, (xa, ya), (xb, ya), mat="t_wood", post="t_wood_old")
        board_fence(m, (xa, yb), (xb, yb), mat="t_wood", post="t_wood_old")
        gy = (ya + yb) / 2
        for xx in (xa, xb):
            if xx == alley_side:
                board_fence(m, (xx, ya), (xx, yb), gaps=[(gy - ya - 1.9, gy - ya + 1.9)], mat="t_wood", post="t_wood_old")
                tube_gate(m, (xx, gy - 1.9), math.pi / 2, w=3.7, open_deg=0.0)
            else:
                board_fence(m, (xx, ya), (xx, yb), mat="t_wood", post="t_wood_old")
        tx = xa + 2.0 if alley_side == xb else xb - 2.0                 # trough and a round hay feeder
        # B1359, B1382: a galvanized round-end stock tank: hollow, with rolled ribs round the body and a rolled
        # rim (so it reads as pressed steel, not a gray box), water inside, a small float valve and a green hose
        # that drops down the end and snakes off along the ground
        ty = ya + 3.0
        TR, TH, TL = 0.45, 0.62, 1.5                                   # end radius, height, straight length
        for e in (-1, 1):
            m.box("t_galv", (tx + e * (TR - 0.01), ty, TH / 2), (0.03, TL, TH))
            m.cyl("t_galv", (tx, ty + e * TL / 2, 0.0), TR, TH, sides=24, cap=False)
            m.cyl("t_galv", (tx, ty + e * TL / 2, 0.0), TR, 0.04, sides=24)
        m.box("t_galv", (tx, ty, 0.02), (2 * TR, TL, 0.04))
        for rz, rr, rh in ((0.14, 0.022, 0.035), (0.31, 0.022, 0.035), (0.48, 0.022, 0.035), (TH - 0.02, 0.035, 0.05)):
            for e in (-1, 1):                                          # ribs and the rim: bands that stand proud
                m.box("t_galv", (tx + e * (TR + rr / 2), ty, rz), (rr + 0.02, TL, rh))
                m.cyl("t_galv", (tx, ty + e * TL / 2, rz - rh / 2), TR + rr, rh, sides=24, cap=False)
        m.box("t_stockwater", (tx, ty, TH - 0.09), (2 * TR - 0.06, TL, 0.02))
        for e in (-1, 1):
            m.cyl("t_stockwater", (tx, ty + e * TL / 2, TH - 0.10), TR - 0.03, 0.02, sides=24)
        ey = ty + TL / 2 + TR                                           # the float valve end
        m.box("t_galv", (tx, ey - 0.1, TH + 0.03), (0.16, 0.2, 0.1))
        m.cyl("t_rust", (tx, ey - 0.3, TH - 0.1), 0.07, 0.08, sides=10)  # the float ball on the water
        m.beam("t_iron", (tx, ey - 0.2, TH + 0.02), (tx, ey - 0.3, TH - 0.04), 0.015)
        hs = 1.0 if tx < (xa + xb) / 2 else -1.0                         # hose: down the end, then along the ground
        hp = [(tx, ey - 0.02, TH + 0.03), (tx, ey + 0.06, TH - 0.05), (tx, ey + 0.07, 0.06), (tx + hs * 0.15, ey + 0.22, 0.02),
              (tx + hs * 0.6, ey + 0.35, 0.02), (tx + hs * 1.1, ey + 0.2, 0.02), (tx + hs * 1.6, ey + 0.32, 0.02),
              (tx + hs * 2.2, ey + 0.28, 0.02)]
        for p0, p1 in zip(hp, hp[1:]):
            m.beam("t_green", p0, p1, 0.028)
        fx_, fy_ = (xa + xb) / 2 + (2.5 if alley_side == xb else -2.5), yb - 5.0
        m.cyl("t_hay", (fx_, fy_, 0.0), 1.0, 1.1, sides=14)
        for k in range(12):
            a = 2 * math.pi * k / 12
            m.cyl("t_iron", (fx_ + 1.12 * math.cos(a), fy_ + 1.12 * math.sin(a), 0.0), 0.03, 1.3, sides=5)
        m.cyl("t_iron", (fx_, fy_, 1.28), 1.15, 0.05, sides=16, cap=False)
        slot((xa + xb) / 2 - 1.5, ya + 7.0, 0.6, 0.8)
        slot((xa + xb) / 2 + 2.5, yb - 9.5, -0.9, -0.3)
        # B1352: a three-sided run-in shelter against the outer fence, open toward the paddock, straw inside
        sg = -1 if alley_side == xb else 1                              # the outer side: -x for the west pens
        ox = xa + 0.3 if sg < 0 else xb - 0.3
        ix = ox - sg * 3.6                                              # the open front line
        sy0, sy1 = yb - 7.5, yb - 1.5
        smx, smy = (ox + ix) / 2, (sy0 + sy1) / 2
        m.box("t_wood_old", (ox, smy, 1.2), (0.12, sy1 - sy0, 2.4))      # back wall
        for yy in (sy0, sy1):
            m.box("t_wood_old", (smx, yy, 1.05), (3.6, 0.12, 2.1))       # side walls
        for k in range(int((sy1 - sy0) / 0.6)):
            m.box("t_wood", (ox + sg * 0.07, sy0 + 0.3 + k * 0.6, 1.2), (0.04, 0.07, 2.4))   # battens outside
        for yy in (sy0, smy, sy1):
            m.box("t_wood", (ix, yy, 1.4), (0.16, 0.16, 2.8))           # front posts
        m.box("t_wood", (ix, smy, 2.75), (0.18, sy1 - sy0 + 0.2, 0.2))   # header
        ang = math.atan2(0.5, 3.6)                                      # lean roof, down to the back wall
        m.box("t_corr", (smx, smy, 2.65), (3.9, sy1 - sy0 + 0.6, 0.08), rot=(0, sg * ang, 0))
        m.box("t_timber", (smx, smy, 2.65 - 0.05), (3.8, sy1 - sy0 + 0.5, 0.01), rot=(0, sg * ang, 0))
        m.box("t_hay", (smx, smy, 0.03), (3.4, sy1 - sy0 - 0.3, 0.03))  # straw bedding
    m.box("t_gravel", (-39.0, 39.5, 0.008), (4.0, 45.0, 0.016))          # the alley


def show_jump(m, x, y, yaw, kind, col="t_red", w=3.6):
    """A show jump across local u (yaw turns it): wing standards with feet and cups, striped poles, and by kind a
    vertical, an oxer (two fences one behind the other), a painted wall, or a cross-rail; flower boxes at the foot."""
    c, s_ = math.cos(yaw), math.sin(yaw)
    def at(u, v):
        return (x + u * c - v * s_, y + u * s_ + v * c)
    def pole(v, z, tilt=0.0):
        n = 6
        for k in range(n):
            u = -w / 2 + (k + 0.5) * w / n
            px, py = at(u, v)
            m.box(("t_white", col)[k % 2], (px, py, z + u * math.tan(tilt)), (w / n + 0.01, 0.1, 0.1), rot=(0, -tilt, yaw))
    def standards(v):
        for e in (-1, 1):
            px, py = at(e * (w / 2 + 0.1), v)
            m.box("t_white", (px, py, 0.85), (0.1, 0.1, 1.7), rot=(0, 0, yaw))
            qx, qy = at(e * (w / 2 + 0.55), v)                          # the wing panel and its foot
            m.box("t_white", (qx, qy, 0.75), (0.8, 0.05, 1.3), rot=(0, 0, yaw))
            m.box(col, (qx, qy, 0.95), (0.8, 0.06, 0.22), rot=(0, 0, yaw))
            fx, fy = at(e * (w / 2 + 0.4), v)
            m.box("t_white", (fx, fy, 0.05), (1.1, 0.5, 0.1), rot=(0, 0, yaw))
    vs = (-0.7, 0.7) if kind == "oxer" else (0.0,)
    for v in vs:
        standards(v)
        if kind == "cross":
            pole(v, 0.55, 0.22)
            pole(v + 0.12, 0.55, -0.22)
        else:
            top = 1.25 if kind != "oxer" or v > 0 else 1.15
            pole(v, top)
            if kind != "wall":
                pole(v, top - 0.45)
    if kind == "wall":                                                  # a painted wall with a coping under the pole
        px, py = at(0, 0)
        m.box("t_brick", (px, py, 0.45), (w - 0.2, 0.4, 0.9), rot=(0, 0, yaw))
        m.box("t_white", (px, py, 0.93), (w, 0.46, 0.08), rot=(0, 0, yaw))
    for e in (-1, 1):                                                   # flower boxes at the foot of the fence
        px, py = at(e * w / 4, min(vs) - 0.45)
        m.box("t_wood_old", (px, py, 0.15), (1.2, 0.35, 0.3), rot=(0, 0, yaw))
        for q in range(4):
            fx, fy = at(e * w / 4 - 0.45 + q * 0.3, min(vs) - 0.45)
            m.box(("t_petal", "g_leaf")[q % 2], (fx, fy, 0.36), (0.24, 0.26, 0.14), rot=(0, 0, yaw))


def arena(m):
    xa, xb, ya, yb = 10.0, 54.0, 22.0, 60.0
    m.box("t_arena", ((xa + xb) / 2, (ya + yb) / 2, 0.015), (xb - xa, yb - ya, 0.03))
    gate = (xa, 30.0)
    for a, b, g in (((xa, ya), (xb, ya), ()), ((xb, ya), (xb, yb), ()), ((xb, yb), (xa, yb), ()),
                    ((xa, yb), (xa, ya), [((yb - 30.0) - 2.0, (yb - 30.0) + 2.0)])):
        board_fence(m, a, b, gaps=g, h=1.35, mat="t_white", post="t_white", step=3.0)
    tube_gate(m, (xa, 28.0), math.pi / 2, w=4.0, open_deg=-70.0)
    for k, (lt, lx, ly) in enumerate((("A", (xa + xb) / 2, ya + 0.6), ("C", (xa + xb) / 2, yb - 0.6), ("E", xa + 0.6, (ya + yb) / 2),
                                       ("B", xb - 0.6, (ya + yb) / 2))):
        m.box("t_white", (lx, ly, 0.45), (0.5, 0.5, 0.9))
        m.box("g_black", (lx, ly, 0.91), (0.28, 0.28, 0.02))
    # a covered viewing stand on the far side and an announcer's hut
    sx0, sx1 = 55.5, 61.5
    for k in range(4):
        h = 0.45 * (k + 1)
        xx = sx0 + 0.9 * (k + 0.5)
        m.box("t_wood_old", (xx, 41.0, h / 2), (0.9, 14.0, h))
        m.box("t_wood", (xx - 0.25, 41.0, h + 0.03), (0.4, 14.0, 0.06))
    for yy in (34.2, 41.0, 47.8):
        m.box("t_wood", (sx1 + 0.2, yy, 2.4), (0.2, 0.2, 4.8))
        m.box("t_wood", (sx0 - 0.2, yy, 1.6), (0.2, 0.2, 3.2))
    m.box("t_roof_green", ((sx0 + sx1) / 2, 41.0, 4.1), (7.2, 15.0, 0.14), rot=(0, math.radians(-13), 0))
    m.box("t_white", (56.5, 26.0, 1.4), (3.0, 3.0, 2.8))
    m.box("t_glass", (55.0, 26.0, 1.8), (0.05, 2.2, 1.0))
    _P(m, "t_roof_green", (56.5, 26.0, 2.8), 3.6, 3.6, 1.0, along="y")
    slot(26.0, 44.0, 0.2, -1.0, day=True)                                         # a horse being tried in the arena
    # B1086: a course of show jumps to try a horse over, a stack of spare poles and a harrow by the fence
    for (jx, jy, jyaw, kind, col) in ((20.0, 31.0, 0.0, "vertical", "t_red"), (38.0, 30.0, 0.3, "oxer", "t_blue"),
                                      (47.0, 45.0, math.pi / 2, "wall", "t_red"), (18.0, 52.0, -0.2, "cross", "t_green"),
                                      (36.0, 54.5, 0.0, "vertical", "t_blue")):
        show_jump(m, jx, jy, jyaw, kind, col)
    for k in range(5):
        m.box(("t_white", "t_red", "t_white", "t_blue", "t_green")[k], (xb - 1.2, 54.0 - (k % 2) * 0.12, 0.06 + k * 0.1), (0.1, 3.6, 0.1))
    m.box("t_iron", (xa + 2.5, yb - 2.5, 0.08), (2.4, 1.0, 0.08))                # a chain harrow resting by the fence
    for k in range(7):
        m.box("t_iron", (xa + 1.4 + k * 0.36, yb - 2.5, 0.05), (0.04, 1.0, 0.1))
    m.beam("t_iron", (xa + 1.3, yb - 2.5, 0.1), (xa + 0.3, yb - 2.5, 0.5), 0.05)


def hay_barn(m):
    xa, xb, ya, yb = 47.0, 62.0, -34.0, -10.0
    for xx in (xa, xb):
        for k in range(5):
            yy = ya + k * (yb - ya) / 4
            m.box("t_wood_old", (xx, yy, (4.6 if xx == xa else 3.8) / 2), (0.3, 0.3, 4.6 if xx == xa else 3.8))
    m.box("t_corr", ((xa + xb) / 2, (ya + yb) / 2, 4.3), (16.4, yb - ya + 1.2, 0.1), rot=(0, math.radians(3.0), 0))
    m.box("t_timber", ((xa + xb) / 2, (ya + yb) / 2, 4.3 - 0.058), (16.3, yb - ya + 1.1, 0.01), rot=(0, math.radians(3.0), 0))   # B1089: board sheathing under the sheets (bare iron undersides mirror the sky in Unity)
    m.box("t_wood", ((xa + xb) / 2, (ya + yb) / 2, 4.05), (15.6, 0.25, 0.3))
    m.box("c_concrete", ((xa + xb) / 2, (ya + yb) / 2, 0.02), (xb - xa, yb - ya, 0.04))
    # B1088: the stack steps down toward the open front, as one is used from the front, with a few loose bales
    # on the steps; the roof gets purlins, a fascia and knee braces on the posts, so the barn is no longer a slab on sticks
    for i, nz in enumerate((2, 3, 4, 5, 6, 6, 6, 6, 6)):
        bales(m, xa + 2.0 + i * 1.1, ya + 1.5, 1, 12, nz, z0=0.04)
    for (lx, ly, lz, lr) in ((xa + 2.1, ya + 3.0, 0.88 + 0.04, 0.4), (xa + 3.3, ya + 6.4, 1.30 + 0.04, -0.3),
                             (xa + 0.6, ya + 4.2, 0.25, 1.2), (xa + 4.4, ya + 2.2, 1.72 + 0.04, 0.15)):
        m.box("t_hay", (lx, ly, lz), (1.05, 0.52, 0.42), rot=(0, 0, lr))
    m.box("t_hay", (xa + 1.0, ya + 5.5, 0.045), (3.0, 4.0, 0.01))        # loose hay on the floor
    ang_ = math.radians(3.0)
    zr = lambda xx: 4.3 - (xx - (xa + xb) / 2) * math.tan(ang_) - 0.12
    for k in range(6):                                                  # purlins under the sheets
        xx = xa - 0.2 + k * (xb - xa + 0.4) / 5
        m.box("t_wood", (xx, (ya + yb) / 2, zr(xx)), (0.12, yb - ya + 0.6, 0.18))
    for xx in (xa, xb):
        hz = 4.6 if xx == xa else 3.8
        for k in range(5):
            yy = ya + k * (yb - ya) / 4
            for e in (-1, 1):                                           # knee braces from the posts to the beam
                if (k == 0 and e < 0) or (k == 4 and e > 0):
                    continue
                m.beam("t_wood_old", (xx, yy, hz - 1.0), (xx, yy + e * 1.0, hz - 0.1), 0.12)
        m.box("t_wood", (xx, (ya + yb) / 2, hz - 0.08), (0.25, yb - ya + 0.3, 0.25))   # eave beam on the posts
    m.box("t_white", (xa - 0.62, (ya + yb) / 2, zr(xa - 0.62) + 0.12), (0.05, yb - ya + 1.2, 0.24))   # fascia
    m.box("t_white", (xb + 0.62, (ya + yb) / 2, zr(xb + 0.62) + 0.12), (0.05, yb - ya + 1.2, 0.24))
    bales(m, xa + 2.0, ya + 10.0, 6, 14, 4, z0=0.04, turn=True)
    for k in range(4):
        m.box("t_hay", (xa + 3.0 + k * 1.15, yb - 2.0, 0.25), (1.05, 0.52, 0.42), rot=(0, 0, 0.2 * k))
    for k in range(6):                                                 # feed sacks on a pallet
        m.box("g_cream", (xb - 2.5 + (k % 3) * 0.55, yb - 3.0 + (k // 3) * 0.7, 0.35 + 0.0), (0.5, 0.65, 0.22))
    m.box("t_wood_old", (xb - 2.0, yb - 2.65, 0.07), (1.8, 1.5, 0.12))


def wash_racks(m):
    xa, xb, ya, yb = 47.0, 62.0, -6.0, 12.0
    m.box("c_concrete", ((xa + xb) / 2, (ya + yb) / 2, 0.03), (xb - xa, yb - ya, 0.06))
    for k in range(4):
        y = ya + 1.5 + k * 5.0
        for x in (xa + 2.0, xb - 2.0):
            m.cyl("t_iron", (x, y, 0.0), 0.06, 1.25, sides=8)
        m.box("t_iron", ((xa + xb) / 2, y, 1.2), (xb - xa - 4.0, 0.07, 0.07))
        m.box("t_iron", ((xa + xb) / 2, y, 0.7), (xb - xa - 4.0, 0.06, 0.06))
        if k < 3:
            m.box("g_black", ((xa + xb) / 2, y + 2.5, 0.065), (0.5, 0.5, 0.012))      # drain
            m.cyl("t_green", (xb - 0.6, y + 2.5, 1.0), 0.32, 0.12, sides=12, rot=RY(90))   # hose reel
    for x in (xa + 0.5, xb - 0.5):
        for y in (ya + 0.5, yb - 0.5):
            m.box("t_wood", (x, y, 1.85), (0.22, 0.22, 3.7))
    m.box("t_corr", ((xa + xb) / 2, (ya + yb) / 2, 3.75), (xb - xa + 0.8, yb - ya + 0.8, 0.1))
    m.box("t_timber", ((xa + xb) / 2, (ya + yb) / 2, 3.75 - 0.058), (xb - xa + 0.7, yb - ya + 0.7, 0.01))   # B1089: sheathing
    m.box("t_wood_old", (xa - 0.1, (ya + yb) / 2, 3.3), (0.06, 4.0, 0.6))
    L["text_yaw"](m, "WASH RACKS", xa - 0.14, (ya + yb) / 2, 3.3, 0.36, "t_white", yaw=-math.pi / 2, depth=0.02)
    # B1350: working wash bays, so the racks are no longer an empty slab on four posts: rubber mats, a block back
    # wall with a deep sink and shelves of shampoo, swinging hose booms with hoses hanging, buckets and sponges,
    # middle posts with knee braces and purlins under the roof, and a horse for sale being washed
    for k in range(3):
        yc = ya + 4.0 + k * 5.0
        m.box("g_black", ((xa + xb) / 2, yc, 0.07), (xb - xa - 5.0, 3.6, 0.015))          # rubber mat
        m.box("t_iron", (xa + 2.0, yc, 1.9), (0.06, 0.06, 0.06))
        m.beam("t_iron", (xa + 2.0, yc - 2.5, 2.6), (xa + 4.6, yc - 0.6, 2.6), 0.05)        # hose boom off the rail post
        m.cyl("t_green", (xa + 4.6, yc - 0.6, 1.2), 0.025, 1.4, sides=6)                  # the hose hanging from it
        m.cyl("g_black", (xa + 4.6, yc - 0.6, 1.08), 0.04, 0.14, sides=8)                 # nozzle
        m.cyl(("t_blue", "t_red", "t_green")[k], (xa + 3.2, yc + 1.3, 0.07), 0.17, 0.3, sides=12, r1=0.2)   # bucket
        m.box("g_cream", (xa + 3.2, yc + 1.3, 0.42), (0.16, 0.1, 0.07))                 # sponge on the rim
    # B1951 (user, Dec 30, 2026: "Floating shelves?"): the wall stopped at 1.5 m and the shampoo shelves hung in the air
    # above it. The wall now goes up behind them, and each shelf sits on iron brackets fixed to it.
    m.box("t_stone", (xb - 0.25, (ya + yb) / 2, 1.3), (0.3, yb - ya - 1.2, 2.6))            # block back wall
    m.box("c_concrete", (xb - 0.85, (ya + yb) / 2 + 4.0, 0.85), (0.9, 1.6, 0.18))          # deep sink
    m.box("c_concrete", (xb - 0.85, (ya + yb) / 2 + 4.0, 0.45), (0.8, 1.5, 0.7))
    m.box("t_water", (xb - 0.85, (ya + yb) / 2 + 4.0, 0.95), (0.7, 1.3, 0.02))
    m.cyl("t_iron", (xb - 0.5, (ya + yb) / 2 + 4.0, 0.95), 0.03, 0.4, sides=6)             # tap
    for k in range(2):                                                    # shelves of shampoo bottles
        z_ = 1.7 + k * 0.45
        m.box("t_wood", (xb - 0.56, (ya + yb) / 2 - 3.0, z_), (0.32, 2.4, 0.04))
        for by_ in (-4.05, -3.0, -1.95):                                  # brackets: a leg down the wall, an arm, a brace
            m.box("t_iron", (xb - 0.41, (ya + yb) / 2 + by_, z_ - 0.14), (0.02, 0.035, 0.26))
            m.box("t_iron", (xb - 0.55, (ya + yb) / 2 + by_, z_ - 0.028), (0.28, 0.035, 0.016))
            m.beam("t_iron", (xb - 0.42, (ya + yb) / 2 + by_, z_ - 0.25), (xb - 0.66, (ya + yb) / 2 + by_, z_ - 0.04), 0.02)
        for j in range(8):                                                # bottles: a body, a shoulder, a neck and a cap
            bc = ("t_blue", "t_red", "g_cream", "t_green")[(j + k) % 4]
            bx_, by_ = xb - 0.56 + ((j * 7 + k * 3) % 5 - 2) * 0.012, (ya + yb) / 2 - 4.0 + j * 0.28
            bh = 0.17 + ((j * 5 + k) % 3) * 0.02
            m.cyl(bc, (bx_, by_, z_ + 0.02), 0.045, bh, sides=14)
            m.cyl(bc, (bx_, by_, z_ + 0.02 + bh), 0.045, 0.03, sides=14, r1=0.018)
            m.cyl("t_white", (bx_, by_, z_ + 0.05 + bh), 0.018, 0.035, sides=10)
            m.box("t_white", (bx_, by_, z_ + 0.02 + bh * 0.55), (0.092, 0.05, bh * 0.4))    # the label, front and back
    for x in (xa + 0.5, xb - 0.5):                                       # middle posts, braces and an eave beam
        m.box("t_wood", (x, (ya + yb) / 2, 1.85), (0.22, 0.22, 3.7))
        m.box("t_wood", (x, (ya + yb) / 2, 3.58), (0.22, yb - ya - 0.6, 0.22))
        for yy in (ya + 0.5, (ya + yb) / 2, yb - 0.5):
            for e in (-1, 1):
                if (yy == ya + 0.5 and e < 0) or (yy == yb - 0.5 and e > 0):
                    continue
                m.beam("t_wood", (x, yy, 2.7), (x, yy + e * 0.9, 3.5), 0.1)
    for k in range(5):
        xx = xa + 0.5 + k * (xb - xa - 1.0) / 4
        m.box("t_wood", (xx, (ya + yb) / 2, 3.6), (0.1, yb - ya + 0.6, 0.16))               # purlins
    for yy in (ya - 0.42, yb + 0.42):
        m.box("t_white", ((xa + xb) / 2, yy, 3.75), (xb - xa + 0.84, 0.05, 0.22))           # fascia
    slot((xa + xb) / 2 - 1.0, ya + 9.0, 1.0, 0.0, day=True)                         # a horse being washed in the middle bay


def bunkhouse(m):
    """The market's bunkhouse: a long white clapboard lodging with a porch; a night costs a few coins (make_world adds
    the inn spot at its door)."""
    cx, cy, W, D, E = 22.0, -51.0, 10.0, 16.0, 3.2
    x0, x1, y0, y1 = cx - W / 2, cx + W / 2, cy - D / 2, cy + D / 2
    T = 0.22
    wall_y(m, "t_siding", x0 + T / 2, y0, y1, 0.0, E, T, [(cy, 1.2, 2.3)])             # door on the drive side (-x)
    wall_y(m, "t_siding", x1 - T / 2, y0, y1, 0.0, E, T)
    wall_x(m, "t_siding", y0 + T / 2, x0 + T, x1 - T, 0.0, E, T)
    wall_x(m, "t_siding", y1 - T / 2, x0 + T, x1 - T, 0.0, E, T)
    m.box("t_wood", (cx, cy, 0.01), (W - 2 * T, D - 2 * T, 0.02))
    m.box("t_ceiling", (cx, cy, E + 0.1), (W, D, 0.2))
    gable_roof(m, cx, cy, W + 0.05, D + 0.05, E + 0.2, 2.6, "t_roof_red", "t_siding", over=0.5, along="y")
    for k in range(4):                                                 # windows on both long walls
        wy = y0 + 2.0 + k * 4.0
        if abs(wy - cy) < 1.2:
            continue
        for xx, sg in ((x0, -1), (x1, 1)):
            m.box("t_pane", (xx + sg * 0.02, wy, 1.7), (0.05, 1.0, 1.1))       # clear glass (t_glass draws near black)
            m.box("t_white", (xx + sg * 0.06, wy, 1.7), (0.04, 1.04, 0.05))     # meeting rail and sash bar
            m.box("t_white", (xx + sg * 0.06, wy, 1.7), (0.04, 0.05, 1.1))
            m.box("t_white", (xx + sg * 0.08, wy, 1.1), (0.14, 1.2, 0.07))     # sill
            m.box("t_wood_old", (xx + sg * 0.2, wy, 0.92), (0.22, 1.0, 0.2))   # a window box of flowers
            for q in range(4):
                m.box(("t_petal", "g_leaf")[q % 2], (xx + sg * 0.2, wy - 0.36 + q * 0.24, 1.07), (0.18, 0.2, 0.12))
            m.box("t_white", (xx + sg * 0.08, wy, 2.3), (0.08, 1.2, 0.1))
            m.box("t_green", (xx + sg * 0.09, wy - 0.75, 1.7), (0.05, 0.45, 1.2))
            m.box("t_green", (xx + sg * 0.09, wy + 0.75, 1.7), (0.05, 0.45, 1.2))
    # porch along the drive side with posts and a bench, the name board over it
    m.box("t_wood", (x0 - 1.4, cy, 0.18), (2.8, D, 0.36))
    for k in (0, 1, 3, 4):                                             # no post in front of the door and name board
        m.box("t_white", (x0 - 2.65, y0 + 0.3 + k * (D - 0.6) / 4, 1.61), (0.14, 0.14, 2.5))
    # the porch roof falls away from the wall (it used to fall toward it, so at the wall it cut through the name board
    # and hid the top of BUNKHOUSE: the user's photo): 3.35 m at the wall, 2.86 m over the posts
    m.box("t_roof_red", (x0 - 1.45, cy, 3.1), (3.1, D + 0.2, 0.12), rot=(0, math.radians(-10), 0))
    # B1956 (user, Dec 30, 2026: "Bunkhouse sign"): the board reached up to 3.1 m, into the porch roof, which cut the
    # tops off the letters. The board and its letters are smaller and sit between the door head and the roof.
    m.box("t_wood_old", (x0 - 0.14, cy, 2.56), (0.06, 3.6, 0.4))
    text_ = L["text_yaw"]
    text_(m, "BUNKHOUSE", x0 - 0.18, cy, 2.56, 0.24, "t_white", yaw=-math.pi / 2, depth=0.02)
    # a real door: white casing round the opening, a stone sill, and a green four-panel door standing open inside
    for e in (-1, 1):
        m.box("t_white", (x0 - 0.02, cy + e * 0.66, 1.15), (0.3, 0.12, 2.3))
    m.box("t_white", (x0 - 0.02, cy, 2.33), (0.3, 1.5, 0.1))
    # B1992, B1993 (user, Dec 31, 2026: "Bunkhouse entrance flickering", "something blocking me from entering bunkhouse
    # seamlessly"): the sill's top was exactly the porch top (0.36 m), so the two flickered, and past it a 34 cm drop
    # to the floor, a step back up taller than a body steps. The sill now fills only the wall's thickness, level with the
    # porch, so it no longer overlaps the boards, and a plank step inside halves the drop.
    m.box("t_stone", (x0 + T / 2, cy, 0.34), (T, 1.2, 0.04))
    m.box("t_wood", (x0 + T + 0.2, cy, 0.095), (0.4, 1.08, 0.19))
    dx_, dy_ = x0 + T + 0.6, cy + 0.57
    m.box("t_green", (dx_, dy_, 1.17), (1.14, 0.045, 2.22))
    for pz, ph in ((0.62, 0.8), (1.68, 0.9)):
        for e in (-1, 1):
            m.box("t_green", (dx_ + e * 0.27, dy_ - 0.028, pz), (0.4, 0.012, ph))
    m.cyl("g_gold", (dx_ + 0.47, dy_ - 0.06, 1.1), 0.03, 0.05, sides=10, rot=RXq(90))
    L["benches"](m, x0 - 1.8, cy + 3.2, 0.36, 1, axis='y')
    # inside: bunk beds along the walls, a stove, a table
    for k in range(3):
        for sg in (-1, 1):
            by = cy + sg * (2.6 + k * 1.9) if k < 2 else cy + sg * 6.5
            bx = x1 - T - 1.1
            m.box("t_wood", (bx, by, 0.45), (2.0, 0.95, 0.12))
            m.box("t_wood", (bx, by, 1.6), (2.0, 0.95, 0.12))
            m.box("t_blue" if (k + sg) % 2 else "t_red", (bx, by, 0.6), (1.9, 0.85, 0.16))
            m.box("t_blue" if (k + sg) % 2 == 0 else "t_red", (bx, by, 1.75), (1.9, 0.85, 0.16))
            for ex in (-0.95, 0.95):
                for ey in (-0.44, 0.44):
                    m.box("t_wood", (bx + ex, by + ey, 1.0), (0.07, 0.07, 2.0))
    m.box("g_black", (x0 + T + 0.6, y1 - 1.2, 0.5), (0.8, 0.8, 1.0))    # stove and pipe
    m.cyl("g_black", (x0 + T + 0.6, y1 - 1.2, 1.0), 0.08, 2.4, sides=8)
    L["table"](m, cx - 1.0, cy - 4.5, 0.0, w=1.6, d=0.9)
    for sg in (-1, 1):
        L["chair"](m, cx - 1.0 + sg * 1.1, cy - 4.5, 0.0, rot=sg * math.pi / 2)
    pendant(m, cx, cy - 3.0, E, drop=0.6, shade="t_iron")
    pendant(m, cx, cy + 3.0, E, drop=0.6, shade="t_iron")
    LAMPS["LM_HorseMarket"] += [(cx, cy, 2.4)]
    # B1353: the porch and roof of a lived-in bunkhouse: a rail between the porch posts (open at the door and the
    # steps), steps down, two rocking chairs, lanterns under the porch roof, the stove pipe out through the roof
    # with a cap, corner boards, a rain barrel and a boot scraper
    px = x0 - 2.65
    posts = [y0 + 0.3 + k * (D - 0.6) / 4 for k in range(5)]
    for a, b in zip(posts, posts[1:]):
        if a <= cy <= b:
            continue                                                   # the bays either side of the door stay open
        m.box("t_white", (px, (a + b) / 2, 0.95), (0.08, b - a, 0.08))  # top rail
        m.box("t_white", (px, (a + b) / 2, 0.45), (0.06, b - a, 0.06))
        for q in range(1, int((b - a) / 0.35)):
            m.box("t_white", (px, a + q * 0.35, 0.68), (0.04, 0.04, 0.5))  # balusters
    for k in range(2):                                                 # steps down from the open bay
        m.box("t_wood", (px - 0.3 - k * 0.3, cy, 0.24 - k * 0.12), (0.3, 2.4, 0.12))
    for yy in (cy - 5.2, cy + 5.8):                                    # rocking chairs
        m.box("t_wood", (x0 - 1.2, yy, 0.82), (0.5, 0.5, 0.05))
        seat_at(x0 - 1.2, yy, 0.845, -1.0, 0.0, 0.5, 0.5, 0.485)                     # B1444: a rocking chair
        m.box("t_wood", (x0 - 0.95, yy, 1.2), (0.05, 0.5, 0.75), rot=(0, math.radians(-12), 0))
        for e in (-1, 1):
            m.box("t_wood", (x0 - 1.2, yy + e * 0.24, 0.55), (0.04, 0.04, 0.5))
            m.box("t_wood", (x0 - 1.25, yy + e * 0.24, 0.43), (0.8, 0.04, 0.06), rot=(0, math.radians(4), 0))   # rocker
            m.box("t_wood", (x0 - 1.2, yy + e * 0.27, 1.02), (0.5, 0.05, 0.05))                                 # arm
    for yy in (cy - 3.0, cy + 3.0):                                    # lanterns hung under the porch roof
        m.box("t_iron", (x0 - 1.4, yy, 2.62), (0.02, 0.02, 0.3))
        m.box("g_black", (x0 - 1.4, yy, 2.4), (0.2, 0.2, 0.06))
        m.box("lamp_bulb", (x0 - 1.4, yy, 2.25), (0.16, 0.16, 0.24))
    m.cyl("g_black", (x0 + T + 0.6, y1 - 1.2, 3.4), 0.08, 3.0, sides=8)   # stove pipe up through the roof
    m.cyl("g_black", (x0 + T + 0.6, y1 - 1.2, 6.4), 0.22, 0.2, sides=8, r1=0.05)
    for xx in (x0, x1):
        for yy in (y0, y1):
            m.box("t_white", (xx, yy, E / 2), (0.3, 0.3, E))           # corner boards
    m.cyl("t_wood", (x0 - 0.4, y0 - 0.6, 0.0), 0.32, 0.95, sides=14)   # rain barrel under the eave
    for z_ in (0.15, 0.8):
        m.cyl("t_iron", (x0 - 0.4, y0 - 0.6, z_), 0.325, 0.04, sides=14)
    m.box("t_iron", (px - 1.0, cy + 1.6, 0.12), (0.3, 0.06, 0.24))      # boot scraper by the steps


def round_pen(m, cx=-5.0, cy=46.0, r=8.5):
    """A round pen for lunging and trying out a horse: sand, steel panels on posts, one hinged gate."""
    m.cyl("t_arena", (cx, cy, 0.0), r, 0.035, sides=28)
    N = 18
    for k in range(N):
        a0, a1 = 2 * math.pi * k / N, 2 * math.pi * (k + 1) / N
        p0 = (cx + r * math.cos(a0), cy + r * math.sin(a0))
        p1 = (cx + r * math.cos(a1), cy + r * math.sin(a1))
        m.box("t_iron", (p0[0], p0[1], 0.85), (0.09, 0.09, 1.7))
        if k == 13:                                                    # the gate, toward the drive
            tube_gate(m, p0, math.atan2(p1[1] - p0[1], p1[0] - p0[0]), w=math.hypot(p1[0] - p0[0], p1[1] - p0[1]) - 0.1, open_deg=-35.0)
            continue
        mx, my = (p0[0] + p1[0]) / 2, (p0[1] + p1[1]) / 2
        Lk = math.hypot(p1[0] - p0[0], p1[1] - p0[1])
        yaw = math.atan2(p1[1] - p0[1], p1[0] - p0[0])
        for z in (0.3, 0.65, 1.0, 1.35, 1.65):
            m.box("t_iron", (mx, my, z), (Lk, 0.05, 0.05), rot=(0, 0, yaw))
    # B1356: a worn track of darker sand round the inside of the rail, panel feet and pins at each post, a raised
    # viewing stand with a bench and rail outside, a mounting block and a lunge whip by the gate
    m.cyl("t_sawdust", (cx, cy, 0.036), r - 0.3, 0.004, sides=28)
    m.cyl("t_arena", (cx, cy, 0.04), r - 2.1, 0.004, sides=28)
    for k in range(N):
        a0 = 2 * math.pi * k / N
        px, py = cx + r * math.cos(a0), cy + r * math.sin(a0)
        m.box("t_iron", (px, py, 0.03), (0.5, 0.12, 0.06), rot=(0, 0, a0))
        m.box("t_iron", (px, py, 1.82), (0.11, 0.11, 0.06))
    sa = math.radians(60.0)                                                # the viewing stand, away from the gate
    vx, vy = cx + (r + 2.2) * math.cos(sa), cy + (r + 2.2) * math.sin(sa)
    m.box("t_wood_old", (vx, vy, 0.6), (3.6, 2.4, 0.1), rot=(0, 0, sa + math.pi / 2))
    for e in (-1, 1):
        for f in (-1, 1):
            ox = vx + e * 1.6 * math.cos(sa + math.pi / 2) + f * 1.0 * math.cos(sa)
            oy = vy + e * 1.6 * math.sin(sa + math.pi / 2) + f * 1.0 * math.sin(sa)
            m.box("t_wood", (ox, oy, 0.55), (0.12, 0.12, 1.1 if f < 0 else 2.0))
    ox, oy = vx + 1.0 * math.cos(sa), vy + 1.0 * math.sin(sa)
    m.box("t_wood", (ox, oy, 1.65), (0.1, 3.4, 0.1), rot=(0, 0, sa))
    m.box("t_wood", (ox, oy, 1.1), (0.08, 3.4, 0.08), rot=(0, 0, sa))
    m.box("t_wood", (vx + 0.3 * math.cos(sa), vy + 0.3 * math.sin(sa), 1.05), (0.4, 3.0, 0.07), rot=(0, 0, sa))
    bx_, by_, tx_, ty_ = vx + 0.3 * math.cos(sa), vy + 0.3 * math.sin(sa), -math.sin(sa) * 1.2, math.cos(sa) * 1.2
    seats_along(bx_ - tx_, by_ - ty_, bx_ + tx_, by_ + ty_, 1.085, -math.cos(sa), -math.sin(sa), 0.4, 0.435)   # B1444
    m.box("t_wood", (vx + 0.48 * math.cos(sa), vy + 0.48 * math.sin(sa), 1.3), (0.05, 3.0, 0.4), rot=(0, 0, sa))
    for i in range(3):                                                    # steps up from the ground
        sx = vx - (1.4 + 0.3 * i) * math.cos(sa)
        sy = vy - (1.4 + 0.3 * i) * math.sin(sa)
        m.box("t_wood_old", (sx, sy, 0.45 - 0.15 * i), (0.3, 1.0, 0.06), rot=(0, 0, sa))
    m.box("t_stone", (cx - 7.4, cy + 2.6, 0.2), (0.9, 0.7, 0.4))           # mounting block, two steps
    m.box("t_stone", (cx - 7.65, cy + 2.6, 0.5), (0.4, 0.7, 0.2))
    ga = 2 * math.pi * 12.5 / N                                           # a lunge whip leaning by the gate
    gx, gy = cx + (r - 0.08) * math.cos(ga), cy + (r - 0.08) * math.sin(ga)
    m.beam("g_black", (gx, gy, 0.1), (gx, gy, 1.75), 0.015)
    slot(cx + 1.5, cy - 2.0, -0.8, 0.6, day=True)


def farrier_shed(m, cx=-6.0, cy=26.0):
    """The farrier's and vet's open-fronted shed: an anvil, a forge, shoes on the wall, cross ties."""
    W, D, E = 9.0, 6.0, 3.4
    wall_x(m, "t_wood_old", cy + D / 2 - 0.1, cx - W / 2, cx + W / 2, 0.0, E, 0.2)
    wall_y(m, "t_wood_old", cx - W / 2 + 0.1, cy - D / 2, cy + D / 2 - 0.2, 0.0, E, 0.2)
    wall_y(m, "t_wood_old", cx + W / 2 - 0.1, cy - D / 2, cy + D / 2 - 0.2, 0.0, E, 0.2)
    m.box("t_corr", (cx, cy, E + 0.25), (W + 0.8, D + 0.8, 0.1), rot=(math.radians(-5), 0, 0))
    m.box("t_timber", (cx, cy, E + 0.25 - 0.058), (W + 0.7, D + 0.7, 0.01), rot=(math.radians(-5), 0, 0))   # B1089: sheathing
    for sx in (-1, 1):
        m.box("t_wood", (cx + sx * (W / 2 - 0.1), cy - D / 2, E / 2), (0.2, 0.2, E))
    m.box("c_concrete", (cx, cy, 0.02), (W, D, 0.04))
    m.box("g_black", (cx + 2.6, cy + 1.6, 0.4), (1.2, 1.0, 0.8))       # forge
    m.box("g_ember", (cx + 2.6, cy + 1.6, 0.81), (0.6, 0.5, 0.03))
    m.cyl("g_black", (cx + 2.6, cy + 2.2, 0.8), 0.12, 2.8, sides=8)
    m.box("t_wood_old", (cx + 0.6, cy + 0.4, 0.3), (0.45, 0.45, 0.6))   # anvil on its stump
    m.box("g_black", (cx + 0.6, cy + 0.4, 0.72), (0.7, 0.22, 0.24))
    for k in range(10):                                                 # horseshoes on the back wall
        m.box("t_iron", (cx - 3.6 + (k % 5) * 0.4, cy + D / 2 - 0.22, 2.0 - (k // 5) * 0.4), (0.18, 0.03, 0.2))
    for sx in (-1, 1):                                                  # cross-tie posts
        m.box("t_wood", (cx - 1.8 + sx * 1.3, cy - 0.6, 1.0), (0.18, 0.18, 2.0))
        m.beam("g_black", (cx - 1.8 + sx * 1.25, cy - 0.6, 1.5), (cx - 1.8 + sx * 0.4, cy - 0.6, 1.3), 0.02)
    m.box("t_wood_old", (cx, cy - D / 2 - 0.1, E - 0.3), (5.2, 0.08, 0.6))
    text(m, "FARRIER AND VET", cx, cy - D / 2 - 0.16, E - 0.3, 0.32, "t_white", depth=0.02)
    # B1087: board-and-batten walls, a lean roof with rafters, fascia and a forge chimney through it, so the shed no
    # longer reads as a plank box under a slab; a quench tub, a water barrel, a tool rack and a shoeing box
    for xw, sg in ((cx - W / 2, -1), (cx + W / 2, 1)):                 # battens on the two side walls
        for k in range(int(D / 0.6)):
            m.box("t_wood", (xw + sg * 0.03, cy - D / 2 + 0.3 + k * 0.6, E / 2), (0.05, 0.07, E))
    for k in range(int(W / 0.6)):                                       # and on the back wall
        m.box("t_wood", (cx - W / 2 + 0.3 + k * 0.6, cy + D / 2 + 0.03, E / 2), (0.07, 0.05, E))
    zr = lambda yy: E + 0.25 - (yy - cy) * math.tan(math.radians(5))   # the roof's underside line
    for k in range(9):                                                  # rafters under the sheets, tails out front
        xx = cx - W / 2 - 0.2 + k * (W + 0.4) / 8
        m.beam("t_wood", (xx, cy + D / 2 + 0.35, zr(cy + D / 2 + 0.35) - 0.12), (xx, cy - D / 2 - 0.35, zr(cy - D / 2 - 0.35) - 0.12), 0.08, 0.16)
    m.box("t_white", (cx, cy - D / 2 - 0.42, zr(cy - D / 2 - 0.4)), (W + 0.84, 0.05, 0.22))   # fascia boards
    m.box("t_white", (cx, cy + D / 2 + 0.42, zr(cy + D / 2 + 0.4)), (W + 0.84, 0.05, 0.22))
    for sx in (-1, 1):
        m.box("t_white", (cx + sx * (W / 2 + 0.42), cy, E + 0.25), (0.05, D + 0.84, 0.22), rot=(math.radians(-5), 0, 0))
        m.box("t_white", (cx + sx * (W / 2 + 0.01), cy - D / 2 - 0.02, E / 2), (0.24, 0.06, E))   # corner boards
    m.cyl("g_black", (cx + 2.6, cy + 2.2, 3.6), 0.13, 1.4, sides=10)       # forge chimney through the roof, a cap
    m.cyl("g_black", (cx + 2.6, cy + 2.2, 5.0), 0.3, 0.25, sides=10, r1=0.05)
    m.cyl("t_iron", (cx + 2.6, cy + 2.2, 3.62), 0.25, 0.06, sides=10)       # flashing
    m.cyl("t_wood", (cx + 1.6, cy + 1.9, 0.0), 0.36, 0.55, sides=14)        # quench tub by the forge
    m.cyl("t_water", (cx + 1.6, cy + 1.9, 0.5), 0.32, 0.02, sides=14)
    m.cyl("t_iron", (cx + 1.6, cy + 1.9, 0.44), 0.365, 0.04, sides=14)
    m.cyl("t_wood", (cx + W / 2 + 0.6, cy - 2.0, 0.0), 0.32, 0.95, sides=14)   # rain barrel at the corner
    for z_ in (0.15, 0.8):
        m.cyl("t_iron", (cx + W / 2 + 0.6, cy - 2.0, z_), 0.325, 0.04, sides=14)
    m.box("t_wood", (cx - W / 2 + 0.25, cy + 0.6, 1.6), (0.08, 2.2, 0.1))   # tool rack: tongs, rasps, hammers
    for k in range(8):
        m.box(("g_black", "t_iron")[k % 2], (cx - W / 2 + 0.3, cy - 0.3 + k * 0.26, 1.3), (0.03, 0.05, 0.55))
    m.box("t_wood_old", (cx - 0.6, cy + 1.3, 0.3), (0.7, 0.4, 0.3))           # the farrier's shoeing box
    m.box("t_wood", (cx - 0.6, cy + 1.3, 0.55), (0.06, 0.06, 0.25))
    m.box("t_wood", (cx - 0.6, cy + 1.3, 0.67), (0.4, 0.05, 0.04))
    for k in range(4):
        m.box("t_iron", (cx - 0.85 + k * 0.17, cy + 1.3, 0.46), (0.12, 0.3, 0.02))


def details(m):
    """Second pass (B1080): the small things a working market has, so the grounds don't read as clean boxes."""
    # gutters and downspouts on the sale hall and the barns
    for x0, x1, y0, y1, e in ((-56.0, -20.0, -36.0, 12.0, 7.5), (7.7, 20.3, -36.0, 12.0, 3.8), (28.7, 41.3, -36.0, 12.0, 3.8)):
        for xx, sg in ((x0, -1), (x1, 1)):
            m.box("t_iron", (xx + sg * 0.55, (y0 + y1) / 2, e - 0.05), (0.16, y1 - y0 + 1.0, 0.14))
            for yy in (y0 + 0.4, y1 - 0.4):
                m.box("t_iron", (xx + sg * 0.12, yy, e / 2), (0.1, 0.1, e))
        for yy, sg in ((y0, -1), (y1, 1)):                          # a gooseneck lamp over each end door
            cx = (x0 + x1) / 2
            m.beam("g_black", (cx, yy + sg * 0.05, e - 0.2 if e < 5 else 4.9), (cx, yy + sg * 0.6, e + 0.1 if e < 5 else 5.2), 0.05)
            m.cyl("g_black", (cx, yy + sg * 0.65, (e if e < 5 else 5.1) - 0.15), 0.25, 0.18, sides=10, r1=0.05)
            m.box("lamp_bulb", (cx, yy + sg * 0.65, (e if e < 5 else 5.1) - 0.17), (0.18, 0.18, 0.03))
    for cx in (14.0, 35.0):                                          # hay loft doors in the barn gables
        for yy, sg in ((-36.0, -1), (12.0, 1)):
            m.box("t_white", (cx, yy + sg * 0.12, 5.55), (1.5, 0.06, 1.3))
            m.box("t_siding_red", (cx, yy + sg * 0.15, 5.55), (1.3, 0.05, 1.1))
            m.beam("t_white", (cx - 0.6, yy + sg * 0.18, 5.05), (cx + 0.6, yy + sg * 0.18, 6.05), 0.06)
            m.box("t_iron", (cx, yy + sg * 0.7, 6.55), (0.08, 1.2, 0.08))   # hay hook beam
    # a flag pole and a chalk "sale today" board at the gate, a mounting block, wheelbarrows, saddles on rails
    m.cyl("t_white", (9.5, -60.0, 0.0), 0.07, 9.0, sides=8, r1=0.04)
    m.box("t_red", (9.5, -59.1, 8.2), (0.02, 1.7, 1.0))
    m.box("t_white", (9.5, -59.1, 8.2), (0.025, 1.6, 0.2))
    # B1955 (user, Dec 30, 2026: "Sign illegible"): chalked words, where four white bars stood in for writing. Sign
    # lettering is never under 20 cm (B1425), so the board grew to hold four short lines: 2.6 m wide on two posts.
    for e in (-1, 1):
        m.box("t_wood_old", (-8.0, -58.5 + e * 1.3, 1.25), (0.12, 0.12, 2.5))
    m.box("t_wood_old", (-8.0, -58.5, 1.2), (0.06, 2.5, 2.2))
    m.box("g_black", (-8.04, -58.5, 0.95), (0.03, 2.3, 1.5))
    L["text_yaw"](m, "SALE TODAY", -8.06, -58.5, 2.0, 0.2, "t_white", yaw=math.pi / 2, depth=0.01)
    for k, line in enumerate(("RING OPEN", "ON SHOW NOW", "BUY BESIDE", "ANY HORSE")):
        L["text_yaw"](m, line, -8.07, -58.5, 1.45 - k * 0.34, 0.2, "t_white", yaw=math.pi / 2, depth=0.008)
    for k in range(3):                                                # mounting block steps by the arena gate
        m.box("t_wood_old", (7.0, 26.0 + k * 0.0, 0.2 + 0.2 * k), (0.9, 0.9 - 0.3 * k, 0.4 + 0.0))
    for (wx, wy, wr) in ((24.0, -37.5, 0.4), (-22.0, 14.5, -0.8), (45.0, 13.0, 1.9)):
        # B1950: the pressed steel barrow of wheelbarrow.py, with hay in it (B1357's was flat boards and a wheel beside them)
        wheelbarrow(m, wx, wy, 0.0, wr, load="t_hay")
    for k, (sx, sy) in enumerate(((-41.0, 22.0), (-41.0, 30.0), (-41.0, 50.0), (-21.0, 25.0), (-21.0, 55.0))):
        # B1382: horse blankets draped over the top rail (were one thick slab): a fold over the rail, a panel
        # hanging down each side at a slight angle, a pale binding along the hem and two belly straps
        bm = ("t_red", "t_blue", "t_green", "g_leather", "t_blue")[k]
        m.box(bm, (sx, sy, 1.47), (0.16, 1.4, 0.03))
        for e in (-1, 1):
            m.box(bm, (sx + e * 0.105, sy, 1.12), (0.025, 1.4, 0.7), rot=(0, e * 0.07, 0))
            m.box("t_canvas", (sx + e * 0.135, sy, 0.79), (0.03, 1.4, 0.05), rot=(0, e * 0.07, 0))
        for q in (-0.35, 0.35):
            m.box("t_leather", (sx + 0.125, sy + q, 1.1), (0.012, 0.05, 0.6), rot=(0, 0.07, 0))
    for k, (sx, sy) in enumerate(((10.0, 36.0), (10.0, 40.0), (10.0, 52.0))):
        saddle(m, sx, sy, 1.44, "g_leather")                                # B1382: real saddles on the arena rail
    # manure heap with a fork in it, behind the hay barn, and a feed bin row by the barns
    m.cyl("g_soil", (58.0, -38.5, 0.0), 2.2, 1.1, sides=12, r1=0.5)
    m.beam("t_wood", (57.5, -38.0, 0.9), (57.0, -37.3, 2.2), 0.04)
    for k in range(4):
        m.box("t_iron", (24.6, -30.0 + k * 1.0, 0.45), (0.7, 0.85, 0.9))
        m.box("t_trim", (24.6, -30.0 + k * 1.0, 0.92), (0.75, 0.9, 0.05))
        m.box("t_iron", (24.6 + 0.37, -30.0 + k * 1.0, 0.75), (0.03, 0.18, 0.06))   # B1357: a latch and a name plate
        m.box("t_white", (24.6 + 0.36, -30.0 + k * 1.0, 0.5), (0.02, 0.45, 0.16))
        for e in (-1, 1):                                              # hinges at the back
            m.box("g_black", (24.6 - 0.36, -30.0 + k * 1.0 + e * 0.3, 0.93), (0.06, 0.08, 0.04))


def saddle(m, x, y, z, mat):
    """A saddle sitting astride a bar along y: seat, raised pommel and cantle, skirts and flaps hanging both sides,
    and the stirrups on their leathers."""
    m.box(mat, (x, y, z + 0.05), (0.36, 0.5, 0.06))
    m.box(mat, (x, y + 0.27, z + 0.12), (0.26, 0.08, 0.14), rot=(0.35, 0, 0))   # pommel
    m.box(mat, (x, y - 0.27, z + 0.14), (0.34, 0.07, 0.16), rot=(-0.4, 0, 0))   # cantle
    for s_ in (-1, 1):
        m.box(mat, (x + s_ * 0.2, y, z - 0.12), (0.03, 0.52, 0.36), rot=(0, s_ * 0.22, 0))     # skirt and flap
        m.box("t_leather", (x + s_ * 0.25, y + 0.05, z - 0.42), (0.02, 0.04, 0.42))
        m.box("t_iron", (x + s_ * 0.26, y + 0.05, z - 0.66), (0.04, 0.12, 0.08))


def stall_tent(m, tx, ty, kind, paint, w=3.4, d=3.2, eave=2.3, rise=0.8):
    """A trader's canopy facing the drive (+x): four iron posts, a striped pitched canvas roof with a painted valance
    naming the trade, a canvas back wall, a trestle table under a cloth and the goods of that trade."""
    hd, hw = d / 2, w / 2
    for px in (tx - hd, tx + hd):
        for py in (ty - hw, ty + hw):
            m.cyl("t_iron", (px, py, 0.0), 0.04, eave, sides=8)
    ang = math.atan2(rise, hd)
    sl = math.hypot(hd, rise) + 0.12
    for s_ in (-1, 1):
        for k in range(4):                                             # four stripes down each slope
            m.box(("t_canvas", paint)[k % 2], (tx + s_ * hd / 2, ty - hw - 0.1 + (k + 0.5) * (w + 0.2) / 4, eave + rise / 2),
                  (sl, (w + 0.2) / 4, 0.03), rot=(0, s_ * ang, 0))
    m.box("t_iron", (tx, ty, eave + rise), (0.06, w + 0.2, 0.06))       # ridge pole
    m.box(paint, (tx + hd + 0.05, ty, eave - 0.12), (0.02, w + 0.2, 0.34))   # valance with the trade on it
    L["text_yaw"](m, kind, tx + hd + 0.07, ty, eave - 0.12, 0.2, "t_white", yaw=math.pi / 2, depth=0.01)
    for s_ in (-1, 1):
        m.box(paint, (tx, ty + s_ * (hw + 0.1), eave - 0.12), (d + 0.1, 0.02, 0.34))
    m.box("t_canvas", (tx - hd, ty, eave / 2), (0.02, w, eave))           # back wall
    # the trestle table under a cloth, near the front
    m.box("t_wood", (tx + 0.7, ty, 0.78), (0.9, w - 0.6, 0.05))
    m.box(paint, (tx + 1.16, ty, 0.55), (0.02, w - 0.5, 0.42))
    for py in (ty - hw + 0.45, ty + hw - 0.45):
        m.beam("t_wood", (tx + 0.35, py, 0.0), (tx + 1.05, py, 0.76), 0.05)
        m.beam("t_wood", (tx + 1.05, py, 0.0), (tx + 0.35, py, 0.76), 0.05)
    tz = 0.805
    if kind == "TACK":
        m.box("t_wood", (tx - 0.75, ty, 1.0), (0.12, w - 0.6, 0.12))       # a saddle rack: three saddles astride a bar
        for k in range(3):
            saddle(m, tx - 0.75, ty - 1.0 + k * 1.0, 1.06, ("g_leather", "t_leather", "g_black")[k])
        for k in range(4):                                             # girths, pads and tins on the table
            yy = ty - 1.1 + k * 0.72
            m.box(("t_canvas", "g_leather", "t_red", "t_leather")[k], (tx + 0.7, yy, tz + 0.03), (0.55, 0.5, 0.05))
            m.cyl("t_iron", (tx + 0.95, yy + 0.15, tz + 0.06), 0.06, 0.07, sides=10)
        m.box("t_iron", (tx - hd + 0.1, ty, 1.9), (0.04, w - 0.4, 0.04))  # bridles on a rail on the back wall
        for k in range(6):
            yy = ty - hw + 0.5 + k * (w - 1.0) / 5
            m.box("t_leather", (tx - hd + 0.13, yy, 1.55), (0.02, 0.05, 0.7))
            m.box("t_iron", (tx - hd + 0.14, yy, 1.22), (0.02, 0.12, 0.02))
    elif kind == "FEED":
        for k in range(3):                                             # sacks on the table, a stack and buckets
            m.box("t_canvas", (tx + 0.7, ty - 1.0 + k * 1.0, tz + 0.14), (0.45, 0.7, 0.26))
        for r_ in range(3):
            for k in range(3 - r_):
                m.box(("t_sail", "t_canvas")[(r_ + k) % 2], (tx - 0.9, ty - 0.8 + k * 0.8 + r_ * 0.4, 0.14 + r_ * 0.27), (0.55, 0.75, 0.26))
        for k in range(4):
            m.cyl(("t_blue", "t_red", "t_green", "t_blue")[k], (tx + 0.2, ty + hw - 0.4, 0.0 + k * 0.05), 0.17, 0.3, sides=12, r1=0.2)
    elif kind == "BLANKETS":
        cols = ("t_red", "t_blue", "t_green", "g_leather", "t_canvas")
        for k in range(3):                                             # folded stacks on the table
            for j in range(4):
                m.box(cols[(k + j) % 5], (tx + 0.7, ty - 1.0 + k * 1.0, tz + 0.03 + j * 0.065), (0.6, 0.75, 0.06))
        m.box("t_iron", (tx - 1.0, ty, 1.5), (0.04, w - 0.4, 0.04))       # a rail of blankets hung to show
        for k in range(4):
            m.box(cols[k], (tx - 1.0, ty - 1.2 + k * 0.8, 1.0), (0.03, 0.7, 1.0))
    elif kind == "BOOTS":
        for k in range(5):                                             # pairs of riding boots and a shelf of them
            for j in (0, 1):
                m.box(("g_black", "g_leather")[k % 2], (tx + 0.7 - 0.05 + j * 0.13, ty - 1.2 + k * 0.6, tz + 0.2), (0.1, 0.12, 0.4))
        for z_ in (0.5, 1.1):
            m.box("t_wood", (tx - 1.2, ty, z_), (0.3, w - 0.6, 0.04))
            for k in range(6):
                m.box(("g_leather", "g_black")[k % 2], (tx - 1.2, ty - 1.2 + k * 0.48, z_ + 0.22), (0.12, 0.2, 0.4))
    else:                                                               # ROPES: coiled lead ropes and halters
        for k in range(6):
            m.cyl(("t_rope", "t_red", "t_blue")[k % 3], (tx + 0.7 + (k % 2) * 0.2 - 0.1, ty - 1.2 + k * 0.48, tz), 0.17, 0.07, sides=14)
        m.box("t_iron", (tx - hd + 0.1, ty, 1.9), (0.04, w - 0.4, 0.04))
        for k in range(7):
            yy = ty - hw + 0.45 + k * (w - 0.9) / 6
            m.box(("t_rope", "t_red", "t_blue")[k % 3], (tx - hd + 0.14, yy, 1.5), (0.03, 0.22, 0.75))


def drive_traders(m):
    """B1083: the drive between the sale hall and the barns, which was a wide bare strip, gets a row of traders'
    canopies on the hall side (kept clear of the hall's two side doors), barrels and feed bins, benches against the
    hall wall, and hitching rails with water troughs on the barn side, where riders tie up their horses."""
    for (ty, kind, paint) in ((-32.5, "TACK", "t_red"), (-21.5, "FEED", "t_green"), (-15.5, "BLANKETS", "t_blue"),
                              (-9.5, "BOOTS", "t_red"), (4.0, "ROPES", "t_green")):
        stall_tent(m, -9.6, ty, kind, paint)
    for (bx_, by_) in ((-7.6, -29.5), (-7.4, -24.2), (-7.6, -6.2), (-7.5, 0.8), (-11.6, -35.6)):   # barrels
        m.cyl("t_wood", (bx_, by_, 0.0), 0.3, 0.9, sides=14)
        for z_ in (0.12, 0.74):
            m.cyl("t_iron", (bx_, by_, z_), 0.305, 0.04, sides=14)
    L["benches"](m, -18.6, -20.0, 0.0, 3, gap=5.6, axis='y', w=1.8)
    L["benches"](m, -18.6, 2.8, 0.0, 2, gap=3.0, axis='y', w=1.8)
    for (y0_, y1_) in ((-33.0, -21.0), (-10.0, 6.0)):                   # hitching rails along the barn side
        n = int((y1_ - y0_) / 3.0)
        for k in range(n + 1):
            yy = y0_ + k * (y1_ - y0_) / n
            m.box("t_wood_old", (5.7, yy, 0.6), (0.16, 0.16, 1.2))
        m.box("t_wood_old", (5.7, (y0_ + y1_) / 2, 1.12), (0.12, y1_ - y0_ + 0.3, 0.12))
        for k in range(n):
            if k % 2 == 0:                                             # tie rings and a lead rope left on some
                yy = y0_ + (k + 0.5) * (y1_ - y0_) / n
                m.box("t_iron", (5.62, yy, 1.0), (0.02, 0.1, 0.1))
                m.box("t_rope", (5.6, yy, 0.82), (0.03, 0.04, 0.4))
        ym = (y0_ + y1_) / 2                                          # a water trough in front of each rail
        m.box("t_iron", (6.6, ym, 0.3), (0.7, 2.4, 0.6))
        m.box("t_water", (6.6, ym, 0.56), (0.6, 2.3, 0.02))
        m.box("t_trim", (6.6, ym, 0.61), (0.76, 2.46, 0.04))
    # B1084: three horses for sale tied at the rails, heads to the rail, so the lane has horses in it as well
    for yy in (-30.0, -24.0, -2.0):
        slot(4.4, yy, 1.0, 0.0, day=True)


def gate(m):
    y = -FENCE
    for sx in (-1, 1):
        x = sx * 6.6
        m.box("t_brick", (x, y, 1.3), (1.2, 1.2, 2.6))                 # brick piers with stone caps
        m.box("t_stone", (x, y, 2.66), (1.4, 1.4, 0.14))
        m.box("t_wood_old", (x, y, 4.5), (0.45, 0.45, 3.8))           # timber posts above
        # B1381: a carriage lantern on a scrolled bracket (was a box), a ball finial cap, and an open wrought
        # iron gate leaf folded back against the fence
        m.beam("g_black", (x, y - 0.6, 2.4), (x, y - 1.0, 2.75), 0.04)
        m.box("g_black", (x, y - 0.8, 2.82), (0.04, 0.45, 0.04))
        m.cyl("g_black", (x, y - 1.0, 2.6), 0.13, 0.04, sides=8)
        m.cyl("lamp_bulb", (x, y - 1.0, 2.64), 0.1, 0.32, sides=8)
        m.cyl("g_black", (x, y - 1.0, 2.96), 0.15, 0.12, sides=8, r1=0.03)
        hx = x + sx * 0.6                                              # gate leaf hinged on the pier, swung open
        for k in range(9):
            m.box("g_black", (hx + sx * (0.2 + k * 0.38), y + 0.75, 1.0 + 0.12 * math.sin(k / 8 * math.pi)), (0.03, 0.03, 1.9 + 0.24 * math.sin(k / 8 * math.pi)))
            m.cyl("g_black", (hx + sx * (0.2 + k * 0.38), y + 0.75, 1.95 + 0.24 * math.sin(k / 8 * math.pi)), 0.04, 0.12, sides=6, r1=0.0)
        for zz in (0.15, 1.6):
            m.box("g_black", (hx + sx * 1.62, y + 0.75, zz), (3.3, 0.04, 0.05))
        m.beam("t_wood_old", (x, y, 5.4), (x - sx * 1.6, y, 6.4), 0.2)
    m.box("t_wood_old", (0, y, 6.5), (15.6, 0.5, 0.5))
    m.box("t_wood", (0, y - 0.1, 5.35), (12.0, 0.14, 1.5))
    text(m, "CITY HORSE MARKET", 0, y - 0.18, 5.35, 0.7, "t_white", depth=0.05)
    m.box("t_wood", (0, y + 0.1, 5.35), (12.0, 0.1, 1.5))
    for sx in (-1, 1):                                                 # an iron horseshoe over each pier
        # B1381: a big wrought-iron horseshoe, open end up for luck (was two boxes meant as horse heads)
        hx, hz, R = sx * 7.15, 7.25, 0.42
        pts = [(hx + R * math.cos(math.radians(a)), hz + R * math.sin(math.radians(a))) for a in range(-250, 71, 20)]
        for (ax_, az), (bx_, bz) in zip(pts, pts[1:]):
            m.beam("g_black", (ax_, y, az), (bx_, y, bz), 0.11)
        for (ax_, az) in (pts[0], pts[-1]):
            m.box("g_black", (ax_, y, az + 0.04), (0.16, 0.12, 0.08))     # the calkins at the heels
        m.box("g_black", (hx, y, 6.82), (0.06, 0.06, 0.12))               # a stub to the beam
    for sx in (-1, 1):                                                 # stone ball finials on the piers
        m.cyl("t_stone", (sx * 6.6, -FENCE, 2.73), 0.2, 0.08, sides=10)


def grounds(m):
    m.box("c_pave", (0, 0, -0.1), (2 * HALF, 2 * HALF, 0.2))           # the sidewalk round the outside
    m.box("t_yard", (0, 0, 0.004), (2 * FENCE, 2 * FENCE, 0.008))
    m.box("t_gravel", (0, -24.0, 0.009), (9.0, 80.0, 0.012))                # the drive from the gate to the lane
    m.box("t_gravel", (-5.0, -53.0, 0.010), (14.0, 14.0, 0.012))           # in front of the office
    m.box("t_gravel", (27.0, 17.5, 0.010), (42.0, 6.0, 0.012))             # the lane between the barns and the arena
    m.box("t_gravel", (-10.0, 13.0, 0.010), (20.0, 6.0, 0.012))            # to the paddock alley
    # the perimeter fence, the gate at the front and a small walk-in gate toward the Horse and Rider Plaza (north)
    F = FENCE
    board_fence(m, (-F, -F), (F, -F), gaps=[(F - 6.0, F + 6.0)])
    board_fence(m, (F, -F), (F, F))
    board_fence(m, (F, F), (-F, F))
    board_fence(m, (-F, F), (-F, -F), gaps=[(F + 24.0, F + 28.0)])
    for sx in (-1, 1):
        m.box("t_brick", (-F, sx * 0.0 + (-26.0 + sx * 2.3), 0.9), (0.6, 0.6, 1.8))
    # B1351: along the streets the fence stands on a stone footing between brick piers with stone caps, a lamp
    # globe on every other pier, so the market's edge reads as a city frontage, not a paddock rail
    for side in range(4):
        for k in range(9):
            t = -F + k * F / 4                                         # every 16 m, corners included
            x, y = ((t, -F), (F, t), (t, F), (-F, t))[side]
            if side == 0 and abs(x) < 8.0:
                continue                                               # the main gate's own piers stand here
            if side == 3 and 34.5 < y < 41.5:
                continue                                               # the walk-in gate
            if side > 0 and abs(t) == F:
                continue                                               # each corner once
            m.box("t_brick", (x, y, 0.95), (0.62, 0.62, 1.9))
            m.box("t_stone", (x, y, 1.96), (0.78, 0.78, 0.12))
            m.box("t_stone", (x, y, 0.15), (0.74, 0.74, 0.3))
            if k % 2 == 0:
                m.cyl("g_black", (x, y, 2.02), 0.1, 0.18, sides=8)
                m.box("lamp_bulb", (x, y, 2.32), (0.26, 0.26, 0.3))
                m.box("g_black", (x, y, 2.5), (0.3, 0.3, 0.05))
    for (cx_, cy_, sx_, sy_) in ((-F / 2 - 3.3, -F, F - 6.6, 0.32), (F / 2 + 3.3, -F, F - 6.6, 0.32),
                                 (F, 0.0, 0.32, 2 * F), (0.0, F, 2 * F, 0.32),
                                 (-F, -14.0, 0.32, 2 * F - 28.0 + 0.0), (-F, 52.5, 0.32, 23.0)):
        m.box("t_stone", (cx_, cy_, 0.12), (sx_, sy_, 0.24))           # the footing under the boards
    gate(m)


@landmark("LM_HorseMarket", "City Horse Market")
def horse_market(m):
    grounds(m)
    sale_hall(m)
    LAMPS.setdefault("LM_HorseMarket", [])
    stable_barn(m, 14.0, -36.0, 12.0, 14.0, "STABLES", {(-1, 1), (-1, 4), (1, 2), (1, 6), (-1, 8), (1, 10)})
    stable_barn(m, 35.0, -36.0, 12.0, 35.0, "SALE BARN", {(-1, 0), (1, 3), (-1, 5), (1, 7), (-1, 9), (1, 11)})
    paddocks(m)
    arena(m)
    hay_barn(m)
    wash_racks(m)
    bunkhouse(m)
    round_pen(m)
    farrier_shed(m)
    details(m)
    drive_traders(m)
    for (tx, ty, yaw, paint) in ((-52.0, -56.0, 0.0, "t_white"), (-52.0, -48.0, 0.0, "t_galv"),
                                 (-40.0, -58.0, 0.0, "t_white"), (44.0, -58.0, math.pi, "t_green"),
                                 (44.0, -50.0, math.pi, "t_white"), (52.0, 18.0, math.pi / 2, "t_white")):
        trailer(m, tx, ty, yaw, paint)
    # B1389: the open ground in front of the farrier's shed and by the arena corner was bare: a loaded hay wagon, a
    # muck heap with a fork, and a few loose bales
    hay_wagon(m, 3.6, 19.6, 0.35)
    hay_wagon(m, 10.5, 16.0, -1.2)
    HX, HY = 0.8, 27.6                                                   # muck heap beside the shed, clear of the arena gate
    m.cyl("t_earth", (HX, HY, 0.0), 1.5, 0.75, sides=14, r1=0.35)
    m.cyl("t_hay", (HX + 0.4, HY - 0.3, 0.05), 0.9, 0.55, sides=10, r1=0.2)
    m.beam("t_wood", (HX + 1.3, HY - 0.9, 0.0), (HX + 0.8, HY - 0.4, 1.25), 0.035, 0.035)  # fork stuck in it
    for i in range(3):
        m.box("t_iron", (HX + 0.77 + (i - 1) * 0.05, HY - 0.37 + (i - 1) * 0.05, 1.36), (0.015, 0.015, 0.24))
    for (bx_, by_, t_) in ((1.2, 22.3, 0.2), (1.9, 22.9, 1.1), (1.5, 22.5, 0.6)):
        m.box("t_hay", (bx_, by_, 0.21 if t_ != 0.6 else 0.62), (1.08, 0.54, 0.41), rot=(0, 0, t_))
    LAMPS["LM_HorseMarket:floor"] = 0.0

    def empties():
        out = []
        for name, x, y, fx, fy in SLOTS:
            # the facing travels in the name (Unity-local yaw in degrees: Blender (fx, fy) is Unity (-fx, -fy)), so no
            # importer axis turn can tip the horse over; CityMarket.CityMarketPens reads it
            yaw = math.degrees(math.atan2(-fx, -fy))
            e = bpy.data.objects.new("%s_%d" % (name, round(yaw)), None)
            bpy.context.scene.collection.objects.link(e)
            e.location = (x, y, 0.02)
            out.append(e)
        print("SLOTS", len(out))
        return out
    return 2 * HALF, 2 * HALF, 13.6, empties


L["main"]()

# The sale hall is one big room lit by only four lamps (URP's per-piece light limit), so the market's lamps burn brighter than
# lamp_power's usual cap: intensity x 1.7 in this model's landmarks.json entry.
HALL_LAMP_GAIN = 1.7
_lj = os.path.join(sys.argv[sys.argv.index("--") + 2], "landmarks.json")
_doc = json.load(open(_lj))
for _e in _doc["landmarks"]:
    if _e.get("m") == "LM_HorseMarket" and _e.get("lampsFlat"):
        _f = _e["lampsFlat"]
        for _i in range(3, len(_f), 5):
            _f[_i] = round(_f[_i] * HALL_LAMP_GAIN, 2)
json.dump(_doc, open(_lj, "w"), indent=1)
