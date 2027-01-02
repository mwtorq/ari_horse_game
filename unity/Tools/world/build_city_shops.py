"""City stores as city buildings (B1090; user, Dec 24 2026: "businesses in the city should be more substantial than
those in town. It is the city, after all. Should be appropriate to the business.").

Run from unity/ (Blender's bpy module, Python 3.11):
  python -I Tools/world/build_city_shops.py -- /tmp/none Assets/World/Data Assets/World/Art <goods_dl_dir> [names...]
<goods_dl_dir> is the Poly Haven shop goods folder (fetch_goods.py), as for build_town_art.py --shops-only.

Rebuilds the twelve Main Street stores and the Grand Hotel (Shop_<name>.fbx) as flat-roofed brick, stone or tile
buildings of two to eight storeys, sized to the trade: a supermarket, a feed and farm supply warehouse, an animal
hospital, a full diner, and three-to-six storey shop buildings with offices and flats upstairs. The walk-in ground
floor is the shop room of build_town_art.house() (same counter, shelves, goods, keeper and layouts), widened and
deepened, behind a plate-glass storefront, with a display grid (and supermarket aisles) for the bigger floor.
Writes their colliders.json and shop_rooms.json entries, keeping every other model's.

Blender front = -y (the door), Unity +Z. Widths and depths are whole window bays (BAY 3.4 m), so the city facade
textures' windows meet the corners whole, as on the city's other buildings; the upper storeys start at 2 bays.
"""
import json, math, os, sys
import bpy  # noqa: F401
from mathutils import Vector, Matrix

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "build_town_art.py")).read()
_src = _src[:_src.rindex("\nmain()")]
_ns = {"__file__": os.path.join(HERE, "build_town_art.py"), "__name__": "build_town_art"}
exec(compile(_src, "build_town_art.py", "exec"), _ns)
house, export, clear, shop_parts = _ns["house"], _ns["export"], _ns["clear"], _ns["shop_parts"]
seat_at, seats_along = _ns["seat_at"], _ns["seats_along"]        # sit points (B1444)
DATA, TEX = _ns["DATA"], _ns["TEX"]
FLOOR, CEIL, WT, DOOR_W, DOOR_H, BAY = (_ns[k] for k in ("FLOOR", "CEIL", "WT", "DOOR_W", "DOOR_H", "BAY"))
import shop_goods  # noqa: E402  (next to this script; build_town_art put its folder on sys.path)
import room_finish  # noqa: E402
_ns["shop_goods"] = shop_goods
WANT = [a for a in sys.argv[sys.argv.index("--") + 1:] if not a.startswith("--")][4:]

F0 = 2 * BAY          # the ground storey with its sign band; the upper storeys start here

# name: (layout index and seed as in build_town_art, theme, width, depth, upper storeys, ground wall, upper facade,
#        accent, extra). Main Street's blocks are 60 m of paving: each side of a block holds 54.4 m (16 bays) of stores.
CITY = {
    # north side, west block: 4 + 6 + 6 bays
    "Owen": (10, 33, "tack", 20.4, 13.6, 3, "t_brick", "c_fac_brick", "t_green", "escape"),
    "Ida": (11, 34, "feed", 20.4, 20.4, 1, "t_brick", "c_fac_concrete", "t_red", "dock"),
    "Finn": (18, 44, "farrier", 13.6, 13.6, 2, "t_brick", "c_fac_brick", "t_iron", "bay"),
    # north side, east block: four 4-bay shop buildings
    "Nora": (9, 32, "clothing", 13.6, 20.4, 4, "t_plaster", "c_fac_tile", "t_blue", "escape"),
    "Gwen": (21, 47, "gifts", 13.6, 13.6, 3, "t_brick", "c_fac_brick", "t_red", "escape"),
    "Jade": (19, 45, "jewelry", 13.6, 13.6, 5, "t_plaster", "c_fac_concrete", "t_blue", None),
    "Ben": (20, 46, "books", 13.6, 13.6, 3, "t_brick", "c_fac_tile", "t_green", "escape"),
    # south side, west block: the animal hospital and the supermarket (6 + 8 bays; a 2-bay lane at the corner)
    "Vera": (17, 43, "vet", 20.4, 20.4, 2, "t_plaster", "c_fac_concrete", "t_green", None),
    "Gus": (16, 42, "grocery", 27.2, 20.4, 1, "t_brick", "c_fac_brick", "t_green", "market"),
    # south side, east block: bakery, café and the diner (4 + 4 + 6 bays)
    "Bea": (14, 40, "bakery", 13.6, 13.6, 3, "t_brick", "c_fac_brick", "t_red", "escape"),
    "Cal": (15, 41, "cafe", 13.6, 13.6, 3, "t_plaster", "c_fac_tile", "t_green", None),
    "Leo": (12, 35, "diner", 20.4, 13.6, 1, "t_brick", "c_fac_brick", "t_red", "diner"),
    # the Grand Hotel at the street's east end: a 6-bay lobby in a 10-bay, 6-bay deep block of eight storeys
    "Hotel": (22, 48, "hotel", 20.4, 10.0, 6, "t_plaster", "c_fac_brick", "t_green", "hotel"),
}
HOTEL_SHELL = (34.0, 20.4)
STRIPED = {"bakery", "cafe", "diner", "gifts"}
CUR = {}
GONDOLA_FACE = {}
AISLE_SIGNS = []       # B1961: where the aisle boards hang, lettered in fill_rows


# B2122: the walls that face the side streets and the back street were blank below the second floor ("the view from
# the bus window"). Each bay now has what the back of a store has: steel-sash windows, a service door, a roll-up
# delivery door, a vent with its meters. (side, from, to): the stretch of each side wall that no neighbor covers, in
# meters back from the front; Main Street's stores stand wall to wall (CITY_STORES in make_world.py).
OPEN_SIDES = {"Owen": [(-1, 0, 13.6)], "Ida": [(-1, 13.6, 20.4), (1, 13.6, 20.4)], "Finn": [(1, 0, 13.6)],
              "Nora": [(-1, 0, 20.4), (1, 13.6, 20.4)], "Ben": [(1, 0, 13.6)], "Vera": [(1, 0, 20.4)], "Gus": [(-1, 0, 20.4)],
              "Bea": [(1, 0, 13.6)], "Leo": [(-1, 0, 13.6)], "Hotel": [(-1, 0, 20.4), (1, 0, 20.4)]}


def service_wall(m, fine, wall, skin, face, origin, length, kinds, r):
    """Dress one ground-storey wall. face: its normal (x, y); origin: the wall's start on the ground; kinds: a bay each;
    r: the store's own random numbers. fine: the mesh for the small parts (glazing bars, grilles, slats, meters), which is
    drawn only up close (WorldTown.cs, <model>_Trim)."""
    nx, ny = face
    ax, ay = abs(ny), abs(nx)                                                     # the run direction
    def at(u, out, z):
        return (origin[0] + ax * u + nx * out, origin[1] + ay * u + ny * out, z)
    def b(mat, u, out, z, su, so, sz, tilt=0.0, to=m):
        """A box on the wall, su along it, so out from it, sz high; tilt leans it out around the wall's run."""
        rot = (tilt * -ny, tilt * nx, 0) if tilt else (0, 0, 0)
        to.box(mat, at(u, out, z), (ax * su + ay * so, ay * su + ax * so, sz), rot=rot)
    def pipe(mat, u, out, z0, h, rad, to=fine, sides=6):
        to.cyl(mat, at(u, out, z0), rad, h, sides=sides)
    stone, iron = "c_concrete", "t_iron"
    n = len(kinds)
    gaps = []                                                                     # doors interrupt the stone base
    for k, kind in enumerate(kinds):
        c = (k + 0.5) * BAY
        if kind == "door":
            gaps.append((c - 1.15, c - 0.0))
        elif kind == "dock":
            gaps.append((c - 1.42, c + 1.42))
    edges = [0.0] + [e for g in gaps for e in g] + [length]
    for u0, u1 in zip(edges[::2], edges[1::2]):
        if u1 - u0 > 0.05:
            b(stone, (u0 + u1) / 2, 0.05, 0.33, u1 - u0, 0.1, 0.66)
            b(stone, (u0 + u1) / 2, 0.07, 0.70, u1 - u0 + 0.02, 0.14, 0.08)
    b(stone, length / 2, 0.07, F0 - 0.34, length, 0.14, 0.3)                      # stone courses under the upper floors
    b(stone, length / 2, 0.1, F0 - 0.15, length, 0.2, 0.08)
    b(wall, length / 2, 0.04, F0 - 0.62, length, 0.08, 0.26)
    for k in range(n + 1):                                                        # pilasters on the bay lines
        u = min(max(k * BAY, 0.3), length - 0.3)
        b(wall, u, 0.045, (0.74 + F0 - 0.5) / 2, 0.56, 0.09, F0 - 0.5 - 0.74)
        b(stone, u, 0.07, F0 - 0.83, 0.66, 0.14, 0.16)

    def sash(c, z0, z1, w, cols, rows, bars=False):
        """A steel-sash window: dark panes behind a grid of glazing bars, a stone sill and a lintel."""
        zc, h = (z0 + z1) / 2, z1 - z0
        b("t_glass", c, 0.012, zc, w, 0.024, h)
        for i in range(0, cols, 2):                                               # roller blinds pulled down by halves
            drop = r.choice((0, 0, 0.3, 0.45, 0.7, 1.0)) * h
            if drop and w > 1.9:
                b("t_trim", c - w / 2 + w * (i + 1) / cols, 0.03, z1 - drop / 2, 2 * w / cols, 0.02, drop)
        for su in (-1, 1):
            b(iron, c + su * (w / 2 - 0.03), 0.04, zc, 0.06, 0.08, h)
        for z in (z0 + 0.03, z1 - 0.03):
            b(iron, c, 0.04, z, w, 0.08, 0.06)
        for i in range(1, cols):
            b(iron, c - w / 2 + w * i / cols, 0.035, zc, 0.03, 0.05, h, to=fine)
        for j in range(1, rows):
            b(iron, c, 0.035, z0 + h * j / rows, w, 0.05, 0.03, to=fine)
        b(stone, c, 0.08, z0 - 0.06, w + 0.3, 0.2, 0.12)
        b(stone, c, 0.05, z1 + 0.13, w + 0.4, 0.1, 0.26)
        b(stone, c, 0.06, z1 + 0.15, 0.24, 0.14, 0.34)                            # keystone
        if bars:                                                                  # a burglar grille
            for i in range(9):
                pipe(iron, c - w / 2 + 0.1 + (w - 0.2) * i / 8, 0.13, z0 + 0.02, h - 0.04, 0.011)
            for z in (z0 + 0.25, zc, z1 - 0.25):
                b(iron, c, 0.13, z, w + 0.1, 0.012, 0.04, to=fine)

    def wall_lamp(c, z):
        b(iron, c, 0.03, z, 0.14, 0.06, 0.2, to=fine)
        fine.beam(iron, at(c, 0.05, z + 0.05), at(c, 0.3, z + 0.14), 0.03)
        fine.cyl(iron, at(c, 0.34, z), 0.17, 0.13, sides=14, r1=0.05)
        fine.cyl("lamp_bulb", at(c, 0.34, z - 0.07), 0.05, 0.08, sides=10)

    for k, kind in enumerate(kinds):
        c = (k + 0.5) * BAY
        if kind == "win":
            sash(c, 1.75, 5.0, 2.0, 4, 6, bars=r.random() < 0.6)
        elif kind == "door":
            d = c - 0.575                                                          # door, 1.0 x 2.15 in a steel frame
            b(iron, d, 0.01, 1.1, 1.14, 0.04, 2.24)
            b(skin, d, 0.035, 1.1, 0.98, 0.05, 2.13)
            b(iron, d, 0.064, 0.18, 0.9, 0.012, 0.26, to=fine)                              # kick plate
            for su in (-1, 1):
                b(iron, d + su * 0.53, 0.05, 1.11, 0.08, 0.1, 2.24)
            b(iron, d, 0.05, 2.25, 1.14, 0.1, 0.08)
            b(iron, d + 0.38, 0.085, 1.05, 0.05, 0.05, 0.2, to=fine)                        # handle
            b("t_glass", d, 0.063, 1.62, 0.3, 0.012, 0.42)
            b(stone, d, 0.14, 0.02, 1.2, 0.28, 0.05)                               # threshold
            b(iron, d, 0.36, 2.62, 1.5, 0.72, 0.05, tilt=0.16)                     # steel hood and its stays
            for su in (-1, 1):
                fine.beam(iron, at(d + su * 0.68, 0.02, 3.05), at(d + su * 0.68, 0.66, 2.58), 0.025)
            wall_lamp(c + 0.55, 2.75)
            sash(c, 3.5, 5.0, 2.0, 4, 3)
            b(iron, c + 0.55, 0.07, 1.45, 0.34, 0.14, 0.5)                         # electric box and its conduit
            pipe(iron, c + 0.55, 0.05, 1.7, 0.95, 0.018)
        elif kind == "dock":
            b("t_corr", c, 0.008, 1.55, 2.84, 0.016, 3.1)                              # roll-up delivery door
            for j in range(30):
                b("t_corr", c, 0.035, 0.1 + j * 0.1, 2.66, 0.02, 0.102, tilt=-0.16, to=fine)
            for su in (-1, 1):
                b(iron, c + su * 1.36, 0.07, 1.6, 0.14, 0.14, 3.2)
                b(stone, c + su * 1.53, 0.09, 0.45, 0.2, 0.18, 0.9)                # wheel guards
            b("t_corr", c, 0.2, 3.28, 2.86, 0.4, 0.42)                             # the drum's housing
            b(iron, c, 0.09, 0.08, 2.66, 0.05, 0.1)
            b(iron, c, 0.08, 0.55, 0.3, 0.05, 0.04, to=fine)
            wall_lamp(c, 3.95)
            sash(c, 4.25, 5.2, 2.4, 6, 2)
        elif kind == "vent":
            sash(c - 0.3, 3.3, 5.0, 1.5, 3, 3)
            b(iron, c - 0.45, 0.02, 1.95, 1.2, 0.04, 0.9)                          # a louvered vent
            for su in (-1, 1):
                b(iron, c - 0.45 + su * 0.6, 0.05, 1.95, 0.05, 0.1, 0.95)
            for z in (1.49, 2.41):
                b(iron, c - 0.45, 0.05, z, 1.25, 0.1, 0.05)
            for j in range(8):
                b("t_corr", c - 0.45, 0.06, 1.57 + j * 0.108, 1.16, 0.012, 0.12, tilt=-0.7, to=fine)
            for j in range(2):                                                     # gas meters on their riser
                mu = c + 0.62 + j * 0.42
                pipe(iron, mu, 0.14, 0.0, 1.05, 0.02)
                b("t_corr", mu, 0.17, 1.25, 0.26, 0.2, 0.3, to=fine)
                pipe(iron, mu, 0.14, 1.4, 0.35, 0.02)
            fine.beam(iron, at(c + 0.62, 0.14, 1.75), at(c + 1.04, 0.14, 1.75), 0.04)
    # downpipes beside the pilasters at both ends, with hopper, brackets and a shoe on the sidewalk
    for u in (0.3, length - 0.3):
        pipe(iron, u, 0.2, 0.12, F0 - 0.95, 0.05, to=m, sides=8)
        b(iron, u, 0.2, F0 - 0.66, 0.24, 0.22, 0.26)
        b(iron, u, 0.23, 0.08, 0.12, 0.2, 0.16)
        for z in (1.0, 2.6, 4.2):
            b(iron, u, 0.15, z, 0.18, 0.16, 0.05, to=fine)


def service_walls(m, wall, W, D, y0, first, theme):
    """The back of a store and the stretches of its sides that stand open to a street (B2122)."""
    skin = {"t_brick_worn": "t_green"}.get(wall, "t_iron")
    nb = int(round(W / BAY))
    import random
    r = random.Random(first)
    heavy = theme in ("feed", "grocery", "tack", "farrier", "hotel", "diner")     # the trades that take deliveries by truck
    plans = (["dock", "door", "win", "win"], ["win", "dock", "win", "door"]) if heavy else \
        (["win", "door", "vent", "win"], ["door", "win", "win", "vent"], ["vent", "win", "door", "win"], ["win", "win", "vent", "door"])
    at_ = {"Gwen": 1, "Jade": 2, "Ben": 0, "Nora": 3, "Bea": 2, "Cal": 1, "Vera": 0}.get(first, sum(map(ord, first)) % 2)
    back = list(plans[at_])
    while len(back) < nb:
        back.append("vent" if len(back) == 4 else "win")
    fine = _ns["Mesh"]("Shop_" + first + "_Trim")
    service_wall(m, fine, wall, skin, (0, 1), (-W / 2, y0 + D), W, back, r)
    for sx, a, b_ in OPEN_SIDES.get(first, []):
        n = int(round((b_ - a) / BAY))
        kinds = ["win"] * n
        if n >= 4:
            kinds[r.choice((n - 1, n - 2))] = "door"
            kinds[1] = "vent"
        elif n:
            kinds[-1] = "vent"
        service_wall(m, fine, wall, skin, (sx, 0), (sx * W / 2, y0 + a), b_ - a, kinds, r)
    CUR["trim"] = fine.finish()


# ------------------------------------------------------------------ the storefront (house() front wall, B1090)
def front(m, w, d, wall, cols, lay):
    """Plate glass between slim piers on every bay line, a low bulkhead under it, a header over it, the door in the
    middle. One collider each side of the door, as for the town shops."""
    hw, hd = w / 2, d / 2
    yf = -hd + WT / 2
    hgt = CEIL - FLOOR
    for sx in (-1, 1):
        seg = hw - DOOR_W / 2
        cols.append((sx * (DOOR_W / 2 + seg / 2), yf, FLOOR + hgt / 2, seg, WT, hgt))
    PW = 0.45
    nb = int(round(w / BAY))
    lines = [-hw + PW / 2] + [-hw + k * BAY for k in range(1, nb)] + [hw - PW / 2]
    lines = [x for x in lines if abs(x) > DOOR_W / 2 + PW] + [-(DOOR_W / 2 + PW / 2), DOOR_W / 2 + PW / 2]
    lines.sort()
    for x in lines:
        m.box(wall, (x, yf, CEIL / 2), (PW, WT, CEIL))
    # B1093: a dark stone plinth along the foot of the storefront, splashed and dirty where the street meets it
    for sx in (-1, 1):                                  # either side of the door, not across it
        seg = hw + 0.02 - DOOR_W / 2
        m.box("c_plinth", (sx * (DOOR_W / 2 + seg / 2), -hd - 0.025, 0.24), (seg, 0.09, 0.48))
    for a, b in zip(lines[:-1], lines[1:]):
        if a < 0 < b:                                   # the doorway
            continue
        x0, x1 = a + PW / 2, b - PW / 2
        gw, cx = x1 - x0, (x0 + x1) / 2
        m.box(wall, (cx, yf, (FLOOR + 0.62) / 2), (gw, WT, 0.62 - FLOOR))                 # bulkhead
        m.box("c_concrete", (cx, -hd - 0.04, 0.64), (gw + 0.06, 0.14, 0.05))              # stone sill
        m.box("t_pane", (cx, yf, 1.72), (gw, 0.04, 2.2))                                  # plate glass
        m.box(wall, (cx, yf, (2.82 + CEIL) / 2), (gw, WT, CEIL - 2.82))                   # header
        for z in (0.64, 2.82):                                                            # bronze frame
            m.box("t_iron", (cx, -hd - 0.01, z), (gw, 0.06, 0.06))
        for x in (x0 + 0.03, x1 - 0.03) + ((cx,) if gw > 2.6 else ()):
            m.box("t_iron", (x, -hd - 0.01, 1.73), (0.06, 0.06, 2.18))
    m.box(wall, (0, yf, (FLOOR + DOOR_H + CEIL) / 2), (DOOR_W, WT, CEIL - FLOOR - DOOR_H))     # over the door
    m.box("t_pane", (0, -hd - 0.01, FLOOR + DOOR_H + 0.2), (DOOR_W, 0.03, 0.3))               # transom light


# ------------------------------------------------------------------ storeys, sign band, roof (house() roof, B1090)
def pendant(m, x, y, shade):
    m.box("t_iron", (x, y, (CEIL + 2.42) / 2), (0.015, 0.015, CEIL - 2.42))
    m.cyl(shade, (x, y, 2.27), 0.26, 0.16, sides=24, r1=0.06)
    m.cyl("t_white", (x, y, 2.262), 0.27, 0.012, sides=24)
    m.cyl("lamp_bulb", (x, y, 2.255), 0.235, 0.008, sides=24)
    m.cyl("t_iron", (x, y, 2.42), 0.04, 0.04, sides=8)
    m.cyl("lamp_bulb", (x, y, 2.2), 0.055, 0.09, sides=10, r1=0.04)


# B1092: city walls are weathered (soot, rain streaks, dirt) with the copies of make_worn_tex.py
WORN = {"t_brick": "t_brick_worn", "t_plaster": "t_plaster_worn", "c_concrete": "c_concrete_worn"}
_ns["UVS"].update({"t_concrete_floor": 6.0, "t_rug_rust": 0.6, "t_rug_blue": 0.6, "t_weave_red": 0.6, "t_hall_ceiling": 1.0, "t_terrazzo": 1.6, "t_weave_blue": 0.6, "c_plinth": _ns["UVS"]["c_concrete"], "t_brick_worn": _ns["UVS"]["t_brick"], "t_plaster_worn": _ns["UVS"]["t_plaster"],
                   "c_concrete_worn": _ns["UVS"]["c_concrete"]})
SKIN = {"c_fac_brick": "t_brick_worn", "c_fac_tile": "t_plaster_worn", "c_fac_concrete": "c_concrete_worn"}


def window(m, a, b, z, face, lit_frame, ac=False):
    """One double-hung window in a wall face. face: (normal x, normal y); (a, b) is the point on the wall face."""
    nx, ny = face
    along = (abs(ny), abs(nx))                 # the wall's run direction
    def at(u, out):                            # u along the wall, out from it
        return (a + along[0] * u + nx * out, b + along[1] * u + ny * out)
    def sz(u, out, h):
        return (along[0] * u + abs(nx) * out, along[1] * u + abs(ny) * out, h)
    GW, GH = 1.22, 1.72
    m.box("t_glass", (*at(0, 0.045), z), sz(GW, 0.03, GH))
    for du in (-GW / 2 - 0.05, GW / 2 + 0.05):
        m.box(lit_frame, (*at(du, 0.1), z), sz(0.1, 0.16, GH + 0.2))
    m.box(lit_frame, (*at(0, 0.1), z + GH / 2 + 0.05), sz(GW + 0.2, 0.16, 0.1))
    m.box(lit_frame, (*at(0, 0.07), z + 0.08), sz(GW, 0.08, 0.06))                # meeting rail of the sashes
    m.box("c_concrete", (*at(0, 0.12), z - GH / 2 - 0.07), sz(GW + 0.36, 0.22, 0.09))   # sill
    m.box("c_concrete", (*at(0, 0.08), z + GH / 2 + 0.2), sz(GW + 0.4, 0.14, 0.2))      # lintel
    if ac:                                                                         # a window air conditioner
        m.box("t_iron", (*at(0.25, 0.28), z - GH / 2 + 0.24), sz(0.62, 0.5, 0.38))
        m.box("t_white", (*at(0.25, 0.54), z - GH / 2 + 0.24), sz(0.56, 0.02, 0.3))


def upper_walls(m, W, D, y0, n, skin, seed, extra):
    import random
    r = random.Random(seed * 7 + 3)
    frame = "t_trim" if skin != "t_brick" else ("t_trim", "t_green", "g_black")[seed % 3]
    zc0 = F0 + BAY / 2 + 0.15
    hx, ym = W / 2, y0 + D / 2
    # front, then the two sides (the back keeps the city facade); each a thin wall over the facade box
    m.box(skin, (0, y0 - 0.02, F0 + n * BAY / 2), (W, 0.04, n * BAY))
    for sx in (-1, 1):
        m.box(skin, (sx * (hx + 0.02), ym, F0 + n * BAY / 2), (0.04, D, n * BAY))
    for f in range(n):
        z = zc0 + f * BAY
        for k in range(int(round(W / BAY))):
            window(m, -hx + (k + 0.5) * BAY, y0 - 0.04, z, (0, -1), frame, ac=(r.random() < 0.12 and extra != "hotel"))
        for sx in (-1, 1):
            for k in range(int(round(D / BAY))):
                window(m, sx * (hx + 0.04), y0 + (k + 0.5) * BAY, z, (sx, 0), frame)
        if f > 0 and skin == "t_brick":                                           # a brick string course per floor
            m.box("c_concrete", (0, y0 - 0.07, F0 + f * BAY), (W, 0.06, 0.1))
    # rain downpipes at the front corners, from the parapet to the sidewalk, and flashing on the parapet
    top = F0 + n * BAY
    for sx in (-1, 1):
        m.cyl("t_iron", (sx * (hx - 0.12), y0 - 0.16, 0.05), 0.055, top - 0.1, sides=8)
        m.box("t_iron", (sx * (hx - 0.12), y0 - 0.16, top - 0.15), (0.2, 0.2, 0.22))
    m.box("t_iron", (0, y0 - 0.15, top + 0.31), (W + 0.32, 0.06, 0.04))


def sofa(m, x, y, z, rot=0.0, w=2.0, mat="t_green"):
    """A sofa (as build_landmarks.sofa): a plinth on short legs, split seat and back cushions and rolled arms;
    rot 0 faces -y."""
    c, s_ = math.cos(rot), math.sin(rot)
    at = lambda u, v: (x + u * c - v * s_, y + u * s_ + v * c)
    RZ_ = Matrix.Rotation(rot, 4, 'Z')
    n = max(2, int(round((w - 0.4) / 0.75)))
    cw = (w - 0.44) / n
    m.box(mat, (*at(0, 0.02), z + 0.2), (w - 0.06, 0.8, 0.2), rot=(0, 0, rot))
    m.box(mat, (*at(0, 0.38), z + 0.52), (w - 0.3, 0.14, 0.62), rot=(0, 0, rot))
    for i in range(n):
        u = -w / 2 + 0.22 + cw * (i + 0.5)
        m.box(mat, (*at(u, -0.05), z + 0.37), (cw - 0.03, 0.66, 0.14), rot=(0, 0, rot))
        m.cyl(mat, (*at(u, -0.38), z + 0.37), 0.07, cw - 0.03, sides=10,
              rot=RZ_ @ Matrix.Rotation(math.pi / 2, 4, 'Y') @ Matrix.Translation((0, 0, -(cw - 0.03) / 2)))
        m.box(mat, (*at(u, 0.24), z + 0.66), (cw - 0.04, 0.16, 0.42), rot=(0, 0, rot))
        if w >= 1.2:
            seat_at(*at(u, -0.12), z + 0.44, s_, -c, cw - 0.03, 0.5, 0.44)                   # a place on it (B1444)
    if w < 1.2:
        seat_at(*at(0, -0.12), z + 0.44, s_, -c, w - 0.4, 0.5, 0.44)                         # an armchair: one place
    for su in (-1, 1):
        m.box(mat, (*at(su * (w / 2 - 0.11), 0), z + 0.36), (0.2, 0.84, 0.36), rot=(0, 0, rot))
        m.cyl(mat, (*at(su * (w / 2 - 0.11), 0), z + 0.54), 0.12, 0.84, sides=12,
              rot=RZ_ @ Matrix.Rotation(math.pi / 2, 4, 'X') @ Matrix.Translation((0, 0, -0.42)))
        for sv in (-1, 1):
            m.cyl("t_wood_old", (*at(su * (w / 2 - 0.14), sv * 0.32), z), 0.035, 0.1, sides=8)
    if mat == "g_leather":                                               # B1372: brass nailheads along the arm fronts and buttons on the back
        for su in (-1, 1):
            for k in range(7):
                m.cyl("g_gold", (*at(su * (w / 2 - 0.11), -0.425), z + 0.24 + k * 0.05), 0.008, 0.01, sides=6,
                      rot=RZ_ @ Matrix.Rotation(math.pi / 2, 4, 'X'))
        for i in range(n):
            u0 = -w / 2 + 0.22 + cw * i
            for r in range(2):
                for q in range(2):
                    m.cyl("g_black", (*at(u0 + cw * (0.3 + 0.4 * q), 0.155), z + 0.6 + r * 0.16), 0.012, 0.012, sides=6,
                          rot=RZ_ @ Matrix.Rotation(math.pi / 2, 4, 'X'))


def rug(m, cx, cy, w, l, z, field="t_rug_rust"):
    """A woven rug or runner instead of one flat red slab (B1984, build 3711): a brass-yellow edge, a dark band, a
    cream line, the field, and a row of diamond medallions down the middle with small ones between. Thin layers
    2 mm apart so none flicker.
    Build 3729: the flat red, blue and gold read toy-like, so the field and band are the woven carpet (t_weave_*) and the
    edge and medallion hearts a muted tan.
    Build 3737: still bright red and blue in the hotel lobby, so the weave takes the faded rust and blue (t_rug_*)."""
    m.box("g_tan", (cx, cy, z), (w, l, 0.012))
    m.box("t_rug_blue", (cx, cy, z + 0.002), (w - 0.1, l - 0.1, 0.012))
    m.box("g_cream", (cx, cy, z + 0.004), (w - 0.34, l - 0.34, 0.012))
    m.box(field, (cx, cy, z + 0.006), (w - 0.4, l - 0.4, 0.012))
    m.box("g_tan", (cx, cy, z + 0.0065), (w - 0.62, l - 0.62, 0.012))     # a thin inner line round the field
    m.box(field, (cx, cy, z + 0.007), (w - 0.68, l - 0.68, 0.012))
    long_y = l >= w
    span, across = (l, w) if long_y else (w, l)
    big = min(across * 0.3, 0.55)       # build 3714: the 0.9 m medallions read coarse; smaller ones, closer together
    n = max(1, int((span - 1.0) / (big * 1.7)))
    step = (span - 1.0) / n
    for i in range(n):
        t = -span / 2 + 0.5 + (i + 0.5) * step
        x, y = (cx, cy + t) if long_y else (cx + t, cy)
        m.box("t_rug_blue", (x, y, z + 0.008), (big, big, 0.012), rot=(0, 0, math.pi / 4))
        m.box("g_cream", (x, y, z + 0.010), (big * 0.72, big * 0.72, 0.012), rot=(0, 0, math.pi / 4))
        m.box(field, (x, y, z + 0.012), (big * 0.5, big * 0.5, 0.012), rot=(0, 0, math.pi / 4))
        m.box("g_tan", (x, y, z + 0.014), (big * 0.16, big * 0.16, 0.012), rot=(0, 0, math.pi / 4))
        if i < n - 1:
            t2 = t + step / 2
            x2, y2 = (cx, cy + t2) if long_y else (cx + t2, cy)
            m.box("g_tan", (x2, y2, z + 0.008), (big * 0.3, big * 0.3, 0.012), rot=(0, 0, math.pi / 4))


def lobby(m, w, d, solid, cols):
    """B1091: the Grand Hotel's lobby instead of the inn room: a reception desk with the keeper behind it (Blender
    y 3.45), a key board, two pairs of sofas round low tables on a big rug, armchairs, columns, potted palms, a
    luggage cart and brass lamps."""
    hw, hd = w / 2, d / 2
    FL = FLOOR
    # reception desk across the back, the clerk's spot behind it
    solid("t_wood_old", (0, 2.55, FL + 0.55), (4.2, 0.7, 1.1))
    m.box("t_plaster", (0, 2.55, FL + 1.13), (4.4, 0.85, 0.06))
    m.box("g_gold", (0, 2.18, FL + 0.2), (4.2, 0.02, 0.06))
    m.cyl("g_gold", (1.6, 2.55, FL + 1.16), 0.06, 0.05, sides=10)                  # desk bell
    m.box("t_white", (-1.2, 2.5, FL + 1.17), (0.4, 0.3, 0.02))                     # the register
    m.box("t_wood", (0, hd - WT - 0.04, FL + 1.7), (2.4, 0.06, 1.2))               # key board
    for i in range(12):
        m.box("g_gold", (-1.0 + (i % 6) * 0.4, hd - WT - 0.09, FL + 1.45 + (i // 6) * 0.45), (0.05, 0.03, 0.12))
    # B1189: a hotel lobby's finish: dark oak wainscot with a brass rail and butter plaster above on every wall, a
    # paneled desk front with brass lamps, and a red runner with a gold border from the door to the desk
    T = 0.012
    m.box("t_plaster", (0, 0, FL + 0.014), (w - 2 * WT, d - 2 * WT, 0.008))     # pale stone over the boards
    for sx in (-1, 1):
        x = sx * (hw - WT - T / 2)
        m.box("t_wood_old", (x, 0, FL + 0.55), (T, d - 2 * WT, 1.1))
        m.box("g_gold", (sx * (hw - WT - 0.02), 0, FL + 1.1), (0.03, d - 2 * WT, 0.04))
        m.box("t_wall_butter", (x, 0, FL + 1.1 + (CEIL - FL - 1.1) / 2), (T, d - 2 * WT, CEIL - FL - 1.1))
    yb = hd - WT - T / 2
    m.box("t_wood_old", (0, yb, FL + 0.55), (w - 2 * WT, T, 1.1))
    m.box("g_gold", (0, hd - WT - 0.02, FL + 1.1), (w - 2 * WT, 0.03, 0.04))
    m.box("t_wall_butter", (0, yb, FL + 1.1 + (CEIL - FL - 1.1) / 2), (w - 2 * WT, T, CEIL - FL - 1.1))
    for k in range(-3, 4):                                                         # desk front panels
        m.box("t_wood", (k * 0.58, 2.19, FL + 0.55), (0.48, 0.02, 0.8))
    for x in (-1.75, 0.9):                                                         # brass desk lamps with glowing globes
        m.cyl("g_gold", (x, 2.6, FL + 1.16), 0.06, 0.03, sides=10)
        m.cyl("g_gold", (x, 2.6, FL + 1.16), 0.012, 0.3, sides=6)
        m.cyl("lamp_bulb", (x, 2.6, FL + 1.46), 0.09, 0.16, sides=12, r1=0.06)
    y0, y1 = -hd + 0.4, 1.9
    rug(m, 0, (y0 + y1) / 2, 1.9, y1 - y0, FL + 0.024)
    # seating: two groups either side of the walk to the desk, on red rugs with a gold border
    for sx in (-1, 1):
        cx = sx * (hw * 0.55)
        rug(m, cx, -1.0, 4.3, 3.5, FL + 0.024)
        solid("t_wood_old", (cx, -1.0, FL + 0.4), (1.1, 0.6, 0.04))                # low table top
        for ex in (-1, 1):
            for ey in (-1, 1):
                m.box("t_wood_old", (cx + ex * 0.48, -1.0 + ey * 0.24, FL + 0.2), (0.05, 0.05, 0.38))
        m.cyl("g_cream", (cx, -1.0, FL + 0.42), 0.1, 0.22, sides=12, r1=0.07)      # vase
        for sy in (-1, 1):                                                         # sofas facing each other
            sofa(m, cx, -1.0 + sy * 1.15, FL, 0.0 if sy > 0 else math.pi, 2.0, "g_leather")    # B1372: leather Chesterfields
            cols.append((cx, -1.0 + sy * 1.15, FL + 0.4, 2.0, 0.85, 0.8))
        for k in (-1, 1):                                                          # an armchair at each end
            ax = cx + sx * 1.9
            sofa(m, ax, -1.0 + k * 0.6, FL, -sx * math.pi / 2, 0.85, "g_leather")      # facing the low table (B1444)
            cols.append((ax, -1.0 + k * 0.6, FL + 0.4, 0.85, 0.85, 0.8))
    # columns and palms
    for sx in (-1, 1):
        for y in (-2.4, 1.6):
            solid("t_plaster", (sx * 2.6, y, FL + (CEIL - FL) / 2), (0.45, 0.45, CEIL - FL))
            m.box("c_concrete", (sx * 2.6, y, CEIL - 0.12), (0.62, 0.62, 0.2))
            m.box("g_gold", (sx * 2.6, y, CEIL - 0.24), (0.5, 0.5, 0.04))                 # brass ring under the capital
            m.box("t_wood_old", (sx * 2.6, y, FL + 0.08), (0.62, 0.62, 0.16))
        for y in (-hd + 1.0, hd - 1.1):
            px = sx * (hw - 0.9)
            m.cyl("g_clay", (px, y, FL), 0.3, 0.55, sides=12, r1=0.38)
            m.cyl("t_wood_old", (px, y, FL + 0.55), 0.05, 1.1, sides=6)
            for j in range(6):
                a = j * math.pi / 3
                m.box("t_green", (px + 0.4 * math.cos(a), y + 0.4 * math.sin(a), FL + 1.62), (0.9, 0.22, 0.03),
                      rot=(0.35 * math.sin(a), -0.35 * math.cos(a), a))
    # a brass luggage cart by the desk, floor lamps
    lx = -2.7
    m.box("g_gold", (lx, 2.0, FL + 0.15), (0.9, 0.55, 0.04))
    for ex in (-1, 1):
        m.box("g_gold", (lx + ex * 0.42, 2.0, FL + 0.95), (0.04, 0.04, 1.6))
    m.box("g_gold", (lx, 2.0, FL + 1.75), (0.9, 0.04, 0.04))
    m.box("t_red", (lx - 0.15, 2.0, FL + 0.4), (0.45, 0.3, 0.45))
    m.box("t_blue", (lx + 0.2, 2.0, FL + 0.32), (0.35, 0.28, 0.3))
    for sx in (-1, 1):
        x = sx * (hw - 1.0)
        m.cyl("g_gold", (x, 0.6, FL), 0.16, 0.03, sides=10)
        m.cyl("g_gold", (x, 0.6, FL), 0.02, 1.5, sides=6)
        m.cyl("g_cream", (x, 0.6, FL + 1.5), 0.2, 0.28, sides=12, r1=0.14)
    for x in (-4.4, 0.0, 4.4):                                                     # chandeliers
        for y in (-2.2, 1.0):
            # B1365: tiered brass chandeliers, thin rings and a lit drop under the middle, so from below they read lit, not as a dark disc
            m.cyl("g_gold", (x, y, 2.4), 0.012, CEIL - 2.4, sides=8)
            for r, z, n in ((0.5, 2.42, 10), (0.3, 2.6, 6)):
                for j in range(24):                                                # an open rim of short brass bars
                    a = (j + 0.5) * 2 * math.pi / 24
                    m.box("g_gold", (x + r * math.cos(a), y + r * math.sin(a), z - 0.015), (0.018, 2 * math.pi * r / 24 + 0.01, 0.018), rot=(0, 0, a))
                m.cyl("g_gold", (x, y, z - 0.02), r * 0.25, 0.015, sides=16)
                for j in range(n):
                    a = j * 2 * math.pi / n
                    m.box("g_gold", (x + r / 2 * math.cos(a), y + r / 2 * math.sin(a), z - 0.015), (r, 0.012, 0.01), rot=(0, 0, a))
                    m.cyl("g_gold", (x + r * math.cos(a), y + r * math.sin(a), z - 0.01), 0.028, 0.03, sides=10)
                    m.cyl("lamp_bulb", (x + r * math.cos(a), y + r * math.sin(a), z + 0.02), 0.03, 0.1, sides=10)
            m.cyl("g_gold", (x, y, 2.2), 0.07, 0.2, sides=14, r1=0.03)
            m.cyl("lamp_bulb", (x, y, 2.12), 0.07, 0.08, sides=14)


def awning(m, cx, yF, width, col, striped):
    ns = max(3, 2 * int(width / 1.1) + 1) if striped else 1
    sw = width / ns
    for k in range(ns):
        x = cx - width / 2 + (k + 0.5) * sw
        c = col if (k % 2 == 0 or not striped) else "t_canvas"
        m.box(c, (x, yF - 0.72, 2.98), (sw, 1.45, 0.05), rot=(math.radians(16), 0, 0))
        m.box(c, (x, yF - 1.42, 2.66), (sw, 0.03, 0.26))
    m.box("t_iron", (cx, yF - 0.06, 3.18), (width, 0.08, 0.08))


def shell(m, w, d, wall, accent, solid, lay):
    S = CUR
    theme, n, facade, extra = S["theme"], S["floors"], S["facade"], S["extra"]
    W, D = S["W"], S["D"]
    y0 = -d / 2
    y1 = y0 + D
    ym = (y0 + y1) / 2
    top = F0 + n * BAY
    # the ground storey beyond the walk-in room (the hotel's wings and back): solid, with dark shopfront glass
    if W > w + 0.01:
        ww = (W - w) / 2
        for sx in (-1, 1):
            solid(wall, (sx * (w / 2 + ww / 2), ym, F0 / 2), (ww, D, F0))
            for k in range(int(round(ww / BAY))):
                gx = sx * (w / 2 + (k + 0.5) * BAY)
                m.box("t_glass", (gx, y0 - 0.03, 1.75), (BAY - 0.7, 0.05, 2.3))
                m.box("t_iron", (gx, y0 - 0.06, 1.75), (0.06, 0.05, 2.3))
                m.box("c_concrete", (gx, y0 - 0.06, 0.55), (BAY - 0.6, 0.1, 0.08))
                m.box("lamp_bulb", (sx * (w / 2 + k * BAY + 0.2), y0 - 0.12, 2.6), (0.12, 0.12, 0.3))   # wall lantern
    if D > d + 0.01:
        solid(wall, (0, (y0 + d + y1) / 2, F0 / 2), (w, D - d, F0))
    # sign band over the storefront: a stone string course, a dark transom strip, a panel for the name board
    # (ShopSignBig, 6.4 x 1.6 at 4.78, placed by make_world.py), a cornice where the upper storeys begin
    m.box("c_concrete", (0, y0 - 0.1, 3.1), (W + 0.1, 0.24, 0.2))
    nb = int(round(W / BAY))
    for k in range(nb):
        bx = -W / 2 + (k + 0.5) * BAY
        m.box("t_glass", (bx, y0 - 0.03, 3.62), (BAY - 0.55, 0.04, 0.5))
        m.box("t_iron", (bx, y0 - 0.05, 3.62), (BAY - 0.5, 0.03, 0.04))
    m.box(accent, (0, y0 - 0.04, 4.78), (min(W - 1.4, 7.4), 0.06, 1.95))
    m.box("c_concrete", (0, y0 - 0.06, 5.84), (min(W - 1.2, 7.6), 0.12, 0.1))
    for sx in (-1, 1):
        m.box(wall, (sx * (W / 2 - 0.3), y0 - 0.1, F0 / 2), (0.6, 0.2, F0))                    # end pilasters
        m.box("c_concrete", (sx * (W / 2 - 0.3), y0 - 0.14, F0 - 0.62), (0.76, 0.28, 0.24))     # their capitals
    for x in [-W / 2 + k * BAY for k in range(1, nb)]:                                          # pilasters up the band
        if abs(x) > min(W - 1.4, 7.4) / 2 + 0.3:
            m.box(wall, (x, y0 - 0.06, (3.2 + F0 - 0.5) / 2), (0.45, 0.12, F0 - 0.5 - 3.2))
    m.box("c_concrete", (0, y0 - 0.18, F0 - 0.2), (W + 0.3, 0.36, 0.26))                       # cornice
    m.box("c_concrete", (0, y0 - 0.1, F0 - 0.4), (W + 0.12, 0.2, 0.12))
    # the upper storeys: the city facade on the back, and on the street front and both sides a wall of brick, render
    # or stone with real windows (B1091: the painted facade windows looked flat up close)
    m.box(facade, (0, ym, F0 + n * BAY / 2), (W, D, n * BAY))
    upper_walls(m, W, D, y0, n, SKIN[facade], S["seed"], extra)
    service_walls(m, wall, W, D, y0, S["first"], theme)
    m.box("c_concrete", (0, ym, F0 + 0.06), (W + 0.18, D + 0.18, 0.12))
    m.box("c_concrete", (0, ym, top - 0.25), (W + 0.5, D + 0.5, 0.22))
    m.box("c_roof", (0, ym, top + 0.05), (W + 0.3, D + 0.3, 0.5))
    m.box("c_roof", (0, ym, top + 0.2), (W - 1.2, D - 1.2, 0.5))
    m.box("t_corr", (W * 0.2, ym + D * 0.15, top + 1.3), (min(4.0, W * 0.3), min(3.0, D * 0.3), 2.2))     # plant room
    for k in range(3 if W >= 20 else 2):
        ax, ay = -W * 0.3 + k * 2.4, ym - D * 0.25
        m.box("t_iron", (ax, ay, top + 0.85), (1.6, 1.1, 0.9))
        m.cyl("g_black", (ax, ay, top + 1.3), 0.42, 0.04, sides=12)
    if facade == "c_fac_brick" and n >= 3:                                                         # a wooden water tank
        tx, ty = -W * 0.22, ym + D * 0.2
        for sx in (-1, 1):
            for sy in (-1, 1):
                m.beam("t_iron", (tx + sx * 1.1, ty + sy * 1.1, top + 0.4), (tx + sx * 1.1, ty + sy * 1.1, top + 3.0), 0.14)
        m.cyl("t_wood_old", (tx, ty, top + 3.0), 1.7, 2.8, sides=14)
        m.cyl("t_roof_slate", (tx, ty, top + 5.8), 1.85, 1.1, sides=14, r1=0.05)
    # awnings over the glass bays (not the door's), striped for the food and gift trades
    lines = [-w / 2] + [-w / 2 + k * BAY for k in range(1, int(round(w / BAY)))] + [w / 2]
    for a, b in zip(lines[:-1], lines[1:]):
        if a < 0 < b or (a == 0 or b == 0) and extra == "hotel":
            continue
        if abs((a + b) / 2) < DOOR_W / 2 + 0.6:
            continue
        awning(m, (a + b) / 2 - (0.4 if b == 0 else -0.4 if a == 0 else 0), y0, (b - a) - (1.2 if 0 in (a, b) else 0.4), accent, theme in STRIPED)
    if extra == "escape":
        # an iron fire escape down the front, a landing at each upper storey, stairs between them
        fx = -W / 2 + 1.5 * BAY
        for f in range(n):
            zf = F0 + f * BAY - 0.08
            m.box("t_iron", (fx, y0 - 0.65, zf), (BAY * 1.6, 1.2, 0.06))
            m.box("t_iron", (fx, y0 - 1.24, zf + 0.9), (BAY * 1.6, 0.04, 0.04))
            for j in range(-4, 5):
                m.box("t_iron", (fx + j * BAY * 0.2, y0 - 1.24, zf + 0.45), (0.03, 0.03, 0.9))
            for sx in (-1, 1):
                m.box("t_iron", (fx + sx * BAY * 0.8, y0 - 0.65, zf + 0.45), (0.03, 1.2, 0.03))
            if f < n - 1:
                m.beam("t_iron", (fx - BAY * 0.55, y0 - 0.75, zf), (fx + BAY * 0.55, y0 - 0.75, zf + BAY), 0.07)
        m.beam("t_iron", (fx + BAY * 0.5, y0 - 0.95, F0 - 0.1), (fx + BAY * 0.5, y0 - 0.95, F0 - 2.4), 0.05)   # drop ladder
        m.beam("t_iron", (fx + BAY * 0.7, y0 - 0.95, F0 - 0.1), (fx + BAY * 0.7, y0 - 0.95, F0 - 2.4), 0.05)
    elif extra == "dock":
        # a feed warehouse: a raised loading dock with a roll-up door at the west end of the front, feed on pallets
        dx = -w / 2 + BAY * 0.5 + 0.3
        m.box("t_corr", (dx, y0 - 0.04, 1.65), (2.6, 0.05, 2.6))
        solid("c_concrete", (dx, y0 - 0.75, 0.55), (3.2, 1.5, 1.1))
        m.box("t_iron", (dx, y0 - 1.5, 0.95), (3.2, 0.1, 0.2))
        for k in range(2):
            m.box("t_wood_old", (dx - 0.8 + k * 1.6, y0 - 0.8, 1.16), (1.1, 1.0, 0.12))
            for j in range(2):
                m.box("g_tan", (dx - 0.8 + k * 1.6, y0 - 0.8, 1.35 + j * 0.24), (0.95, 0.6, 0.22))
    elif extra == "bay":
        # the farrier's: a wide shoeing bay door (closed) at the east end, an iron bracket lamp over it
        bx = w / 2 - BAY * 0.5 - 0.2
        m.box("t_wood_old", (bx, y0 - 0.03, 1.45), (2.6, 0.06, 2.6))
        for j in range(5):
            m.box("t_wood", (bx - 1.04 + j * 0.52, y0 - 0.07, 1.45), (0.06, 0.03, 2.6))
        m.beam("t_iron", (bx - 0.6, y0 - 0.08, 1.45), (bx + 0.6, y0 - 0.08, 2.4), 0.04)
    elif extra == "market":
        # the supermarket: carts by the door and a deep canopy over the door bay
        for k in range(4):
            cx = -DOOR_W / 2 - 1.1 - k * 0.34
            m.box("t_iron", (cx, y0 - 0.45, 0.62), (0.08, 0.8, 0.5))
        m.box(accent, (0, y0 - 1.0, 3.0), (BAY * 1.6, 2.0, 0.12))
        for sx in (-1, 1):
            solid("t_iron", (sx * BAY * 0.7, y0 - 1.9, 1.5), (0.1, 0.1, 3.0))
    elif extra == "diner":
        m.box("t_iron", (0, y0 - 0.5, 3.0), (BAY * 1.2, 1.0, 0.1))                                  # door canopy
    elif extra == "hotel":
        # a marquee over the hotel door on brass posts, a red carpet, potted trees, flags over the cornice
        m.box("t_green", (0, y0 - 1.6, 3.0), (4.2, 3.2, 0.24))
        m.box("t_trim", (0, y0 - 1.6, 3.14), (4.3, 3.3, 0.06))
        for sx in (-1, 1):
            solid("g_gold", (sx * 1.9, y0 - 3.05, 1.5), (0.1, 0.1, 3.0))
            m.cyl("g_clay", (sx * 2.8, y0 - 0.5, 0.0), 0.32, 0.6, sides=12, r1=0.4)
            m.cyl("t_green", (sx * 2.8, y0 - 0.5, 0.6), 0.45, 1.3, sides=10, r1=0.15)
        m.box("t_red", (0, y0 - 1.6, 0.012), (1.6, 3.2, 0.02))
        for k in (-2, -1, 1, 2):
            px = k * BAY
            m.beam("t_iron", (px, y0 - 0.1, F0 + 0.5), (px, y0 - 1.6, F0 + 1.7), 0.035)
            m.box(("t_red", "t_white", "t_blue", "t_green")[k % 4], (px, y0 - 1.0, F0 + 0.8), (0.03, 0.9, 0.6), rot=(math.radians(-38), 0, 0))
    # more pendant lamps in a big shop room (the two of house() hang at Blender x = +-2.2, y = 0.2)
    if theme != "hotel":
        bk = d / 2 - 5.0
        shade = lay.get("shade", "t_green")
        xs = [x for k in range(1, 6) for x in (-2.2 - 4.4 * k, 2.2 + 4.4 * k) if abs(x) < w / 2 - 1.4]
        ys = [0.2] + [y for y in (0.2 - 4.4, 0.2 - 8.8, 0.2 + 4.4) if -d / 2 + 2.0 < y < d / 2 - 3.6]
        for x in [-2.2, 2.2] + xs:
            for y in ys:
                if abs(x) == 2.2 and y == 0.2:
                    continue
                pendant(m, x, y, shade)
    # B1092: a flat plaster ceiling (no barn beams in a city store), a crown molding round it and, in the big
    # working stores, rows of lit ceiling panels between the pendants
    iw, idp = w - 2 * WT, d - 2 * WT
    for sy in (-1, 1):
        m.box("t_trim", (0, sy * (idp / 2 - 0.05), CEIL - 0.07), (iw, 0.1, 0.12))
    for sx in (-1, 1):
        m.box("t_trim", (sx * (iw / 2 - 0.05), 0, CEIL - 0.07), (0.1, idp, 0.12))
    if theme in ("grocery", "feed", "vet", "farrier"):                                  # farrier: B1181
        for k in range(-3, 4):
            x = k * 4.4
            if abs(x) > iw / 2 - 1.2:
                continue
            for y in [0.2 + 2.2 * j for j in range(-4, 2)]:
                if not -idp / 2 + 1.0 < y < idp / 2 - 1.0:
                    continue
                m.box("t_white", (x, y, CEIL - 0.02), (0.72, 1.32, 0.03))                          # panel frame
                m.box("lamp_panel", (x, y, CEIL - 0.037), (0.6, 1.2, 0.01))                         # lit diffuser (B1093)
    # B1984: in the stills of build 3708 every store's ceiling and pale floor was one bare flat sheet. Working stores
    # get the T-bar grid of a hung tile ceiling; the others get plaster beams a bay apart (set between the pendants,
    # which hang at 2.2 + 4.4 k). Pale stone and vinyl floors get their tile joints.
    # Build 3729 (world-shop-inside-nora, -gus): the ceiling read as one dark olive-brown sheet, since URP gives a
    # big room no bounce light up there, and the T-bar grid sat inside the 1 cm plaster sheet, so it never showed.
    # A lit-looking ceiling face (t_hall_ceiling, drawn unlit at a mid warm white, as in the sale hall) just under the
    # plaster, and the grid hung below that.
    m.box("t_hall_ceiling", (0, 0, CEIL - 0.013), (iw - 0.02, idp - 0.02, 0.002))
    if theme in ("grocery", "feed", "vet", "farrier", "clothing"):
        for k in range(-int(iw / 2.4), int(iw / 2.4) + 1):
            m.box("t_trim", (k * 1.2 + 0.6, 0, CEIL - 0.021), (0.03, idp - 0.22, 0.01))
        for k in range(-int(idp / 2.4), int(idp / 2.4) + 1):
            m.box("t_trim", (0, k * 1.2 + 0.6, CEIL - 0.021), (iw - 0.22, 0.03, 0.01))
    else:
        for k in range(-6, 6):
            x = (k + 0.5) * BAY
            if abs(x) < iw / 2 - 0.5:
                m.box("t_trim", (x, 0, CEIL - 0.07), (0.2, idp - 0.2, 0.14))
            if abs(x) < idp / 2 - 0.5:
                m.box("t_trim", (0, x, CEIL - 0.06), (iw - 0.2, 0.2, 0.12))
    JOINT = "t_trim"        # pale and thin: dark 12 mm joints drew a heavy grid over the floor (build 3711)
    if theme == "hotel" or lay.get("floor") == "t_terrazzo":
        for k in range(-int(iw / 1.8), int(iw / 1.8) + 1):
            if abs(k * 0.9) < iw / 2 - 0.1:
                m.box(JOINT, (k * 0.9, 0, FLOOR + 0.016), (0.006, idp - 0.04, 0.012))
        for k in range(-int(idp / 1.8), int(idp / 1.8) + 1):
            if abs(k * 0.9) < idp / 2 - 0.1:
                m.box(JOINT, (0, k * 0.9, FLOOR + 0.016), (iw - 0.04, 0.006, 0.012))


# ------------------------------------------------------------------ the floor of a big shop
def grid(theme, w, d, aisles):
    """Display table spots (Blender x, y, room centred) on the floor between the window displays and the counter,
    clear of the walk from the door to the counter. A supermarket keeps only a produce row by the windows."""
    hw, hd = w / 2, d / 2
    cy = hd - 2.7                                       # the counter (house(): 2.3 + BK)
    px, py = (2.9, 2.6) if theme in ("cafe", "diner") else (2.6, 2.3)
    if aisles:
        return [(-4.6, -hd + 3.2), (4.6, -hd + 3.2)]
    out = []
    y = -hd + 2.7
    while y < cy - 1.9:
        x = 2.3
        while x < hw - 1.5:
            for sx in (-1, 1):
                out.append((sx * x, y))
            x += px
        y += py
    if abs(w - 13.6) < 0.1 and abs(d - 13.6) < 0.1:      # a 4-bay shop: not too crowded
        out = out[::1]
    return out[:22]


def aisles(m, w, d, BK, cols, theme):
    """Supermarket gondolas: double-sided shelf units running front to back, 1.96 m tall with three boards a side.
    Returns shelf rows for shop_goods.fill_rows, with the facing of each side (GONDOLA_FACE) so goods face the aisle."""
    CUR["m"] = m                                        # the jeweler's showcases are built on the room mesh (B1096)
    if theme != "grocery":
        return []
    hw, hd = w / 2, d / 2
    ya, yb = -hd + 4.6, hd - 4.4
    L = yb - ya
    rows = []
    for x in (-8.6, -4.3, 4.3, 8.6):
        if abs(x) > hw - 2.0:
            continue
        cols.append((x, (ya + yb) / 2, FLOOR + 0.98, 1.0, L, 1.96))
        m.box("t_white", (x, (ya + yb) / 2, FLOOR + 0.06), (1.0, L, 0.12))                     # kick plinth
        m.box("t_white", (x, (ya + yb) / 2, FLOOR + 1.03), (0.08, L, 1.9))                      # spine
        for yy in (ya, yb):
            m.box("t_white", (x, yy, FLOOR + 0.98), (1.0, 0.05, 1.96))                          # end panels
        m.box("t_red" if x < 0 else "t_green", (x, ya - 0.04, FLOOR + 2.2), (0.9, 0.03, 0.35))   # aisle signs
        for yy in (ya + L * 0.33, ya + L * 0.67):                                                   # B1360: hanging aisle boards
            m.box("t_iron", (x, yy, (CEIL + 2.55) / 2), (0.02, 0.02, CEIL - 2.55))
            m.box("t_green" if x < 0 else "t_red", (x, yy, 2.4), (1.1, 0.04, 0.3))
            AISLE_SIGNS.append((x, yy, 2.4))             # B1961: lettered on both faces with the goods (fill_rows)
        m.box("t_white", (x, (ya + yb) / 2, FLOOR + 1.95), (1.0, L, 0.04))                      # top cap
        for z in (0.35, 0.95, 1.5):                     # the wall shelves' board heights, so goods get their headroom
            m.box("t_white", (x, (ya + yb) / 2, FLOOR + z), (1.0, L, 0.03))
            # (B1961: the bottom board held plain colored cartons; it is a shelf of bulk goods now, filled in fill_rows)
            for sx in (-1, 1):
                a = Vector((x + sx * 0.28, ya + 0.05, 0))
                u = Vector((0, 1, 0))
                GONDOLA_FACE[(round(a.x, 3), round(a.y, 3))] = Vector((sx, 0, 0))
                rows.append((a, u, L - 0.1, FLOOR + z + 0.02))
    # B1360: two checkout lanes inside the doors, either side of the walk to the counter
    for sx in (-1, 1):
        cx, cy = sx * 2.1, -hd + 2.9
        cols.append((cx, cy, FLOOR + 0.45, 0.7, 2.2, 0.9))
        m.box("t_white", (cx, cy, FLOOR + 0.45), (0.7, 2.2, 0.9))                                # the stand
        m.box("g_black", (cx, cy - 0.2, FLOOR + 0.91), (0.5, 1.6, 0.03))                         # the belt
        m.box("t_iron", (cx, cy, FLOOR + 0.06), (0.74, 2.24, 0.12))                              # kick plate
        m.box("t_white", (cx + sx * 0.2, cy + 0.85, FLOOR + 1.08), (0.32, 0.3, 0.22))             # the register
        m.box("g_black", (cx + sx * 0.2, cy + 0.78, FLOOR + 1.12), (0.28, 0.02, 0.12))           # its screen
        m.box("t_iron", (cx, cy + 1.1, FLOOR + 1.4), (0.03, 0.03, 1.0))                          # lane light pole
        # B1984: the lane sign is a framed light box (dark frame, pale face, a colored band at the top), not a solid block
        m.box("g_black", (cx, cy + 1.1, FLOOR + 1.95), (0.32, 0.05, 0.22))
        m.box("t_white", (cx, cy + 1.1, FLOOR + 1.94), (0.28, 0.056, 0.15))
        m.box("t_red" if sx < 0 else "t_green", (cx, cy + 1.1, FLOOR + 2.035), (0.28, 0.056, 0.035))
        rx = cx - sx * 0.55                                                                      # a candy rack at the lane
        for ey in (-0.75, 0.5):
            m.box("t_iron", (rx, cy + ey, FLOOR + 0.6), (0.3, 0.03, 1.2))
        for z in (0.35, 0.7, 1.05):
            m.box("t_iron", (rx, cy - 0.12, FLOOR + z), (0.3, 1.25, 0.02))
            m.box("t_iron", (rx + sx * 0.15, cy - 0.12, FLOOR + z + 0.03), (0.01, 1.25, 0.05))   # B1363: a front lip
            # B1984 (build 3713: "blocks of color"): goods stand in facings, runs of four or five of one product with one
            # height and one wrapper, as a real candy rack is stocked, in muted wrappers, not a confetti of primaries.
            prods = (("g_leather", "g_gold"), ("t_white", "t_red"), ("g_black", "g_gold"), ("t_blue", "t_white"),
                     ("g_leather", "t_white"), ("t_green", "t_white"), ("t_red", "t_white"))
            k, fi = 0, int(z * 10)
            while k < 22:
                run = 4 + (fi * 5) % 2
                col, band = prods[fi % len(prods)]
                hh = (0.10, 0.12, 0.085)[fi % 3]
                n = min(run, 22 - k)
                # Build 3729 (84%): the packed slabs still read as bricks. Each facing stands in an open cardboard
                # display tray, and the packs are thinner, a little uneven in height and set and some taken.
                y0 = cy - 0.7 + k * 0.053
                m.box("g_tan", (rx, y0 + (n - 1) * 0.0265, FLOOR + z + 0.028), (0.25, n * 0.053 - 0.006, 0.036))
                for j in range(n):
                    y = y0 + j * 0.053
                    for ri, r in enumerate((-0.06, 0.06)):
                        q = math.sin((fi * 13 + j * 7 + ri * 3 + z * 100) * 12.9898) * 43758.5453
                        q -= math.floor(q)
                        if q < 0.12:
                            continue                                    # sold: a gap in the facing
                        h = hh * (0.94 + 0.12 * q)
                        yy = y + (q - 0.5) * 0.008
                        m.box(col, (rx + r, yy, FLOOR + z + 0.012 + h / 2), (0.096, 0.03, h))
                        m.box(band, (rx + r, yy, FLOOR + z + 0.012 + h * 0.62), (0.098, 0.032, h * 0.22))
                k += run
                fi += 3
        cols.append((rx, cy - 0.12, FLOOR + 0.6, 0.32, 1.3, 1.2))
    return rows


_row_face = shop_goods.row_face


def row_face(a, u, L):
    n = GONDOLA_FACE.get((round(a.x, 3), round(a.y, 3)))
    if n is None:
        return _row_face(a, u, L)
    return math.atan2(n.x, -n.y), n


shop_goods.row_face = row_face
_fill_rows = shop_goods.fill_rows


def fill_rows(g, rows, picks, hmax_of, skip_mid=True):
    """Supermarket gondolas get packaged goods only (fruit stays on the produce tables), which keeps the triangles down."""
    gond = [r for r in rows if (round(r[0].x, 3), round(r[0].y, 3)) in GONDOLA_FACE]
    rest = [r for r in rows if (round(r[0].x, 3), round(r[0].y, 3)) not in GONDOLA_FACE]
    _fill_rows(g, rest, picks, hmax_of, skip_mid)
    if gond:
        S = shop_goods
        low = min(r[3] for r in gond) + 0.2
        _fill_rows(g, [r for r in gond if r[3] > low], [S.ph("cans", 3), S.ph("cartons"), S.grocery_boxes(), S.grocery_boxes(5), S.ph("gallon", 2),
                                                         S.jars("jars_food", 4), S.ph("cans", 2)], hmax_of, skip_mid)
        # B1961: the bottom boards hold the bulky goods (they held plain colored blocks): jugs by the row, crates, family packs
        _fill_rows(g, [r for r in gond if r[3] <= low], [S.ph("gallon", 3), S.ph("crate"), S.grocery_boxes(8), S.grocery_boxes(6),
                                                          S.grocery_boxes(8), S.ph("cartons", 2)], hmax_of, skip_mid)
        # B1961: the hanging aisle boards say what the aisle holds, on both faces (they were blank)
        for i, (x, y, z) in enumerate(AISLE_SIGNS):
            for face, off in ((-math.pi / 2, -0.02), (math.pi / 2, 0.02)):
                g.panel(S._aisle_cell()[0], S._aisle_sub((i + (face > 0)) % len(S.AISLE_BOARDS)), x, y + off, z, 0.9, 0.257, face, frame=None, depth=0.005)
        del AISLE_SIGNS[:]


shop_goods.fill_rows = fill_rows


# ------------------------------------------------------------------ the city jeweler (B1096)
# The town's jewelry layout (white utility tables on a barn floor) looked wrong in a city jeweler: Unity stills of
# run 51639386593 had it the weakest store. Here each display spot is a glass showcase on a dark wood cabinet
# with a brass rim, trays, watches and necklaces laid on blue velvet inside it; the corner tables become tall
# glass towers on plinths, with a mirror on a stand beside each.
_town_jewelry = shop_goods.THEMES["jewelry"]


def _showcase(m, x, y, cols, w=1.3, dd=0.62, body="t_wood"):
    fl = FLOOR
    m.box(body, (x, y, fl + 0.43), (w, dd, 0.86))                                      # cabinet
    m.box("t_trim", (x, y, fl + 0.04), (w + 0.04, dd + 0.04, 0.08))                    # kick plinth
    frame = {"t_wood": "t_wood_old", "t_wood_old": "t_wood"}.get(body, "t_trim")
    for s_ in (-1, 1):                                                                 # B2537: framed panels all around (it was a plain box)
        for axis, L, off in ((0, w, dd / 2), (1, dd, w / 2)):
            n = 2 if L > 0.9 else 1
            at = lambda t, zz, lw, lh, paint=frame: m.box(paint, (x + t, y + s_ * (off + 0.006), fl + zz) if axis == 0 else (x + s_ * (off + 0.006), y + t, fl + zz),
                                             (lw, 0.014, lh) if axis == 0 else (0.014, lw, lh))
            for zz, lh in ((0.13, 0.1), (0.8, 0.1)):
                at(0.0, zz, L + 0.024, lh)
            for k in range(n + 1):
                at(-L / 2 + 0.035 + k * (L - 0.07) / n, 0.465, 0.07, 0.57)
            for k in range(n):                                                         # the raised field in each panel
                at(-L / 2 + 0.035 + (k + 0.5) * (L - 0.07) / n, 0.465, (L - 0.07) / n - 0.17, 0.47, body)
    m.box("g_gold", (x, y, fl + 0.87), (w + 0.02, dd + 0.02, 0.02))                    # brass rim
    m.box("t_pane", (x, y, fl + 1.18), (w, dd, 0.012))                                 # glass lid
    for sy in (-1, 1):
        m.box("t_pane", (x, y + sy * (dd / 2 - 0.006), fl + 1.03), (w, 0.012, 0.3))
    for sx in (-1, 1):
        m.box("t_pane", (x + sx * (w / 2 - 0.006), y, fl + 1.03), (0.012, dd, 0.3))
        for sy in (-1, 1):
            m.box("g_gold", (x + sx * (w / 2 - 0.01), y + sy * (dd / 2 - 0.01), fl + 1.03), (0.02, 0.02, 0.32))
    cols.append((x, y, fl + 0.6, w, dd, 1.2))
    return Vector((x, y, fl + 0.88))


def _city_jewelry(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "jewelry":
        return _town_jewelry(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    S.fill_rows(g, rows, [S.ph("brass_a", 2), S.ph("brass_b", 2), S.pots(2), S.ph("clock"), S.jewelry_tray(), S.ph("watch", 3),
                          S.pots(1)], H)
    for c in S._islands(hw, fl):
        top = _showcase(m, c.x, c.y, cols)
        g.box((top.x, top.y, top.z + 0.008), (1.24, 0.56, 0.016), 0.0, "velvet")
        for k in range(3):
            S.jewelry_tray()(g, top + Vector((-0.42 + k * 0.42, -0.08, 0.016)), 0.0, Vector((0, -1, 0)), 0.3, Vector((1, 0, 0)))
        for k in range(3):
            g.necklace(top.x - 0.42 + k * 0.42, top.y + 0.17, top.z + 0.2, -math.pi / 2, ("gold", "silver")[k % 2], k % 4)
    y0, y1 = -hd + 0.5, hd - 3.7                                                         # red runner, door to counter
    rug(m, 0, (y0 + y1) / 2, 1.7, y1 - y0, fl + 0.006)                                    # B2374: woven, as the hotel's (it was one flat red strip)
    c1, c2 = S._corners(hw, hd, fl)
    for c in (c1, c2):
        x, y = c.x, c.y
        m.box("t_wood", (x, y, fl + 0.5), (0.6, 0.6, 1.0))                                # plinth
        m.box("g_gold", (x, y, fl + 1.01), (0.62, 0.62, 0.02))
        for sx in (-1, 1):
            m.box("t_pane", (x + sx * 0.294, y, fl + 1.4), (0.012, 0.6, 0.76))
            m.box("t_pane", (x, y + sx * 0.294, fl + 1.4), (0.6, 0.012, 0.76))
        m.box("t_pane", (x, y, fl + 1.78), (0.6, 0.6, 0.012))
        m.box("t_wood", (x, y, fl + 1.84), (0.64, 0.64, 0.1))                             # cap
        cols.append((x, y, fl + 0.95, 0.6, 0.6, 1.9))
        g.put(("statue", "vase_old")[c is c2], x, y, fl + 1.02, 0.0)
    S.counter_goods(g, [S.jewelry_tray(), S.ph("watch", 2)])
    # B1364: a brass chandelier over the runner
    cy = (y0 + y1) / 2
    zc = 2.45
    m.cyl("g_gold", (0, cy, zc), 0.015, CEIL - zc, sides=8)
    for r, z, n in ((0.55, zc, 10), (0.32, zc + 0.18, 6)):
        for k in range(n):
            a_ = k * 2 * math.pi / n
            px, py = math.cos(a_) * r, math.sin(a_) * r
            m.cyl("g_gold", (px, cy + py, z - 0.03), 0.03, 0.04, sides=10)
            m.cyl("lamp_bulb", (px, cy + py, z + 0.01), 0.035, 0.11, sides=10)
        m.cyl("g_gold", (0, cy, z - 0.035), r, 0.02, sides=28)
    m.cyl("g_gold", (0, cy, zc - 0.2), 0.08, 0.2, sides=12)
    m.cyl("lamp_bulb", (0, cy, zc - 0.28), 0.06, 0.08, sides=12)


shop_goods.THEMES["jewelry"] = _city_jewelry


# ------------------------------------------------------------------ the city bakery (B1097)
# Bea's had the town layout (plain wood tables of bread, a white rug). A city bakery sells from glass pastry cases:
# white cases with a brass rim, steel trays of croissants, buns and cakes inside, loaves on the wall racks, flour
# sacks and a tall cake stand in the corners.
_town_bakery = shop_goods.THEMES["bakery"]


def _city_bakery(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "bakery":
        return _town_bakery(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods

    def tray(key, n=6):
        def f(top, dx):
            q = top + Vector((dx, 0, 0))
            g.box((q.x, q.y, q.z + 0.01), (0.5, 0.42, 0.02), 0.0, "steel")
            for k in range(n):
                g.put(key, q.x + (k % 3 - 1) * 0.15, q.y + (k // 3 - 0.5) * 0.16, q.z + 0.02, g.rnd.uniform(-0.3, 0.3))
        return f

    def loaves(g_, p, rz, n_, hmax, u):
        for k in range(3):
            q = p + u * (0.12 + k * 0.2)
            g_.lump(q, (0.17, 0.28, 0.12), "bread", rz, noise=0.04)
        return 0.6
    S.fill_rows(g, rows, [loaves, S.ph("buns"), loaves, S.in_basket("croissant", 5), S.ph("cake"), S.jars("jars_food", 3)], H)
    picks = [tray("croissant"), tray("buns", 3), tray("croissant", 4)]
    isl = S._islands(hw, fl)
    y0 = min(c.y for c in isl)
    for i, c in enumerate(isl):
        if abs(c.y - y0) < 0.3:                                          # B1361: a sit-down row of bistro tables by the windows
            m.cyl("t_iron", (c.x, c.y, fl), 0.26, 0.03, sides=14)
            m.cyl("t_iron", (c.x, c.y, fl), 0.035, 0.72, sides=8)
            m.cyl("t_white", (c.x, c.y, fl + 0.72), 0.38, 0.03, sides=24)
            m.cyl("g_gold", (c.x, c.y, fl + 0.715), 0.385, 0.012, sides=24)
            for k in range(2):
                a_ = k * math.pi + 0.3 + i * 0.4
                bistro_chair(m, c.x + math.cos(a_) * 0.62, c.y + math.sin(a_) * 0.62, fl, a_ + math.pi)
                g.put("plate", c.x + math.cos(a_) * 0.2, c.y + math.sin(a_) * 0.2, fl + 0.75, 0.0)
            g.put(("croissant", "cake", "buns")[i % 3], c.x, c.y, fl + 0.77, i)
            cols.append((c.x, c.y, fl + 0.45, 1.4, 1.4, 0.9))
            continue
        if abs(c.y - y0 - 2.3) < 0.3 and abs(c.x) > hw * 0.6:           # B1361: an oak bread rack of slanted bins, facing the aisle
            sx = -1 if c.x > 0 else 1
            for ey in (-0.65, 0.65):
                m.box("t_wood_old", (c.x, c.y + ey, fl + 0.85), (0.6, 0.05, 1.7))
            m.box("t_wood_old", (c.x - sx * 0.28, c.y, fl + 0.85), (0.04, 1.3, 1.7))
            for z in (0.4, 0.9, 1.4):
                m.box("t_wood_old", (c.x, c.y, fl + z), (0.58, 1.3, 0.03), rot=(0.0, -sx * 0.3, 0.0))
                m.box("t_wood_old", (c.x + sx * 0.28, c.y, fl + z + 0.08), (0.03, 1.3, 0.1))
                for k in range(4):
                    g.lump(Vector((c.x + sx * 0.04, c.y - 0.45 + k * 0.3, fl + z + 0.1)), (0.17, 0.26, 0.12), "bread", math.pi / 2, noise=0.04)
            cols.append((c.x, c.y, fl + 0.85, 0.62, 1.35, 1.7))
            continue
        top = _showcase(m, c.x, c.y, cols, body="t_wood_old")
        for k, dx in enumerate((-0.38, 0.38)):
            if (i + k) % 3 == 2:
                g.put("cake", top.x + dx, top.y, top.z, 0.0)
            else:
                picks[(i + k) % 3](top, dx)
    c1, c2 = S._corners(hw, hd, fl)
    g.sack_pile(c1.x, c1.y, c1.z, 0.0, ["sack_flour"], layers=2)
    top = S.table(g, c2, w=0.8, d=0.6, h=0.8, cell="paint_white")
    for k, z in enumerate((0.0, 0.32)):                                                  # a two-tier cake stand
        g.put("cake", top.x, top.y, top.z + z, 0.0)
    m.box("t_white", (c2.x, c2.y, fl + 0.8 + 0.3), (0.5, 0.5, 0.02))
    S.counter_goods(g, [S.ph("cake"), loaves])
    # B1361: chalkboard menus in oak frames above the back shelves, the bread racks stand in the middle row
    yb = hd - WT - 0.03
    for k, x in enumerate((-hw * 0.55, 0.0, hw * 0.55)):
        if abs(x) < 0.1:
            continue
        m.box("t_wood_old", (x, yb, fl + 2.45), (1.5, 0.04, 0.62))
        m.box("g_black", (x, yb - 0.025, fl + 2.45), (1.38, 0.02, 0.5))
        for r in range(4):
            m.box("t_white", (x - 0.25 + (r % 2) * 0.1, yb - 0.04, fl + 2.6 - r * 0.1), (0.7 - (r % 2) * 0.2, 0.005, 0.025))


shop_goods.THEMES["bakery"] = _city_bakery


# ------------------------------------------------------------------ the city saddlery (B1098)
# Owen's kept the town tack layout: every display spot a steel bar of saddle pads. A city saddlery shows saddles:
# every other spot is a low wood platform with a pair of saddles on stands, the others keep the pad racks; the
# town walls of saddle racks and bridles stay.
_town_tack = shop_goods.THEMES["tack"]


def _city_tack(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "tack":
        return _town_tack(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    pick = lambda i: (i + i // 2) % 2 == 0                               # a checkerboard: the grid lists left, right per spot
    saddles = [c for i, c in enumerate(isl) if pick(i)]
    S.LAYOUT["islands"] = []                                             # B1362: oak blanket racks replace the town pad racks
    _town_tack(g, rows, hw, hd, fl, cols, H, WT, CEIL)                  # walls, corners, counter
    cloth = ("t_red", "t_blue", "t_green", "g_leather", "t_blue", "t_red", "g_tan", "t_green")
    for i, c in enumerate(isl):
        if pick(i):
            continue
        for ey in (-0.8, 0.8):                                           # A-frame ends
            for sx in (-1, 1):
                m.box("t_wood_old", (c.x + sx * 0.22, c.y + ey, fl + 0.72), (0.06, 0.06, 1.5), rot=(0.0, -sx * 0.28, 0.0))
            m.box("t_wood_old", (c.x, c.y + ey, fl + 0.3), (0.95, 0.05, 0.05))
        for k, (dx, z) in enumerate(((-0.3, 0.75), (0.0, 1.4), (0.3, 0.75))):
            m.cyl("t_wood_old", (c.x + dx, c.y - 0.82, fl + z), 0.022, 1.64, sides=8, rot=Matrix.Rotation(-math.pi / 2, 4, 'X'))
            col = cloth[(i * 3 + k) % len(cloth)]
            m.cyl(col, (c.x + dx, c.y - 0.62, fl + z), 0.04, 1.24, sides=10, rot=Matrix.Rotation(-math.pi / 2, 4, 'X'))  # folded over the bar
            for sx in (-1, 1):
                m.box(col, (c.x + dx + sx * 0.035, c.y, fl + z - 0.13), (0.015, 1.24, 0.26))  # hanging down each side
                m.box("t_white", (c.x + dx + sx * 0.044, c.y, fl + z - 0.22), (0.003, 1.24, 0.025))  # a trim stripe
        cols.append((c.x, c.y, fl + 0.75, 1.2, 1.7, 1.5))
    for c in saddles:
        m.box("t_wood_old", (c.x, c.y, fl + 0.06), (1.9, 0.9, 0.12))                     # platform
        for dx in (-0.48, 0.48):
            g.saddle_stand(c.x + dx, c.y, fl + 0.12, math.pi / 2)
        cols.append((c.x, c.y, fl + 0.55, 1.9, 0.9, 1.1))


shop_goods.THEMES["tack"] = _city_tack


# ------------------------------------------------------------------ the city farrier supply (B1180)
# Finn's had the town layout: plain wood tables with a few shoes and a plaid rug on a barn floor. A city farrier
# supply is a trade counter: steel shelving bays stocked with horseshoes and tool boxes, anvils for sale on steel
# stands between them, on a sealed concrete floor.
_town_farrier = shop_goods.THEMES["farrier"]


def _anvil(g, a):
    g.box(a + Vector((0, 0, 0.06)), (0.28, 0.16, 0.12), 0.0, "iron")
    g.box(a + Vector((0, 0, 0.16)), (0.12, 0.1, 0.1), 0.0, "iron")
    g.box(a + Vector((0.04, 0, 0.25)), (0.4, 0.12, 0.08), 0.0, "iron")
    g.lathe(a + Vector((0.36, 0, 0.21)), [(0.0, 0), (0.05, 0.0), (0.0, 0.08)], "iron", sides=8)


def anvil(m, x, y, z, rz=0.0):
    """A London-pattern anvil standing at (x, y, z), its horn toward +x: splayed feet, a narrow waist, a long
    face with a step down to the table and a tapering round horn, and a hardy hole in the heel."""
    R = Matrix.Rotation(rz, 3, 'Z')
    P = lambda dx, dz: tuple(Vector((x, y, z)) + R @ Vector((dx, 0, dz)))
    m.box("t_iron", P(0.0, 0.025), (0.42, 0.26, 0.05), rot=(0, 0, rz))                 # feet
    m.box("t_iron", P(0.0, 0.075), (0.3, 0.19, 0.05), rot=(0, 0, rz))
    m.box("t_iron", P(0.0, 0.15), (0.15, 0.12, 0.1), rot=(0, 0, rz))                  # waist
    m.box("t_iron", P(-0.02, 0.215), (0.3, 0.15, 0.03), rot=(0, 0, rz))               # flare under the face
    m.box("t_iron", P(-0.07, 0.265), (0.44, 0.15, 0.07), rot=(0, 0, rz))              # face and heel
    m.box("t_iron", P(0.2, 0.25), (0.1, 0.13, 0.05), rot=(0, 0, rz))                  # the step (table)
    rot = Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(math.pi / 2, 4, 'Y')
    m.cyl("t_iron", P(0.25, 0.25), 0.055, 0.3, sides=12, r1=0.006, rot=rot)          # the horn
    m.box("g_black", P(-0.23, 0.301), (0.03, 0.03, 0.004), rot=(0, 0, rz))            # hardy hole
    m.box("t_trim", P(-0.07, 0.3005), (0.43, 0.14, 0.002), rot=(0, 0, rz))            # the polished face


def _city_farrier(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "farrier":
        return _town_farrier(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    S.LAYOUT["islands"] = []                                             # the town tables go; walls, corners, counter stay
    _town_farrier(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    for i, c in enumerate(isl):
        if (i + i // 2) % 2 == 0:
            # an anvil for sale on an oak stump, on a concrete plinth (B1181: a real anvil shape)
            m.box("c_concrete", (c.x, c.y, fl + 0.04), (0.9, 0.6, 0.08))
            m.cyl("t_wood_old", (c.x, c.y, fl + 0.08), 0.23, 0.5, sides=14, r1=0.21)
            for sx in (-1, 1):                                                  # iron bands round the stump
                m.cyl("t_iron", (c.x, c.y, fl + 0.08 + (0.12 if sx < 0 else 0.4)), 0.235, 0.03, sides=14)
            anvil(m, c.x, c.y, fl + 0.58)
            cols.append((c.x, c.y, fl + 0.45, 0.9, 0.6, 0.9))
        else:
            # a steel shelving bay: four posts, three shelves of horseshoes and boxes
            for sx in (-1, 1):
                for sy in (-1, 1):
                    m.box("t_iron", (c.x + sx * 0.62, c.y + sy * 0.26, fl + 0.7), (0.04, 0.04, 1.4))
            for z in (0.12, 0.62, 1.12):
                m.box("t_iron", (c.x, c.y, fl + z), (1.28, 0.56, 0.025))
                for k in range(5):
                    g.horseshoe(c.x - 0.5 + k * 0.15, c.y - 0.12, fl + z + 0.17, -math.pi / 2)
                for k in range(2):                                               # cartons of shoes
                    v_ = (i + k + int(z * 2)) % 4                                      # B2538: printed cartons, two to a pile (they were blank tan boxes)
                    for j in range(2):
                        g.box((c.x + 0.25 + k * 0.3, c.y + 0.03 - 0.02 * j, fl + z + 0.075 + j * 0.122), (0.26, 0.36, 0.12), 0.03 * (j - k), g.lib.carton_cell,
                              (v_ % 2 / 2 + 0.006, 0.506 - v_ // 2 / 2, v_ % 2 / 2 + 0.494, 0.994 - v_ // 2 / 2))
            cols.append((c.x, c.y, fl + 0.7, 1.3, 0.6, 1.4))


shop_goods.THEMES["farrier"] = _city_farrier


# ------------------------------------------------------------------ the city bookshop (B1182)
# Ben's had the town layout: plain tables with stacks of books and a rug on a barn floor. A city bookshop is lined
# with stock: the front row keeps display tables of new books, the rest of the floor is tall double-sided oak
# bookcases running front to back, and the back corner is a reading nook with two leather armchairs and a lamp.
_town_books = shop_goods.THEMES["books"]


def bookcase(m, g, x, y, fl, L=1.7, H=1.9, D=0.6):
    """A double-sided oak bookcase along y, full of books on four shelves a side."""
    m.box("t_wood_old", (x, y, fl + 0.05), (D + 0.04, L + 0.04, 0.1))                 # plinth
    m.box("t_wood_old", (x, y, fl + H / 2), (0.03, L, H))                              # spine board
    for sy in (-1, 1):
        m.box("t_wood_old", (x, y + sy * (L / 2 - 0.02), fl + H / 2), (D, 0.04, H))    # end panels
    m.box("t_wood_old", (x, y, fl + H - 0.03), (D + 0.06, L + 0.08, 0.06))             # top
    for z in (0.1, 0.55, 1.0, 1.45):
        m.box("t_wood_old", (x, y, fl + z + 0.012), (D, L - 0.04, 0.025))
        for sx in (-1, 1):
            g.books_row(Vector((x + sx * 0.17, y - L / 2 + 0.04, fl + z + 0.025)), Vector((0, 1, 0)), L - 0.1,
                        fl + z + 0.025, math.pi / 2, 0.38)


def armchair(m, x, y, fl, rz):
    """A leather club armchair facing rz (0 faces -y)."""
    R = Matrix.Rotation(rz, 3, 'Z')
    P = lambda dx, dy, z: tuple(Vector((x, y, fl)) + R @ Vector((dx, dy, z)))
    m.box("t_wood_old", P(0, 0, 0.05), (0.78, 0.74, 0.1), rot=(0, 0, rz))              # base
    m.box("g_leather", P(0, -0.03, 0.27), (0.56, 0.66, 0.34), rot=(0, 0, rz))           # seat
    m.box("g_leather", P(0, 0.29, 0.58), (0.74, 0.16, 0.62), rot=(0, 0, rz))            # back
    sp = P(0, -0.08, 0.44)
    seat_at(sp[0], sp[1], sp[2], math.sin(rz), -math.cos(rz), 0.5, 0.55, 0.44)          # B1444
    for sx in (-1, 1):
        m.box("g_leather", P(sx * 0.31, -0.02, 0.4), (0.15, 0.7, 0.42), rot=(0, 0, rz))  # arms


def _city_books(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "books":
        return _town_books(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    y0 = min(c.y for c in isl)
    y1 = max(c.y for c in isl)
    front = [c for c in isl if abs(c.y - y0) < 0.3]
    nook = max((c for c in isl if abs(c.y - y1) < 0.3), key=lambda c: c.x)
    S.LAYOUT["islands"] = [(c.x, c.y) for c in front]
    _town_books(g, rows, hw, hd, fl, cols, H, WT, CEIL)                  # wall shelves, front tables, corners, counter
    for c in isl:
        if c in front or c is nook:
            continue
        bookcase(m, g, c.x, c.y, fl)
        cols.append((c.x, c.y, fl + 0.95, 0.66, 1.76, 1.9))
    x, y = nook.x, nook.y                                                # the reading nook
    m.box("t_red", (x, y, fl + 0.012), (2.2, 1.8, 0.014))
    for sx in (-1, 1):
        armchair(m, x + sx * 0.7, y, fl, sx * math.pi / 2)
    m.cyl("t_wood_old", (x, y, fl), 0.28, 0.5, sides=16)                               # side table
    m.cyl("t_wood_old", (x, y, fl + 0.5), 0.32, 0.04, sides=16)
    g.put("lamp", x, y, fl + 0.54, 0.0)
    cols.append((x, y, fl + 0.45, 2.2, 1.0, 0.9))


shop_goods.THEMES["books"] = _city_books


# ------------------------------------------------------------------ the city gift shop (B1183)
# Gwen's had the town layout: plain tables with a few gifts and a plaid rug on a barn floor. A city gift shop shows
# its stock on round white tiered stands, three tiers each, set out across a warm plank floor with rose walls.
_town_gifts = shop_goods.THEMES["gifts"]
TIERS = ((0.42, 0.62), (0.78, 0.44), (1.12, 0.26))                       # (top height, radius) of each tier


def tier_stand(m, x, y, fl):
    """A round white display stand: a foot, a column and three tiers with a gold edge."""
    m.cyl("t_trim", (x, y, fl), 0.32, 0.04, sides=24)
    m.cyl("t_trim", (x, y, fl), 0.05, TIERS[-1][0], sides=12)
    for z, r in TIERS:
        m.cyl("t_trim", (x, y, fl + z - 0.035), r, 0.035, sides=28)
        m.cyl("g_gold", (x, y, fl + z - 0.04), r + 0.008, 0.012, sides=28)


def gift_box(m, x, y, z, w, h, col, ribbon, yaw=0.0):
    """B1368: a wrapped gift: a box in paper, a ribbon both ways round it and a bow on top."""
    m.box(col, (x, y, z + h / 2), (w, w, h), rot=(0, 0, yaw))
    m.box(ribbon, (x, y, z + h / 2), (w + 0.004, 0.025, h + 0.004), rot=(0, 0, yaw))
    m.box(ribbon, (x, y, z + h / 2), (0.025, w + 0.004, h + 0.004), rot=(0, 0, yaw))
    for e in (-1, 1):
        m.box(ribbon, (x + e * 0.02 * math.cos(yaw), y + e * 0.02 * math.sin(yaw), z + h + 0.015), (0.05, 0.02, 0.03), rot=(0, e * 0.5, yaw))


def _city_gifts(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "gifts":
        return _town_gifts(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    S.LAYOUT["islands"] = []                                             # the town tables go; walls, corners, counter stay
    _town_gifts(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    papers = (("t_red", "g_gold"), ("t_blue", "t_white"), ("t_green", "g_gold"), ("t_white", "t_red"), ("g_cream", "t_blue"))
    for i, c in enumerate(isl):
        tier_stand(m, c.x, c.y, fl)
        (z0, r0), (z1, r1), (z2, r2) = TIERS
        for k in range(7):                                               # bottom tier: wrapped gifts between vases and bowls (B1368)
            a = k * 2 * math.pi / 7 + i
            x, y = c.x + math.cos(a) * (r0 - 0.16), c.y + math.sin(a) * (r0 - 0.16)
            if (i + k) % 3 == 2:
                S.pot(g, x, y, fl + z0, (i + k) % 4, k + i, 0.9)
            else:
                col, rib = papers[(i * 2 + k) % len(papers)]
                gift_box(m, x, y, fl + z0, 0.16 + 0.04 * (k % 2), 0.1 + 0.05 * ((i + k) % 3), col, rib, a)
        for k in range(5):                                               # middle tier: candles and bowls
            a = k * 2 * math.pi / 5 + i * 0.7
            x, y = c.x + math.cos(a) * (r1 - 0.13), c.y + math.sin(a) * (r1 - 0.13)
            if (i + k) % 2:
                g.candle(x, y, fl + z1, 0.12 + 0.03 * (k % 3))
            else:
                S.pot(g, x, y, fl + z1, k + 1, k + 2 * i, 0.8)           # B1368: no rough frames or brass
        if i % 3 == 0:
            S.pot(g, c.x, c.y, fl + z2, 3, i // 3 + 1, 1.15)                # the top: one piece
        else:
            g.put(("statue", "horse_bust")[i % 3 - 1], c.x, c.y, fl + z2, 0.0)
        cols.append((c.x, c.y, fl + 0.6, 1.24, 1.24, 1.2))


shop_goods.THEMES["gifts"] = _city_gifts


# ------------------------------------------------------------------ the city feed warehouse (B1188)
# Ida's kept the town layout: pallets of sacks set straight on a plank floor. A city feed store is a warehouse:
# blue steel pallet racking with red beams, two levels of pallets of sacks above a floor pallet, between floor
# stacks of sacks, on a sealed concrete floor.
_town_feed = shop_goods.THEMES["feed"]
FEED_SACKS = ["sack_oats", "sack_sweet", "sack_pellet", "sack_bran"]


def pallet_rack(m, g, x, y, fl, levels=(0.95, 1.75)):
    """A two-bay-deep pallet rack along x: blue uprights, red load beams, a pallet of sacks on the floor and on each beam level."""
    top = min(levels[-1] + 0.8, CEIL - fl - 0.15)                      # under the 3 m shop ceiling
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.box("t_blue", (x + sx * 0.66, y + sy * 0.5, fl + top / 2), (0.07, 0.07, top))
        for z in (0.3, top * 0.5, top - 0.2):                              # cross bracing on the end frames
            m.box("t_blue", (x + sx * 0.66, y, fl + z), (0.03, 1.0, 0.03))
    for z in levels:
        for sy in (-1, 1):
            m.box("t_red", (x, y + sy * 0.5, fl + z - 0.06), (1.32, 0.05, 0.12))
        g.sack_pile(x, y, fl + z, 0.0, FEED_SACKS, layers=2)
    g.sack_pile(x, y, fl, 0.0, FEED_SACKS, layers=3)


def _city_feed(g, rows, hw, hd, fl, cols, H, WT, CEIL_):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "feed":
        return _town_feed(g, rows, hw, hd, fl, cols, H, WT, CEIL_)
    S = shop_goods
    isl = S._islands(hw, fl)
    racks = [c for i, c in enumerate(isl) if (i + i // 2) % 2 == 0]
    S.LAYOUT["islands"] = [(c.x, c.y) for c in isl if c not in racks]    # floor stacks stay at the other spots
    _town_feed(g, rows, hw, hd, fl, cols, H, WT, CEIL_)
    for c in racks:
        pallet_rack(m, g, c.x, c.y, fl)
        cols.append((c.x, c.y, fl + 1.3, 1.4, 1.1, 2.6))
    # B1370: stacks of hay bales on pallets inside the doors, either side of the walk in, with a price board
    for sx in (-1, 1):
        hx, hy = sx * 3.6, -hd + 0.95
        m.box("t_wood_old", (hx, hy, fl + 0.06), (2.0, 1.0, 0.12))
        z = fl + 0.12
        for layer in range(3):
            for ex in (-0.46, 0.46):
                if layer == 2 and ex * sx > 0:
                    continue                                             # the top layer is one bale short, as if some were sold
                for ey in (-0.23, 0.23):
                    g.hay_bale(hx + ex, hy + ey, z, 0.0)
            z += 0.41
        m.box("t_iron", (hx - sx * 1.15, hy, fl + 0.6), (0.03, 0.03, 1.2))
        m.box("t_wood_old", (hx - sx * 1.15, hy - 0.02, fl + 1.25), (0.5, 0.03, 0.34))
        m.box("g_black", (hx - sx * 1.15, hy - 0.04, fl + 1.25), (0.44, 0.01, 0.28))
        for r in range(2):
            m.box("t_white", (hx - sx * 1.15, hy - 0.046, fl + 1.31 - r * 0.1), (0.3 - r * 0.08, 0.003, 0.03))
        cols.append((hx, hy, fl + 0.7, 2.0, 1.0, 1.4))


shop_goods.THEMES["feed"] = _city_feed


# ------------------------------------------------------------------ the city café (B1187)
# Cal's had the town layout: square white tables with box chairs and a rug. A city café has round bistro tables on
# iron pedestals with bentwood chairs, and glass pastry cases of cakes and croissants in the front row, on a tiled
# floor.
_town_cafe = shop_goods.THEMES["cafe"]


def bistro_chair(m, x, y, fl, yaw):
    """A bentwood café chair facing yaw (toward the table): a round seat on four legs and a hooped back."""
    c, s_ = math.cos(yaw), math.sin(yaw)
    for a in (0.785, 2.356, 3.927, 5.498):
        m.cyl("t_wood_old", (x + math.cos(a) * 0.14, y + math.sin(a) * 0.14, fl), 0.015, 0.45, sides=6)
    m.cyl("t_wood_old", (x, y, fl + 0.45), 0.2, 0.04, sides=16)
    seat_at(x, y, fl + 0.49, c, s_, 0.38, 0.38, 0.49)                                    # B1444: facing the table
    bx, by = x - c * 0.18, y - s_ * 0.18
    for e in (-1, 1):                                                    # the back posts
        m.cyl("t_wood_old", (bx - s_ * e * 0.14, by + c * e * 0.14, fl + 0.49), 0.014, 0.42, sides=6)
    m.box("t_wood_old", (bx, by, fl + 0.88), (0.06, 0.32, 0.06), rot=(0, 0, yaw))      # the top rail
    m.box("t_wood_old", (bx, by, fl + 0.7), (0.025, 0.28, 0.025), rot=(0, 0, yaw))


def _city_cafe(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "cafe":
        return _town_cafe(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    S.LAYOUT["islands"] = []                                             # the town tables go; walls, corners, counter stay
    _town_cafe(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    y0 = min(c.y for c in isl)
    xin = min(abs(c.x) for c in isl)
    food = ("croissant", "cake", "croissant", "buns")
    for i, c in enumerate(isl):
        if abs(c.y - y0) < 0.3 and abs(abs(c.x) - xin) < 0.3:            # pastry cases by the windows
            _showcase(m, c.x, c.y, cols, w=1.5, dd=0.66, body="t_white")
            for k in range(3):
                g.put(food[(i + k) % 4], c.x - 0.45 + k * 0.45, c.y, fl + 0.88, k)
            continue
        m.cyl("t_iron", (c.x, c.y, fl), 0.26, 0.03, sides=14)            # a bistro table
        m.cyl("t_iron", (c.x, c.y, fl), 0.035, 0.72, sides=8)
        m.cyl("t_white", (c.x, c.y, fl + 0.72), 0.38, 0.03, sides=24)
        m.cyl("g_gold", (c.x, c.y, fl + 0.715), 0.385, 0.012, sides=24)
        for k in range(3):
            a = k * 2 * math.pi / 3 + i * 0.5
            bistro_chair(m, c.x + math.cos(a) * 0.62, c.y + math.sin(a) * 0.62, fl, a + math.pi)
            g.put("plate", c.x + math.cos(a) * 0.2, c.y + math.sin(a) * 0.2, fl + 0.75, 0.0)
        g.put(food[i % 4], c.x + 0.05, c.y - 0.05, fl + 0.77, i)
        cols.append((c.x, c.y, fl + 0.45, 1.5, 1.5, 0.9))
    # B1367: a chrome espresso machine and grinder at the end of the counter, cups stacked on top
    x0, x1 = S.counter_span()
    ex, ey, ez = x1 - 0.75, 2.3 + S.bk() + 0.05, fl + 1.02
    g.box((ex, ey, ez + 0.22), (0.7, 0.45, 0.44), 0.0, "steel")
    g.box((ex, ey - 0.23, ez + 0.3), (0.62, 0.02, 0.18), 0.0, "leather_black")
    for k in (-0.18, 0.18):
        g.box((ex + k, ey - 0.27, ez + 0.17), (0.07, 0.08, 0.04), 0.0, "steel")                 # group heads
        g.box((ex + k, ey - 0.33, ez + 0.15), (0.03, 0.12, 0.02), 0.0, "leather_black")         # handles
        g.box((ex + k, ey - 0.27, ez + 0.03), (0.07, 0.07, 0.06), 0.0, "ceramic_white")         # a cup under each
    g.box((ex, ey - 0.25, ez + 0.01), (0.66, 0.12, 0.02), 0.0, "steel")                         # drip tray
    for k in range(4):
        g.box((ex - 0.24 + k * 0.16, ey + 0.05, ez + 0.48), (0.08, 0.08, 0.07), 0.0, "ceramic_white")
    g.box((ex + 0.5, ey, ez + 0.14), (0.16, 0.18, 0.28), 0.0, "leather_black")                 # grinder
    g.box((ex + 0.5, ey, ez + 0.34), (0.12, 0.12, 0.14), 0.0, "plastic_blue")
    # chalkboard menus in oak frames over the back shelves, as at Bea's (B1361)
    yb = hd - WT - 0.03
    for x in (-hw * 0.55, hw * 0.55):
        m.box("t_wood_old", (x, yb, fl + 2.45), (1.5, 0.04, 0.62))
        m.box("g_black", (x, yb - 0.025, fl + 2.45), (1.38, 0.02, 0.5))
        for r in range(4):
            m.box("t_white", (x - 0.25 + (r % 2) * 0.1, yb - 0.04, fl + 2.6 - r * 0.1), (0.7 - (r % 2) * 0.2, 0.005, 0.025))


shop_goods.THEMES["cafe"] = _city_cafe


# ------------------------------------------------------------------ the city diner (B1186)
# Leo's had the town café tables and chairs with a rug down the middle. A city diner has red leather booths: a
# table with a chrome edge between two high-backed benches at every spot, and chrome stools along the counter.
_town_diner = shop_goods.THEMES["diner"]


def booth(m, g, x, y, fl, k):
    m.box("t_iron", (x, y, fl + 0.36), (0.1, 0.1, 0.72))                               # table pedestal
    m.cyl("t_iron", (x, y, fl), 0.24, 0.03, sides=12)
    m.box("t_white", (x, y, fl + 0.745), (0.72, 1.1, 0.03))                            # top
    m.box("t_iron", (x, y, fl + 0.725), (0.74, 1.12, 0.012))                           # chrome edge
    for sx in (-1, 1):
        bx = x + sx * 0.72
        # B2456: padded leather with stitched channels (the benches were plain red slabs with black caps)
        m.box("g_black", (bx + sx * 0.02, y, fl + 0.04), (0.42, 1.14, 0.08))           # toe
        m.box("t_wood_old", (bx, y, fl + 0.22), (0.5, 1.2, 0.28))                      # bench base
        seats_along(bx - sx * 0.04, y - 0.4, bx - sx * 0.04, y + 0.4, fl + 0.5, -sx, 0.0, 0.45, 0.5, each=0.6)   # B1444
        pad = _ns["_padding"]
        for e in (-0.3, 0.3):
            pad(m, "t_oxblood", (bx - sx * 0.02, y + e, fl + 0.43), (0.5, 0.596, 0.14))                      # two seat cushions
        m.box("t_wood_old", (bx + sx * 0.235, y, fl + 0.75), (0.05, 1.2, 0.8))                               # the back's wooden shell
        m.box("t_wood", (bx + sx * 0.262, y, fl + 0.74), (0.012, 1.02, 0.6))                                 # with a panel on its outside
        slot, cols_ = m.slot("t_oxblood"), []                                                                 # upright channels: one scalloped sheet
        for k_ in range(8 * 4 + 1):
            fx = bx + sx * (0.165 - 0.045 * abs(math.sin(math.pi * k_ / 4)) ** 0.6)
            cols_.append([m.bm.verts.new((fx, y - 0.598 + 1.196 * k_ / 32, fl + z_)) for z_ in (0.46, 1.19)])
        for a_, b_ in zip(cols_, cols_[1:]):
            q = (a_[0], a_[1], b_[1], b_[0])
            f = m.bm.faces.new(q if sx > 0 else q[::-1])
            f.material_index, f.smooth = slot, True
            f.normal_update()
            m.faced[f] = Vector((-sx, 0, 0))                                                                  # one-sided, facing the table
        pad(m, "t_oxblood", (bx + sx * 0.2, y, fl + 1.2), (0.17, 1.22, 0.11))                                # a padded roll along the top
        for e in (-1, 1):
            m.box("t_wood_old", (bx + sx * 0.2, y + e * 0.606, fl + 0.65), (0.13, 0.02, 1.1))                # end boards
        for dy in (-0.25, 0.25):
            g.put("plate", x + sx * 0.2, y + dy, fl + 0.76, 0.0)
    g.put(("buns", "cake", "bowl")[k % 3], x - 0.2, y + 0.25, fl + 0.78, k)
    g.put("jug", x, y - 0.4, fl + 0.76, 0.0, s=0.7)


def _city_diner(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "diner":
        return _town_diner(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    S.LAYOUT["islands"] = []                                             # the town tables go; walls, corners, counter stay
    _town_diner(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    for i, c in enumerate(isl):
        booth(m, g, c.x, c.y, fl, i)
        cols.append((c.x, c.y, fl + 0.38, 0.74, 1.12, 0.76))                       # the table
        for sx in (-1, 1):                                                          # B1444: bench and back, room to sit
            cols.append((c.x + sx * 0.72, c.y, fl + 0.25, 0.5, 1.2, 0.5))
            cols.append((c.x + sx * 0.92, c.y, fl + 0.61, 0.16, 1.22, 1.22))
    y = max(c.y for c in isl) + 1.55                                     # stools along the counter
    for k in range(-3, 4):
        x = k * 0.75
        m.cyl("t_iron", (x, y, fl), 0.2, 0.025, sides=12)
        m.cyl("t_iron", (x, y, fl), 0.035, 0.68, sides=8)
        m.cyl("t_steel", (x, y, fl + 0.665), 0.185, 0.03, sides=24)
        m.cyl("t_oxblood", (x, y, fl + 0.69), 0.19, 0.05, sides=24)
        m.cyl("t_oxblood", (x, y, fl + 0.74), 0.19, 0.02, sides=24, r1=0.165)
        seat_at(x, y, fl + 0.76, 0.0, 1.0, 0.38, 0.38, 0.76, False)              # facing the counter (B1908)
        cols.append((x, y, fl + 0.38, 0.38, 0.38, 0.76))


shop_goods.THEMES["diner"] = _city_diner
# ------------------------------------------------------------------ the city vet clinic (B1185)
# Vera's had the town layout: plain tables of tins and a plaid rug on a checkered floor. A city vet clinic is a
# pharmacy and a clinic: white steel shelving bays of medicines, stainless exam tables with a stool, and a waiting
# row of benches by the windows, on a pale floor under sage walls.
_town_vet = shop_goods.THEMES["vet"]


def stock_shelf(g, picks, x0, x1, y, z, face, hmax):
    """Fill one shelf from x0 to x1 at y with goods facing -y (face -1) or +y (face 1)."""
    u = Vector((1, 0, 0))
    rz = 0.0 if face < 0 else math.pi
    t = x0
    k = 0
    while t < x1 - 0.12:
        w = picks[k % len(picks)](g, Vector((t, y, z)), rz, Vector((0, face, 0)), hmax, u)
        t += (w or 0.1) + 0.02
        k += 1


def _city_vet(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "vet":
        return _town_vet(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    S.LAYOUT["islands"] = []                                             # the town tables go; walls, corners, counter stay
    _town_vet(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    y0 = min(c.y for c in isl)
    picks = [S.tins("tins_vet", 5), S.ph("spray", 3), S.tins("tins_vet", 4, 0.24, 0.045, True), S.ph("medtape", 4), S.jars("jars_treat", 3),
             S.ph("bleach", 2), S.tins("tins_vet", 5)]
    for i, c in enumerate(isl):
        if abs(c.y - y0) < 0.3:                                          # the waiting row: benches facing the counter
            for dx in (-0.55, 0.55):
                m.box("t_wood_old", (c.x + dx, c.y, fl + 0.45), (0.95, 0.42, 0.05))
                m.box("t_wood_old", (c.x + dx, c.y - 0.2, fl + 0.72), (0.95, 0.04, 0.4))
            for dx in (-1.0, 0.0, 1.0):
                m.box("t_iron", (c.x + dx * 1.0, c.y, fl + 0.22), (0.04, 0.38, 0.44))
            cols.append((c.x, c.y, fl + 0.45, 2.1, 0.5, 0.9))
        elif (i + i // 2) % 2 == 0:                                      # a white steel shelving bay of medicines
            for sx in (-1, 1):
                for sy in (-1, 1):
                    m.box("t_white", (c.x + sx * 0.66, c.y + sy * 0.28, fl + 0.8), (0.04, 0.04, 1.6))
            m.box("t_white", (c.x, c.y, fl + 0.8), (1.32, 0.02, 1.6))                   # the back panel
            for z in (0.1, 0.55, 1.0, 1.45):
                m.box("t_white", (c.x, c.y, fl + z), (1.32, 0.6, 0.025))
                for face in (-1, 1):
                    stock_shelf(g, picks, c.x - 0.62, c.x + 0.62, c.y + face * 0.15, fl + z + 0.013, face, 0.4)
            cols.append((c.x, c.y, fl + 0.8, 1.36, 0.62, 1.6))
        else:                                                            # a stainless exam table and a stool
            m.box("t_iron", (c.x, c.y, fl + 0.4), (0.12, 0.5, 0.8))                     # pedestal
            m.box("t_iron", (c.x, c.y, fl + 0.03), (0.9, 0.6, 0.06))                     # foot
            m.box("t_white", (c.x, c.y, fl + 0.82), (1.4, 0.7, 0.04))                    # top
            m.box("t_iron", (c.x, c.y, fl + 0.79), (1.42, 0.72, 0.02))
            g.put("medbox", c.x - 0.4, c.y, fl + 0.84, 0.3)
            m.cyl("t_iron", (c.x + 0.95, c.y - 0.2, fl), 0.03, 0.55, sides=8)          # stool
            m.cyl("g_leather", (c.x + 0.95, c.y - 0.2, fl + 0.55), 0.18, 0.06, sides=14)
            seat_at(c.x + 0.95, c.y - 0.2, fl + 0.61, -1.0, 0.0, 0.36, 0.36, 0.61, False)                # B1908
            cols.append((c.x, c.y, fl + 0.45, 1.45, 0.75, 0.9))


shop_goods.THEMES["vet"] = _city_vet


# ------------------------------------------------------------------ the city clothing store (B1184)
# Nora's had the town layout: plain tables of folded stacks and a rug on a checkered floor. A city clothing store
# hangs its stock: double chrome rails of shirts, coats and jeans across the floor between low display tables,
# and dress forms on round plinths in the front row by the windows, on a pale stone floor.
_town_clothing = shop_goods.THEMES["clothing"]
FABRICS = ["plaid_red", "plaid_blue", "plaid_green", "denim", "knit_cream", "canvas_tan", "knit_gray"]


def dress_form(m, x, y, z, dress, yaw=0.0, skirt=True, g=None, cloth=None):
    """A shop dress form: a round base and stand, hips, a nipped waist, chest and shoulders in the clothes' color,
    a neck and an egg head (as B1036's mannequin in build_landmarks.py, without arms).
    B1371: with the goods mesh g and a fabric cell, the body is one smooth-shaded turned profile in that fabric."""
    m.cyl("t_iron", (x, y, z), 0.2, 0.03, sides=24)
    m.cyl("g_gold", (x, y, z + 0.03), 0.018, 0.75 if skirt else 0.1, sides=8)
    if g is not None and cloth is not None:
        if skirt:
            prof = [(0.0, 0.4), (0.31, 0.41), (0.3, 0.46), (0.27, 0.62), (0.22, 0.8), (0.17, 0.96), (0.15, 1.04),
                    (0.14, 1.1), (0.16, 1.2), (0.185, 1.3), (0.19, 1.38), (0.17, 1.45), (0.1, 1.49), (0.05, 1.5)]
            g.lathe((x, y, z), prof, cloth, sides=64)
        else:
            for e in (-0.09, 0.09):
                g.lathe((x + math.cos(yaw) * e, y + math.sin(yaw) * e, z + 0.08),
                        [(0.0, 0.0), (0.075, 0.0), (0.08, 0.5), (0.095, 0.95), (0.0, 0.97)], cloth, sides=32)
            prof = [(0.0, 1.0), (0.17, 1.0), (0.15, 1.06), (0.14, 1.1), (0.16, 1.2), (0.185, 1.3), (0.19, 1.38),
                    (0.17, 1.45), (0.1, 1.49), (0.05, 1.5)]
            g.lathe((x, y, z), prof, cloth, sides=64)
        g.lathe((x, y, z + 1.5), [(0.045, 0.0), (0.045, 0.1), (0.06, 0.1), (0.085, 0.15), (0.09, 0.21), (0.075, 0.27),
                                  (0.04, 0.31), (0.0, 0.32)], "ceramic_white", sides=40)
        return
    if skirt:
        # B1366: a flared skirt in four bands, round enough not to look cut from facets
        for z0, h, r0, r1 in ((0.42, 0.08, 0.31, 0.3), (0.5, 0.18, 0.3, 0.26), (0.68, 0.18, 0.26, 0.21), (0.86, 0.14, 0.21, 0.17)):
            m.cyl(dress, (x, y, z + z0), r0, h, sides=32, r1=r1)
        m.cyl("t_trim", (x, y, z + 0.415), 0.315, 0.012, sides=32)                  # hem
    else:
        for e in (-0.09, 0.09):
            m.cyl(dress, (x + math.cos(yaw) * e, y + math.sin(yaw) * e, z + 0.08), 0.075, 0.95, sides=8, r1=0.09)
    m.cyl(dress, (x, y, z + 1.0), 0.17, 0.12, sides=28, r1=0.14)
    m.cyl(dress, (x, y, z + 1.12), 0.14, 0.2, sides=28, r1=0.18)
    m.cyl(dress, (x, y, z + 1.32), 0.18, 0.12, sides=28, r1=0.19)
    m.cyl(dress, (x, y, z + 1.44), 0.19, 0.06, sides=28, r1=0.12)               # B1366: rounded shoulders, not a box
    m.cyl("t_trim", (x, y, z + 1.5), 0.045, 0.1, sides=16)
    for z0, h, r0, r1 in ((1.6, 0.05, 0.06, 0.08), (1.65, 0.07, 0.08, 0.09), (1.72, 0.06, 0.09, 0.07), (1.78, 0.04, 0.07, 0.03)):
        m.cyl("t_trim", (x, y, z + z0), r0, h, sides=20, r1=r1)                 # B1366: a rounder egg head


def _city_clothing(g, rows, hw, hd, fl, cols, H, WT, CEIL):
    m = CUR.get("m")
    if m is None or CUR.get("theme") != "clothing":
        return _town_clothing(g, rows, hw, hd, fl, cols, H, WT, CEIL)
    S = shop_goods
    isl = S._islands(hw, fl)
    y0 = min(c.y for c in isl)
    front = [c for c in isl if abs(c.y - y0) < 0.3]
    back = [c for c in isl if c not in front]
    racks = [c for i, c in enumerate(back) if (i + i // 2) % 2 == 0]
    S.LAYOUT["islands"] = [(c.x, c.y) for c in back if c not in racks]
    _town_clothing(g, rows, hw, hd, fl, cols, H, WT, CEIL)              # wall rails, shelves, tables, counter
    dresses = ("t_red", "t_blue", "t_green", "g_leather")
    for i, c in enumerate(front):                                        # dress forms in the windows
        m.cyl("t_wood_old", (c.x, c.y, fl), 0.62, 0.14, sides=24)
        m.cyl("g_gold", (c.x, c.y, fl + 0.14), 0.625, 0.01, sides=24)
        for k, dx in enumerate((-0.27, 0.27)):
            dress_form(m, c.x + dx, c.y, fl + 0.15, dresses[(i + k) % 4], skirt=(i + k) % 2 == 0,
                       g=g, cloth=("wool_red", "wool_navy", "plaid_green", "leather")[(i + k) % 4])
        cols.append((c.x, c.y, fl + 0.9, 1.24, 1.24, 1.8))
    for i, c in enumerate(racks):                                        # double chrome rails
        for k, dy in enumerate((-0.22, 0.22)):
            if (i + k) % 3 == 2:
                S.rail(g, c.x - 0.7, c.y + dy, c.x + 0.7, c.y + dy, fl + 1.2, ["denim", "denim", "canvas_tan", "knit_gray"], ["jeans"])
            else:
                S.rail(g, c.x - 0.7, c.y + dy, c.x + 0.7, c.y + dy, fl + 1.65, FABRICS, (["shirt"], ["coat", "shirt"])[(i + k) % 2])
        cols.append((c.x, c.y, fl + 0.85, 1.5, 0.9, 1.7))
    # Build 3729 (world-shop-inside-nora, 83%): the town layout dresses only 4 m of each side wall, so in the 20 m deep
    # city store most of both walls stood bare. Rails of coats, shirts and jeans run along the rest of them, under a
    # shelf of shoe boxes, with a tall mirror between the runs.
    x_in = hw - WT
    for sgn in (-1, 1):
        x = sgn * (x_in - 0.35)
        runs = [(a, b) for a, b in ((-hd + 3.2, -3.0), (2.2, hd - 4.4)) if b - a > 1.5]
        for ri, (a, b) in enumerate(runs):
            mid = (a + b) / 2
            for hi, (u, v) in enumerate(((a, mid - 0.6), (mid + 0.6, b))):
                kind = (ri + hi + (sgn > 0)) % 3
                if kind == 2:
                    S.rail(g, x, u, x, v, fl + 1.2, ["denim", "denim", "canvas_tan", "knit_gray"], ["jeans"])
                else:
                    S.rail(g, x, u, x, v, fl + (1.75, 1.6)[kind], FABRICS, (["coat", "shirt"], ["shirt"])[kind])
                m.box("t_wood", (sgn * (x_in - 0.17), (u + v) / 2, fl + 2.1), (0.34, v - u, 0.03))        # shelf over the rail
                k = 0
                yb = u + 0.25
                while yb < v - 0.2:                                                                       # shoe boxes on it
                    hb = (0.11, 0.22, 0.11, 0.33)[k % 4]
                    m.box(("g_cream", "g_tan", "t_white", "g_leather")[(k + ri) % 4], (sgn * (x_in - 0.18), yb, fl + 2.115 + hb / 2), (0.3, 0.19, hb))
                    yb += 0.21 + (0.16 if k % 5 == 4 else 0.0)
                    k += 1
            m.box("t_wood_old", (sgn * (x_in - 0.03), mid, fl + 1.1), (0.05, 0.86, 1.9))                    # mirror frame
            m.box("t_steel", (sgn * (x_in - 0.06), mid, fl + 1.1), (0.012, 0.74, 1.78))                     # the glass
            cols.append((x, mid, fl + 1.0, 0.6, b - a, 2.0))


shop_goods.THEMES["clothing"] = _city_clothing


def main():
    GOODS_SRC = sys.argv[sys.argv.index("--") + 1:][3]
    bpy.ops.wm.read_factory_settings(use_empty=True)
    _ns["GOODS"] = shop_goods.Library(GOODS_SRC, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(_ns["ART"]))), "Ranch", "Art"), TEX)
    if "--atlas" in sys.argv:          # B1961: write the goods atlas too (build_town_art.py does on a full shop rebuild)
        _ns["GOODS"].atlas.save(TEX)
    _ns["SHOP_ROOMS"].clear()
    boxes = []
    for first, (idx, seed, theme, w, d, n, wall, facade, accent, extra) in CITY.items():
        if WANT and first not in WANT:
            continue
        W, D = HOTEL_SHELL if first == "Hotel" else (w, d)
        CUR.clear()
        CUR.update(theme=theme, floors=n, facade=facade, extra=extra, W=W, D=D, seed=seed, first=first)
        lay = {}
        if theme != "hotel":
            lay = {"islands": grid(theme, w, d, theme == "grocery"), "isl_fixed": True}
            if theme == "clothing":                     # B1184: pale stone floor, gray walls, no rug
                lay.update(floor="t_terrazzo", wall="t_wall_gray", rug=False)
            if theme == "diner":                        # B1186: keep the checkered floor, no rug
                lay.update(rug=False)
            if theme == "vet":                          # B1185: pale floor, sage walls, no rug
                lay.update(floor="t_terrazzo", wall="t_wall_sage", rug=False)
            if theme == "cafe":                         # B1187: a tiled floor, no rug
                lay.update(floor="t_floor_check", rug=False)
            if theme == "grocery":                      # B1187: no rug down the supermarket aisle; B1360: pale vinyl floor
                lay.update(rug=False, floor="t_terrazzo")
            if theme == "feed":                         # B1188: sealed concrete floor, no rug
                lay.update(floor="t_concrete_floor", rug=False)
            if theme == "gifts":                        # B1183: oak plank floor, rose walls, no rug
                lay.update(floor="t_wood_floor", wall="t_wall_rose", rug=False)
            if theme == "books":                        # B1182: oak plank floor, gray walls, no rug
                lay.update(floor="t_wood_floor", wall="t_wall_gray", rug=False)
            if theme == "farrier":                      # B1100: sealed concrete floor, gray walls, no rug
                lay.update(floor="t_concrete_floor", wall="t_plaster", rug=False)
            if theme == "tack":                         # B1098: dark plank floor, sage walls, no rug
                lay.update(floor="t_wood_floor", wall="t_wall_sage", rug=False)
            if theme == "bakery":                       # B1097: butter walls, no rug; B1361: warm oak floor
                lay.update(floor="t_wood_floor", wall="t_wall_butter", rug=False)
            if theme == "jewelry":                      # B1096: a pale stone floor, blue walls, a red runner (no plaid rug)
                lay.update(floor="t_wood_floor", wall="t_wall_blue", shade="g_gold", rug=False)   # B1364: dark oak floor
        city = {"front": front, "shell": shell, "aisles": aisles, "lay": lay, "lobby": lobby}
        clear()
        ob, cols = house("Shop_" + first, w, d, F0, WORN.get(wall, wall), "c_roof", True, accent, seed=seed, theme=theme, layout=idx, city=city)
        if theme != "hotel":                            # house() slid the store back, so its front stands where every shop's does
            for v in CUR["trim"].data.vertices:
                v.co.y += d / 2 - 5.0
        for part in shop_parts(ob) + [CUR["trim"]]:
            room_finish.lift_coplanar(part)                # B2463: no two surfaces in one plane, as in the landmarks
        export(shop_parts(ob) + [CUR["trim"]], "Shop_" + first)
        boxes.append({"m": "Shop_" + first, "b": [round(v, 3) for c in cols for v in (-c[0], c[2], -c[1], c[3], c[5], c[4])]})
        print("CITY SHOP", first, theme, w, "x", d, "storeys", n + 1, "shell", W, "x", D)
    cpath = os.path.join(DATA, "colliders.json")
    built = {e["m"] for e in boxes}
    old = json.load(open(cpath)).get("models", []) if os.path.exists(cpath) else []
    keep = [e for e in old if e["m"] not in built]
    json.dump({"models": keep + boxes}, open(cpath, "w"))
    rpath = os.path.join(DATA, "shop_rooms.json")
    rooms = {e["m"]: e for e in _ns["SHOP_ROOMS"]}
    old = json.load(open(rpath)).get("shops", []) if os.path.exists(rpath) else []
    seen = set()
    out = []
    for e in old:                                       # keep the file's order; replace the rebuilt ones in place
        out.append(rooms.get(e["m"], e))
        seen.add(e["m"])
    out += [e for k, e in rooms.items() if k not in seen]
    json.dump({"shops": out}, open(rpath, "w"), indent=0)


main()
