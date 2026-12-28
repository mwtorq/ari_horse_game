"""Staff points behind the city landmarks' counters (B1418): ticket desks, box offices, reception and clerk desks.

Runs the world thread's landmark builders (Tools/world/build_landmarks.py) without exporting anything, records
every desk() it lays (a desk faces -y, the visitor side, so its clerk stands 0.55 m behind it, on +y), adds the
counters that are plain boxes (EXTRA below, read off the builders), and writes Assets/People/Data/landmark_staff.json
in each model's Unity local coordinates: Blender (x, y, z) -> Unity (-x, z, -y). CastPlacer puts a background
person at each point of every placed landmark, on duty in the landmark's opening hours (Economy.ShopHours).

Run from unity/:  python3 -I Tools/people/landmark_staff.py
(needs pip bpy, like the world builders; writes only the JSON, models are not touched)
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
UNITY = os.path.normpath(os.path.join(HERE, "..", ".."))
WORLD = os.path.join(UNITY, "Tools", "world")
OUT = os.path.join(UNITY, "Assets", "People", "Data", "landmark_staff.json")

# A clerk never stands inside a counter, a wall or a shelf (B1433, B1434): they stand on open floor behind or beside
# it, and Assets/People/Editor/PlacementCheck.cs checks every one in the built scene.
# Counters built as plain boxes (or a drum), not desk(): the source text of the builder line that lays the counter
# -> where its clerks stand, as (dx, dy) from the counter's centre in Blender coordinates, and which way they face
# (degrees about +z from -y: 0 faces -y, 90 faces +x, -90 faces -x, 180 faces +y). "sy": dy and the facing follow
# the side of the room the counter is on (stalls on both sides of an aisle); "sx" the same across x. A clerk "in" a
# narrow counter stands in its footprint: the counter hides the legs, as at a ticket window.
EXTRA = {
    'm.box("t_wood", (0, cy, F + 0.55), (22.0, 0.8, 1.1))': ([(-8.8, 0.95), (0.0, 0.95), (8.8, 0.95)], 0, None),   # post office windows
    'm.box("t_wood_old", (0, cy, F + 0.58), (19.0, 0.9, 1.15))': ([(-7.5, 1.0), (-1.5, 1.0), (4.5, 1.0)], 0, None),  # bank tellers
    '# souvenir shop counter and shelves': ([(1.1, 0.0)], -90, None),                                   # TV Tower
    'm.box("t_wood", (x1 - 3.0, (y0 + y1) / 2, z + 0.55)': ([(1.0, 0.0)], -90, None),                   # concert cloakroom
    '# snack bar on the right wall': ([(0.0, 2.45)], -90, None),         # at its end (the wall is right behind it)                                         # Sports Center
    'm.box("t_red", (0, cy, 0.5), (5.0, 0.8, 1.0))': ([(0.0, 0.95)], 0, None),                          # cinema candy counter
    '# skate counter': ([(0.0, 0.9)], 0, None),                                                         # ice rink
    '# snack bar counter': ([(-2.0, 0.95), (2.0, 0.95)], 0, None),                                      # city pool
    '# the ticket shelf and a till': ([(0.0, -0.7)], 180, None, -0.72),      # on the hut floor, not the shelf                                        # carousel hut
    'm.box("t_wood_old", (CX, TY, 0.55), (CW, 1.4, 1.1))': ([(-3.4, 0.9), (1.1, 0.9)], 0, None),      # station ticket office (B1433)
    '# newsstand': ([(0.0, -0.8)], 180, None),                                                          # station newsstand
    '# counter drum': ([(0.0, 1.35)], 180, None),                     # beside the drum, not in it                                                          # station information
    'm.box("t_white", (x1 - 0.6, -3.5, 0.55)': ([(0.0, 2.45)], -90, None),   # at its end (shelves right behind it)                              # hospital pharmacy
    '# till counter': ([(0.85, 0.0)], -90, "sx"),                                                         # mall shops
    '# upper till': ([(0.62, 0.0)], -90, "sx"),                                                           # mall upper shops (B1568)
    '# food counter': ([(0.0, 0.9)], 0, None),                                                            # mall food court
    'm.box("t_wood", (3.5, cy_, 0.55)': ([(1.32, 0.0)], -90, None),                                     # mall kiosk carts
    '# cloakroom counter': ([(1.0, 0.0)], -90, None),                                                   # opera cloakroom
    'm.box("t_wood", (8.0, y1 - 1.75, 0.55)': ([(-2.0, 0.95), (2.0, 0.95)], 0, None),                   # bus depot tickets: behind two windows
    '# coffee kiosk': ([(0.0, 1.05)], 0, None),                                                         # bus depot coffee: behind it, facing the hall
    'm.box("t_wood", (8.5, y1 - 1.0, 0.55)': ([(-3.45, 0.0)], 0, None),                                   # arena stables cafe
    'm.box("t_wood", (2.0, y1 - 1.0, 0.6 + 0.55)': ([(-3.45, 0.0)], 0, None),                            # park pavilion cafe
    'm.box("t_wood", (x, y, 0.5), (5, 2.2, 1.0))': ([(0.75, 1.4)], 0, "sy"),                            # market hall stalls
    'm.box("t_wood", (23.0, 0.0, 0.55)': ([(0.9, 0.0)], -90, None),                                     # market hall cafe
    'm.box("t_wood", (3.0, y1 - 1.2, F + 0.55), (7.0, 0.7, 1.1))': ([(-3.95, 0.45), (3.85, 0.45)], 0, None),  # tavern bar: at its two ends (the back bar leaves no room behind it)
    'm.box("t_wood", (xm, y1 - 1.6, 0.55), (xb - xa - 1.5, 0.8, 1.1))': ([(0.0, 0.75)], 0, None),       # tower lobby cafes
    'm.box("t_wood", (xb - 1.6, (y0 + y1) / 2, 0.55)': ([(0.75, -1.5), (0.75, 1.5)], -90, "sx"),       # hotel lobby bar
    # build_horse_market.py: the sale office and the coffee counter inside the front doors (the hall is on +y), and
    # the auctioneer standing in the raised box behind the ring, 1.2 m up, facing the ring
    'm.box("t_wood", (x0 + 4.0, y0 + 2.4, 0.55), (5.0, 0.8, 1.1))': ([(0.0, -0.95)], 180, None),
    'm.box("t_wood_old", (x1 - 4.0, y0 + 2.4, 0.55), (5.0, 0.8, 1.1))': ([(0.0, -0.95)], 180, None),
    'm.box("t_wood_old", (rcx, ay, 0.6), (5.0, 2.2, 1.2))': ([(0.0, 0.2)], 0, None, 1.2),
}
# Fixed points (Blender x, y, floor z, facing) where the counter has no builder line to key on: the zoo gate's two
# ticket booths, hollowed out with a street window by the interiors work (PR 920).
FIXED = {"LM_TVTower": [(0.0, 8.35, 1.14, 0.0)],                                # B1738: the anchor behind the news desk
         "LM_Zoo": [(-11.0, -61.2, 0.39, 0.0), (11.0, -61.2, 0.39, 0.0)],
         # B1718: two behind the desk of the Pet Adoption Center (pet_center.py)
         "LM_PetCenter": [(-1.2, 3.55, 0.02, 0.0), (1.2, 3.55, 0.02, 0.0)],
         # B1373: the Grand Hotel's reception desk (build_city_shops.lobby, desk at y 2.55): the hotel's front has no
         # owner's name, so CastPlacer's shopkeeper pass skips it; two clerks stand behind the desk
         "Shop_Hotel": [(-0.9, 3.4, 0.19, 0.0), (0.9, 3.4, 0.19, 0.0)],
         # B1685: the keeper behind the counter of Ridge Vineyard's farm shop (vineyard_art.tasting)
         "RidgeTasting": [(1.0, 2.6, 0.21, 0.0)],
         # B1512: a keeper behind the counter of each of the Lantern District's eight shops, facing the lane
         "LmLanternGate": [(sx * 14.3, y, 0.16, -90.0 if sx > 0 else 90.0) for sx in (-1, 1) for y in (-20.0, -10.0, 10.0, 20.0)],
         # B1490: three clerks behind the courthouse's office counter and four officers at the squad room desks
         "LmCourthouse": [(-16.0, 7.0, 2.0, 0.0), (-12.5, 7.0, 2.0, 0.0), (-9.0, 7.0, 2.0, 0.0)],
         "LmPolice": [(-15.0, 7.0, 0.0, 0.0), (-10.0, 7.0, 0.0, 0.0), (-15.0, 10.5, 0.0, 0.0), (-10.0, 10.5, 0.0, 0.0)]}
# the other world scripts whose landmarks are walked through: file -> the line its own build is started from
MORE = {"build_horse_market.py": '\nL["main"]()'}

DESKS = []


def main():
    src = open(os.path.join(WORLD, "build_landmarks.py")).read()
    src = src[:src.rindex("\nmain()")]
    sys.argv = [sys.argv[0], "--", "/tmp/ph", os.path.join(UNITY, "Assets", "World", "Data"), "/tmp/landmark_staff_art"]
    ns = {"__file__": os.path.join(WORLD, "build_landmarks.py"), "__name__": "build_landmarks"}
    exec(compile(src, "build_landmarks.py", "exec"), ns)
    real_desk = ns["desk"]
    cur = {"m": None}

    def desk(m, x, y, z, w=4.0, d=0.8, h=1.1, **kw):
        DESKS.append((cur["m"], x, y + d / 2 + 0.55, z, 0.0, w))
        return real_desk(m, x, y, z, w=w, d=d, h=h, **kw)

    ns["desk"] = desk
    real_show = ns["showcase"]

    def showcase(m, x, y, z, w=2.6, d=0.8, **kw):          # shop counter cases: a clerk behind each
        DESKS.append((cur["m"], x, y + d / 2 + 0.55, z, 0.0, w))
        return real_show(m, x, y, z, w=w, d=d, **kw)

    ns["showcase"] = showcase
    lines = {"build_landmarks.py": src.split("\n")}
    found = {k: 0 for k in EXTRA}

    def spec_at(frame):
        fl = lines.get(frame.f_back.f_code.co_filename)
        text = fl[frame.f_back.f_lineno - 1] if fl else ""
        for k in EXTRA:
            if k in text:
                return k
        return None

    def clerks(key, cx, cy, z):
        found[key] += 1
        pts, face, mode = EXTRA[key][:3]
        z += EXTRA[key][3] if len(EXTRA[key]) > 3 else 0.0
        for dx, dy in pts:
            f = face
            if mode == "sy":
                dy, f = (dy, 0) if cy > 0 else (-dy, 180)
            elif mode == "sx":
                dx, f = (dx, -90) if cx > 0 else (-dx, 90)
            DESKS.append((cur["m"], cx + dx, cy + dy, z, f, 0.0))
    out = {}
    builds = [ns]
    for fname, cut in MORE.items():
        s2 = open(os.path.join(WORLD, fname)).read()
        s2 = s2[:s2.index(cut)]
        lines[fname] = s2.split("\n")
        n2 = {"__file__": os.path.join(WORLD, fname), "__name__": fname[:-3]}
        exec(compile(s2, fname, "exec"), n2)
        builds.append(n2["L"])

    def hook(m):
        """Watches m.box and m.cyl for the counters in EXTRA."""
        box, cyl = m.box, m.cyl

        def box_(mat, c, sz, rot=(0, 0, 0)):
            k = spec_at(sys._getframe())
            if k:
                clerks(k, c[0], c[1], c[2] - sz[2] / 2)
            return box(mat, c, sz, rot)

        def cyl_(mat, c, *a, **kw):
            k = spec_at(sys._getframe())
            if k:
                clerks(k, c[0], c[1], 0.0)
            return cyl(mat, c, *a, **kw)

        m.box, m.cyl = box_, cyl_

    for b in builds:
        quick = b["quick_mesh"]

        def quick_mesh(m, quick=quick):                  # it replaces m.box and m.cyl, so watch the new ones (B1568)
            quick(m)
            hook(m)

        b["quick_mesh"] = quick_mesh
        for name, (title, f) in b["LANDMARKS"].items():
            ns["clear"]()
            cur["m"] = name
            m = ns["Mesh"](name)
            hook(m)
            try:
                f(m)
            except Exception as e:                       # a builder that needs exported parts: its desks are kept
                print("SKIP", name, type(e).__name__, e)
    for name, pts in FIXED.items():
        out.setdefault(name, []).extend(pts)
    for k, n in found.items():
        if n == 0:
            print("NOT FOUND", k)
    for name, x, y, z, face, w in DESKS:
        # one clerk per desk, two at a long one (over 4.5 m)
        xs = [x] if w <= 4.5 else [x - w / 4, x + w / 4]
        for xx in xs:
            out.setdefault(name, []).append((xx, y, z, face))
    staff = []
    for name in sorted(out):
        for x, y, z, face in out[name]:
            # Blender -> Unity local; Blender "faces -y" is Unity +z, so the local yaw is -face.
            face = {"LM_Carousel": 0}.get(name, face)    # B1816: tickets are sold out of the booth's front door, not at its back wall
            staff.append({"m": name, "x": round(-x, 2), "y": round(z, 2), "z": round(-y, 2), "yaw": round(-face, 1)})
    json.dump({"note": "Clerks behind landmark counters, Unity local to the landmark model (Tools/people/landmark_staff.py).",
               "staff": staff}, open(OUT, "w"), indent=1)
    print("STAFF", len(staff), "points in", len(out), "landmarks:", ", ".join(f"{k} {len(v)}" for k, v in sorted(out.items())))


main()
