"""The Pet Adoption Center (B1718, user, Dec 26, 2026: "add a Pet Adoption Center in the city"): model LM_PetCenter.

Loaded by build_landmarks.py, whose helpers it uses (install(globals()) registers the landmark). The pets themselves are
not in this model: build() also writes Assets/Pets/Resources/Pets/center.json, the pens and rooms (Unity local coordinates) where
Pets.PetCenter lets them walk about, so moving a pen here moves its pets too.

Plan (Blender, front = -y): a lobby with the adoption desk in the middle, the dog hall on +x with six runs along the outer
wall and a puppy pen, the cat room on -x with cat trees and a kitten pen, a check-up and bath room and the play kennel (B1742) at the back,
and a fenced exercise yard behind the building.
"""
import json, math, os

PENS = []                      # (kind, x0, x1, y0, y1, floor z) in Blender coordinates
DESK = []


def install(G):
    """Registers the landmark with build_landmarks.py's own tools (G = its globals)."""
    globals().update({k: v for k, v in G.items() if k not in globals()})
    landmark("LM_PetCenter", "Pet Adoption Center")(build)


def paw(m, mat, x, y, z, r, d=0.05):
    """A raised paw print on a front wall (facing -y): one big pad and four toes."""
    R = RX(90)
    m.cyl(mat, (x, y, z - 0.18 * r), 0.52 * r, d, sides=28, rot=R)
    for e in (-1, 1):
        m.cyl(mat, (x + e * 0.3 * r, y - 0.002, z - 0.36 * r), 0.3 * r, d, sides=20, rot=R)
    for dx, dz, s in ((-0.62, 0.28, 0.2), (-0.23, 0.62, 0.23), (0.23, 0.62, 0.23), (0.62, 0.28, 0.2)):
        m.cyl(mat, (x + dx * r, y, z + dz * r), s * r, d, sides=18, rot=R)


def bowl(m, x, y, z, mat="t_steel", fill="t_water", r=0.13):
    tube(m, mat, (x, y, z), (0, 0, 1), [(0, r), (0.02, r), (0.07, r * 0.86), (0.075, r * 0.78), (0.03, r * 0.7), (0.03, 0.001)], 22)
    m.cyl(fill, (x, y, z + 0.035), r * 0.74, 0.022, sides=20)


def pet_bed(m, x, y, z, r=0.42, rim="t_weave_blue", pad="g_cream"):
    """A round bolster bed with a soft cushion."""
    roll = [(0.095 + 0.095 * math.sin(a), r + 0.1 * math.cos(a)) for a in (2 * math.pi * k / 12 for k in range(13))]
    tube(m, rim, (x, y, z), (0, 0, 1), roll, 30)
    tube(m, pad, (x, y, z), (0, 0, 1), [(0.07, r), (0.1, r * 0.8), (0.108, r * 0.4), (0.108, 0.002)], 30)


def cat_tree(m, x, y, z, h=1.9, seed=0):
    """A climbing post: a carpeted foot, rope-wound posts, round decks, a little house and a hammock deck on top."""
    c = ("t_weave_green", "t_weave_blue", "t_weave_red")[seed % 3]
    m.box(c, (x, y, z + 0.04), (0.95, 0.75, 0.08))
    posts = ((-0.3, 0.15, h), (0.3, 0.15, h * 0.62), (0.0, -0.2, h * 0.36))
    for dx, dy, hh in posts:
        m.cyl("t_rope", (x + dx, y + dy, z + 0.08), 0.055, hh - 0.08, sides=14)
        m.cyl(c, (x + dx, y + dy, z + hh), 0.27, 0.05, sides=24)
        for q in range(20):                                               # a soft rolled lip round each deck
            a, b = 2 * math.pi * q / 20, 2 * math.pi * (q + 1) / 20
            rod(m, "g_cream", (x + dx + 0.26 * math.cos(a), y + dy + 0.26 * math.sin(a), z + hh + 0.06),
                (x + dx + 0.26 * math.cos(b), y + dy + 0.26 * math.sin(b), z + hh + 0.06), 0.03, sides=7)
    for sx, sy, wx, wy in ((-0.21, 0, 0.03, 0.4), (0.21, 0, 0.03, 0.4), (0, 0.2, 0.45, 0.03)):   # the cubby on the foot
        m.box(c, (x + 0.2 + sx, y + 0.1 + sy, z + 0.27), (wx, wy, 0.38))
    m.box(c, (x + 0.2, y + 0.1, z + 0.47), (0.47, 0.43, 0.04))
    rod(m, "t_rope", (x - 0.12, y + 0.0, z + h), (x - 0.12, y - 0.02, z + h - 0.4), 0.006, sides=6)   # a toy on a string
    ball(m, "t_red", x - 0.12, y - 0.02, z + h - 0.43, 0.035, sides=10)


def low_fence(m, x0, x1, y0, y1, z, h, posts="t_steel", rail="t_wood", step=0.09):
    """A low barred pen all round, with a wooden top rail to lean on."""
    for (ax, ay), (bx, by) in (((x0, y0), (x1, y0)), ((x1, y0), (x1, y1)), ((x1, y1), (x0, y1)), ((x0, y1), (x0, y0))):
        L = math.hypot(bx - ax, by - ay)
        alongx = abs(bx - ax) > 0.1
        n = int(L / step)
        for k in range(1, n):
            m.cyl(posts, (ax + (bx - ax) * k / n, ay + (by - ay) * k / n, z + 0.05), 0.008, h - 0.07, sides=6)
        for zz, t, mat in ((0.05, 0.03, posts), (h, 0.055, rail)):
            m.box(mat, ((ax + bx) / 2, (ay + by) / 2, z + zz), (L, t, t) if alongx else (t, L, t))
        m.cyl(posts, (ax, ay, z), 0.025, h + 0.03, sides=10)


def dog_run(m, x0, x1, y0, y1, z, k):
    """One dog's run: a warm rubber floor, half-high side walls, a barred front with a gate (toward -x), a raised cot,
    bowls, a ball and a name plate."""
    m.box("t_wall_gray", ((x0 + x1) / 2, (y0 + y1) / 2, z + 0.008), (x1 - x0 - 0.02, y1 - y0 - 0.1, 0.016))
    if k:
        m.box("t_white", ((x0 + x1) / 2, y0, z + 0.65), (x1 - x0, 0.08, 1.3))
        m.box("t_steel", ((x0 + x1) / 2, y0, z + 1.315), (x1 - x0, 0.1, 0.03))
    a, b = y0 + 0.04, y1 - 0.04
    for zz in (0.06, 1.16):
        m.box("t_steel", (x0, (a + b) / 2, z + zz), (0.04, b - a, 0.04))
    n = int((b - a) / 0.1)
    for q in range(n + 1):
        yy = a + (b - a) * q / n
        m.cyl("t_steel", (x0, yy, z + 0.06), 0.009, 1.1, sides=6)
    g = (a + b) / 2
    for e in (-0.5, 0.5):                                                 # the gate's stiles and its latch
        m.box("t_steel", (x0, g + e, z + 0.6), (0.055, 0.05, 1.2))
    m.box("g_gold", (x0 - 0.04, g + 0.42, z + 0.95), (0.04, 0.14, 0.05))
    m.box("t_wood", (x0 - 0.02, y1 - 0.62, z + 1.0), (0.03, 0.56, 0.3))    # the card with the dog's story
    m.box("t_white", (x0 - 0.038, y1 - 0.62, z + 1.0), (0.01, 0.5, 0.24))
    for q in range(3):
        m.box("t_iron", (x0 - 0.045, y1 - 0.66, z + 1.07 - q * 0.06), (0.006, 0.34, 0.012))
    cx, cy = x1 - 0.62, y1 - 0.72                                         # the raised cot, in the back corner
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.cyl("t_steel", (cx + sx * 0.42, cy + sy * 0.52, z), 0.018, 0.17, sides=8)
    m.box(("t_weave_blue", "t_weave_green", "t_weave_red")[k % 3], (cx, cy, z + 0.165), (0.9, 1.12, 0.03))
    bowl(m, x1 - 0.35, y0 + 0.45, z + 0.016)
    bowl(m, x1 - 0.35, y0 + 0.85, z + 0.016, mat="t_blue", fill="g_leather")
    ball(m, ("t_red", "t_paint_yellow", "t_blue")[k % 3], x1 - 1.5, y0 + 0.3, z + 0.052, 0.036, sides=12)


def toy_bone(m, x, y, z, yaw, mat="g_cream"):
    c, s = math.cos(yaw), math.sin(yaw)
    rod(m, mat, (x - 0.07 * c, y - 0.07 * s, z + 0.025), (x + 0.07 * c, y + 0.07 * s, z + 0.025), 0.016, sides=8)
    for e in (-1, 1):
        for f in (-1, 1):
            ball(m, mat, x + e * 0.08 * c - f * 0.02 * s, y + e * 0.08 * s + f * 0.02 * c, z + 0.025, 0.024, sides=8)


def pen(kind, x0, x1, y0, y1, z=0.02):
    PENS.append((kind, x0, x1, y0, y1, z))


def build(m):
    del PENS[:]
    W, D, CY, HH = 36.0, 24.0, 3.0, 4.0
    yf = CY - D / 2
    x0, x1, y0, y1 = hall(m, "LM_PetCenter", W, D, 0.0, HH, [(0.0, 2.6, 2.9)], outer="t_brick", inner="t_plaster",
                          floor="t_plaster", ceil="t_ceiling", T=0.4, cy=CY, top=0.35, door_frame="t_white",
                          back=[(10.2, 1.8, 2.5)], lamps=[(0.0, -3.0, 3.3), (11.0, 3.0, 3.3), (-11.5, 3.0, 3.3), (0.0, 10.5, 3.3)])
    Z = 0.02
    tile_floor(m, x0, x1, y0, y1, Z, step=1.2, grout="g_cream")
    outside(m, W, D, CY, HH, yf)

    # ---- walls: a windowed wall each side of the lobby, so you see the dogs and cats as you walk in
    for sx, tint in ((-1, "t_wall_rose"), (1, "t_wall_sage")):
        X = sx * 6.0
        wall_y(m, tint, X, y0, 0.0, 0.0, HH, 0.2, [(-3.4, 2.4, 2.7)])
        wall_y(m, tint, X, 5.4, y1, 0.0, HH, 0.2)
        m.box(tint, (X, 2.7, 0.45), (0.2, 5.4, 0.9))
        m.box(tint, (X, 2.7, 3.4), (0.2, 5.4, 1.2))
        m.box("t_pane", (X, 2.7, 1.85), (0.03, 5.4, 1.9))
        for q in range(4):
            m.box("t_white", (X, q * 1.8, 1.85), (0.26, 0.08, 1.9))
        for zz in (0.92, 2.78):
            m.box("t_white", (X, 2.7, zz), (0.28, 5.5, 0.07))
        yy = -3.4                                                          # the words over each doorway
        m.box("t_wood", (X - sx * 0.12, yy, 3.12), (0.06, 2.7, 0.5))
        text(m, "DOGS" if sx > 0 else "CATS", X - sx * 0.17, yy, 3.12, 0.3, "t_white", depth=0.03, yaw=math.pi / 2 * (-sx) if sx > 0 else math.pi / 2)
    wall_x(m, "t_wall_sage", 6.4, -5.9, 5.9, 0.0, HH, 0.2, [(-3.1, 1.6, 2.5), (3.1, 1.6, 2.5)])
    wall_y(m, "t_wall_gray", 0.0, 6.5, y1, 0.0, HH, 0.2)
    lobby(m, y0, Z, HH)
    dog_hall(m, x1, y0, y1, Z, HH)
    cat_room(m, x0, y0, y1, Z, HH)
    back_rooms(m, y1, Z, HH)
    yard(m, CY + D / 2)
    write_pens()
    return 56.0, 56.0, HH + 6.0


def lobby(m, y0, Z, HH):
    runner(m, 0.0, -5.2, Z + 0.012, 2.2, 5.6, field="t_weave_green", border="t_wood_old", motif=False)
    m.box("t_wood", (0.0, 2.6, 0.52), (5.0, 0.75, 1.04))                  # the adoption desk
    for q in range(5):
        m.box("t_wall_sage", (-2.0 + q, 2.2, 0.52), (0.86, 0.04, 0.78))
    m.box("g_black", (0.0, 2.24, 0.06), (5.0, 0.04, 0.12))
    m.box("t_plaster", (0.0, 2.55, 1.07), (5.2, 0.95, 0.06))
    paw(m, "t_white", 0.0, 2.17, 0.55, 0.3, d=0.03)
    for sx in (-1.4, 1.5):
        m.box("g_black", (sx, 2.75, 1.4), (0.54, 0.035, 0.33))
        m.box("t_iron", (sx, 2.8, 1.17), (0.07, 0.05, 0.16))
        m.box("t_iron", (sx, 2.8, 1.105), (0.26, 0.18, 0.015))
        m.box("g_black", (sx, 2.45 + 0.08, 1.11), (0.42, 0.14, 0.02))
    m.box("g_leather", (0.1, 2.4, 1.12), (0.5, 0.34, 0.04), rot=(0, 0, 0.12))    # the adoption book, open
    m.box("t_white", (0.1, 2.4, 1.146), (0.46, 0.3, 0.015), rot=(0, 0, 0.12))
    tube(m, "g_clay", (-0.7, 2.5, 1.1), (0, 0, 1), [(0, 0.05), (0.1, 0.06)], 14)
    for q in range(3):
        rod(m, ("t_blue", "t_red", "g_gold")[q], (-0.7, 2.5, 1.12), (-0.7 + 0.03 * (q - 1), 2.5 + 0.02 * q, 1.32), 0.006, sides=6)
    DESK[:] = [(0.0, 2.2, Z)]
    # over the desk, on the back wall: the name, a paw, and pictures of pets that found homes
    m.box("t_wood", (0.0, 6.27, 2.55), (3.6, 0.06, 1.0))
    text(m, "FIND A FRIEND", 0.25, 6.22, 2.55, 0.34, "t_white", depth=0.03)
    paw(m, "t_white", -1.45, 6.22, 2.55, 0.2, d=0.03)
    for q in range(4):
        for r_ in range(2):
            xx, zz = -0.95 + q * 0.62, 1.22 + r_ * 0.52
            m.box("t_wood_old", (xx, 6.27, zz), (0.5, 0.04, 0.4))
            m.box(("t_wall_blue", "t_wall_rose", "g_cream", "t_wall_sage")[(q + r_) % 4], (xx, 6.245, zz), (0.42, 0.012, 0.32))
            paw(m, ("t_white", "g_leather")[(q + r_) % 2], xx, 6.24, zz, 0.1, d=0.012)
    # waiting: two sofas by the front windows, a low table, plants; pet goods on shelves by the walls
    for sx in (-1, 1):
        sofa(m, sx * 3.9, y0 + 0.62, Z, rot=math.pi, w=2.1, mat="t_weave_blue" if sx < 0 else "t_weave_green")
        plant(m, sx * 5.4, y0 + 0.55, Z, 0.9)
        plant(m, sx * 5.35, 5.7, Z, 1.0)
        goods_shelf(m, sx * 5.66, -0.95, Z, sx)
    ceiling_grid(m, -5.9, 5.9, y0, 6.3, HH, step=1.2, lights=4)


def goods_shelf(m, x, y, z, sx):
    """Pet food, bowls, collars and toys on a shelf unit against the lobby's side wall."""
    m.box("t_wood", (x + sx * 0.2, y, z + 0.9), (0.04, 1.5, 1.8))
    for e in (-1, 1):
        m.box("t_wood", (x, y + e * 0.75, z + 0.9), (0.44, 0.04, 1.8))
    for q in range(4):
        zz = 0.12 + q * 0.5
        m.box("t_wood", (x, y, z + zz), (0.44, 1.5, 0.04))
        for k in range(5):
            yy = y - 0.58 + k * 0.29
            if q == 0:                                                     # sacks of food
                m.box(("t_red", "t_blue", "g_tan")[k % 3], (x, yy, z + zz + 0.21), (0.3, 0.24, 0.38))
                m.box("g_cream", (x - sx * 0.153, yy, z + zz + 0.23), (0.006, 0.17, 0.16))
            elif q == 1:                                                   # tins
                for r_ in range(2):
                    m.cyl(("t_steel", "t_paint_yellow")[k % 2], (x - 0.08 + r_ * 0.16, yy, z + zz + 0.02), 0.06, 0.13, sides=14)
            elif q == 2:                                                   # bowls and balls
                if k % 2:
                    ball(m, ("t_red", "t_blue")[k // 2 % 2], x, yy, z + zz + 0.09, 0.07, sides=12)
                else:
                    bowl(m, x, yy, z + zz + 0.02, mat=("t_blue", "t_steel", "t_red")[k // 2], fill="g_black", r=0.11)
            else:                                                          # collars standing on edge
                annulus(m, ("t_red", "t_blue", "g_leather", "t_green", "g_gold")[k], x, yy, 0.075, 0.09, z + zz + 0.02, z + zz + 0.05, n=20)


def dog_hall(m, x1, y0, y1, Z, HH):
    xa, n = 13.7, 6
    step = (y1 - y0) / n
    for k in range(n):
        a, b = y0 + k * step, y0 + (k + 1) * step
        dog_run(m, xa, x1 - 0.05, a, b, Z, k)
        pen("dog", xa + 0.3, x1 - 1.35, a + 0.35, b - 0.35)
    m.box("t_steel", (13.2, (y0 + y1) / 2, Z + 0.012), (0.16, y1 - y0 - 0.6, 0.012))        # floor drain
    # the puppy pen, low enough to lean over
    px0, px1, py0, py1 = 7.9, 11.3, 1.2, 5.6
    m.box("t_wall_blue", ((px0 + px1) / 2, (py0 + py1) / 2, Z + 0.012), (px1 - px0, py1 - py0, 0.024))
    low_fence(m, px0, px1, py0, py1, Z, 0.62)
    pet_bed(m, px1 - 0.7, py1 - 0.7, Z + 0.024, 0.46, rim="t_weave_red")
    bowl(m, px0 + 0.35, py1 - 0.35, Z + 0.024)
    toy_bone(m, px0 + 0.5, py0 + 0.5, Z + 0.024, 0.6)
    ball(m, "t_paint_yellow", px1 - 0.5, py0 + 0.4, Z + 0.06, 0.035, sides=12)
    pen("puppy", px0 + 0.45, px1 - 0.45, py0 + 0.45, py1 - 1.25)
    m.box("t_wood", (9.6, py0 - 0.03, Z + 0.4), (1.3, 0.04, 0.26))
    text(m, "PUPPIES", 9.6, py0 - 0.06, Z + 0.4, 0.17, "t_white", depth=0.03)
    # leads on hooks, a sink and a cupboard along the lobby side
    m.box("t_wood", (6.15, 8.0, 1.65), (0.05, 1.8, 0.12))
    for k in range(6):
        yy = 7.25 + k * 0.3
        mat = ("t_red", "t_blue", "g_leather")[k % 3]
        m.box("t_steel", (6.2, yy, 1.62), (0.07, 0.03, 0.03))
        for e in (-1, 1):
            rod(m, mat, (6.23, yy, 1.62), (6.22, yy + e * 0.06, 0.9), 0.009, sides=6)
        rod(m, mat, (6.22, yy - 0.06, 0.9), (6.22, yy + 0.06, 0.9), 0.009, sides=6)
    m.box("t_white", (6.45, 11.3, 0.44), (0.65, 2.4, 0.88))
    m.box("t_steel", (6.45, 11.3, 0.9), (0.7, 2.45, 0.04))
    m.box("g_black", (6.45, 11.8, 0.925), (0.4, 0.6, 0.012))
    rod(m, "t_steel", (6.2, 11.8, 0.9), (6.2, 11.8, 1.2), 0.016, sides=10)
    rod(m, "t_steel", (6.2, 11.8, 1.2), (6.42, 11.8, 1.16), 0.014, sides=10)
    slab_bench(m, 9.6, -5.9, Z, 2.2)
    for yy in (-4.0, 3.4, 10.5):
        pendant(m, 10.0, yy, HH, drop=0.6, shade="t_steel")
    for k in range(3):
        for xx in (15.6, 9.6):
            m.box("lamp_panel", (xx, y0 + 4.0 + k * 7.6, HH - 0.02), (1.2, 2.4, 0.03))
    wainscot(m, x1 - 0.05, y0, y1, Z, "t_wall_blue")


def cat_room(m, x0, y0, y1, Z, HH):
    m.box("t_parquet", ((x0 - 6.1) / 2, (y0 + y1) / 2, Z + 0.012), (-6.1 - x0, y1 - y0, 0.012))
    rug(m, -11.6, -3.6, Z - 0.01, 4.2, 3.0, mat="t_weave_red", edge="g_cream")
    for k, (cx, cy, h) in enumerate(((-16.7, -6.4, 2.0), (-16.75, 1.2, 1.7), (-16.7, 8.2, 2.1), (-8.0, 13.6, 1.8))):
        cat_tree(m, cx, cy, Z, h, k)
    for k in range(5):                                                    # stepping shelves up the end wall
        xx, zz = -15.8 + k * 1.25, 0.9 + (k % 3) * 0.42
        m.box("t_wood", (xx, y1 - 0.2, zz), (0.8, 0.34, 0.04))
        m.box(("t_weave_green", "t_weave_blue")[k % 2], (xx, y1 - 0.2, zz + 0.028), (0.7, 0.28, 0.02))
        for e in (-1, 1):
            m.box("t_iron", (xx + e * 0.3, y1 - 0.12, zz - 0.07), (0.03, 0.16, 0.1))
    sofa(m, -11.6, -6.9, Z, rot=math.pi, w=2.6, mat="t_weave_green")
    pet_bed(m, -13.9, -1.2, Z + 0.012, 0.34, rim="t_weave_blue")
    pet_bed(m, -7.0, 0.6, Z + 0.012, 0.34, rim="t_weave_red")
    pet_bed(m, -15.0, 11.6, Z + 0.012, 0.34, rim="t_weave_green")
    for k in range(3):
        bowl(m, -6.55, 7.4 + k * 0.42, Z + 0.012, mat=("t_steel", "t_blue", "t_steel")[k], fill=("t_water", "g_leather", "t_water")[k], r=0.1)
    ball(m, "t_red", -10.2, -2.4, Z + 0.06, 0.035, sides=10)
    # the kitten pen
    px0, px1, py0, py1 = -13.0, -9.4, 3.2, 6.8
    m.box("t_wall_rose", ((px0 + px1) / 2, (py0 + py1) / 2, Z + 0.02), (px1 - px0, py1 - py0, 0.024))
    low_fence(m, px0, px1, py0, py1, Z, 0.7, step=0.07)
    pet_bed(m, px0 + 0.6, py1 - 0.6, Z + 0.032, 0.36, rim="t_weave_blue")
    bowl(m, px1 - 0.3, py1 - 0.3, Z + 0.032, r=0.09)
    ball(m, "t_blue", px1 - 0.4, py0 + 0.4, Z + 0.062, 0.03, sides=10)
    pen("kitten", px0 + 0.4, px1 - 0.4, py0 + 0.4, py1 - 1.15, Z + 0.03)
    m.box("t_wood", (-11.2, py0 - 0.03, Z + 0.45), (1.3, 0.04, 0.26))
    text(m, "KITTENS", -11.2, py0 - 0.06, Z + 0.45, 0.17, "t_white", depth=0.03)
    # floor each grown cat has to itself, clear of furniture, pen and the way in from the lobby
    for a, b, c, d in ((-15.7, -13.6, -5.4, -2.2), (-13.0, -9.9, -5.0, -0.4), (-15.7, -13.9, 0.0, 6.6), (-13.4, -9.6, 7.6, 12.6), (-8.6, -7.2, 2.0, 12.2)):
        pen("cat", a, b, c, d, Z + 0.02)
    for xx, yy in ((-11.6, -3.6), (-11.4, 4.8), (-11.6, 11.4)):
        pendant(m, xx, yy, HH, drop=0.7, shade="g_cream")
    # more to climb and a second rug, so the room is as busy as cats like it; benches for the people who come to sit
    rug(m, -11.5, 10.1, Z - 0.01, 3.8, 4.4, mat="t_weave_green", edge="g_cream")
    for k, (cx, cy, h) in enumerate(((-16.75, 4.7, 2.2), (-6.75, 4.6, 1.8), (-13.4, 13.7, 1.5), (-16.75, -2.6, 1.6))):
        cat_tree(m, cx, cy, Z, h, k + 1)
    for cy in (-0.4, 9.6):
        slab_bench(m, -6.45, cy, Z, 1.9, axis='y', fx=-1, fy=0)
    wainscot(m, x0 + 0.05, y0, y1, Z, "t_wall_rose")
    for k in range(6):                                                    # pictures of cats that went home, along the wall
        yy = -7.4 + k * 3.7
        m.box("t_wood", (x0 + 0.075, yy, 2.05), (0.05, 0.62, 0.78))
        m.box(("g_cream", "t_wall_sage", "t_wall_blue")[k % 3], (x0 + 0.105, yy, 2.05), (0.02, 0.5, 0.66))
    for xa, yy in ((-9.0, -5.8), (-14.2, 0.6), (-9.0, 8.4), (-14.2, 8.4)):
        m.box("lamp_panel", (xa, yy, HH - 0.02), (1.2, 2.4, 0.03))


def wainscot(m, x, y0, y1, Z, mat, h=1.05):
    """A painted lower wall with a white rail along it, on the side wall at x facing the room."""
    e = 1 if x < 0 else -1
    m.box(mat, (x + e * 0.012, (y0 + y1) / 2, Z + h / 2), (0.024, y1 - y0, h))
    m.box("t_white", (x + e * 0.03, (y0 + y1) / 2, Z + h), (0.06, y1 - y0, 0.07))
    m.box("t_white", (x + e * 0.025, (y0 + y1) / 2, Z + 0.07), (0.05, y1 - y0, 0.14))


def back_rooms(m, y1, Z, HH):
    # check-up room (left as you face the desk is +x in Blender's mirror): a steel table, a lamp, scales, a cupboard
    for sx, word in ((-1, "PLAY KENNEL"), (1, "CHECK UPS")):
        m.box("t_wood", (sx * 3.1, 6.26, 2.78), (1.8, 0.05, 0.3))
        text(m, word, sx * 3.1, 6.22, 2.78, 0.18, "t_white", depth=0.02)
    for cx in (3.1,):
        m.box("t_steel", (cx, 10.8, 0.92), (1.5, 0.7, 0.05))
        m.box("t_steel", (cx, 10.8, 0.48), (0.4, 0.3, 0.86))
        m.box("t_steel", (cx, 10.8, 0.04), (0.9, 0.55, 0.05))
        m.box("t_blue", (cx, 10.8, 0.955), (1.3, 0.6, 0.02))
    rod(m, "t_steel", (4.4, 11.5, 0.05), (4.4, 11.5, 2.1), 0.018, sides=10)
    m.cyl("t_steel", (4.4, 11.5, Z), 0.24, 0.05, sides=20)
    rod(m, "t_steel", (4.4, 11.5, 2.1), (3.5, 11.1, 2.2), 0.014, sides=10)
    m.cyl("t_white", (3.5, 11.1, 2.1), 0.2, 0.1, sides=20, r1=0.1)
    m.cyl("lamp_bulb", (3.5, 11.1, 2.085), 0.16, 0.016, sides=20)
    m.box("t_white", (2.6, y1 - 0.4, 0.45), (3.6, 0.6, 0.9))
    m.box("t_plaster", (2.6, y1 - 0.42, 0.92), (3.7, 0.68, 0.04))
    for k in range(4):
        m.box("t_trim", (1.25 + k * 0.9, y1 - 0.71, 0.46), (0.82, 0.02, 0.76))
        m.box("t_steel", (1.25 + k * 0.9 + 0.3, y1 - 0.73, 0.6), (0.03, 0.02, 0.14))
        m.cyl(("t_white", "g_leather", "t_blue", "t_white")[k], (1.4 + k * 0.7, y1 - 0.4, 0.94), 0.05, 0.16, sides=14)
    m.box("t_white", (2.6, y1 - 0.25, 2.0), (2.8, 0.36, 0.7))
    for k in range(3):
        m.box("t_pane", (1.67 + k * 0.93, y1 - 0.44, 2.0), (0.84, 0.015, 0.6))
    m.box("t_steel", (5.2, 8.2, 0.07), (0.7, 1.0, 0.1))                     # the walk-on scale
    m.box("g_black", (5.2, 8.2, 0.125), (0.62, 0.9, 0.012))
    chair(m, 1.0, 8.0, Z, rot=math.pi / 2, mat="t_blue")
    # baths: a raised tub with a hose and a stack of towels, along the inner wall
    tx, ty = 0.68, 10.6
    m.box("t_white", (tx, ty, 0.42), (0.95, 1.8, 0.84))
    for a, b, c, d in ((tx, ty - 0.86, 0.95, 0.08), (tx, ty + 0.86, 0.95, 0.08), (tx - 0.44, ty, 0.08, 1.8), (tx + 0.44, ty, 0.08, 1.8)):
        m.box("t_white", (a, b, 1.0), (c, d, 0.36))
    m.box("t_steel", (tx, ty, 0.85), (0.8, 1.64, 0.02))
    rod(m, "t_steel", (0.1, ty, 1.2), (0.3, ty, 1.5), 0.016, sides=8)
    rod(m, "t_steel", (0.3, ty, 1.5), (0.55, ty, 1.42), 0.03, sides=10)
    m.box("t_wood", (0.45, 12.6, 0.14), (0.6, 0.8, 0.28))
    for k in range(4):
        m.box(("t_white", "t_wall_blue", "t_wall_rose", "t_white")[k], (0.45, 12.6, 0.32 + k * 0.09), (0.44, 0.6, 0.08))
    play_kennel(m, y1, Z)
    for xx in (-3.1, 3.1):
        pendant(m, xx, 9.4, HH, drop=0.6, shade="t_steel")


KENNEL = {"x0": -4.6, "x1": -1.25, "y0": 9.0, "y1": 13.2, "food": (-0.52, 10.55), "water": (-0.52, 11.45), "you": (-3.1, 8.95)}


def play_kennel(m, y1, Z):
    """Where you get to know a pet before it goes home with you (B1742): a kennel behind bars with a soft floor, a cot, a bed, a
    climbing post, a chest of toys, a mat for the bowls and a shelf of food. The middle of its floor (KENNEL) stays clear: the
    pet runs after its toys there. The bowls and the toys in play are Pets.PetKennel's."""
    xa, xb, yb = -5.9, -0.1, 8.4
    m.box("t_wall_sage", ((xa + xb) / 2, (yb + y1) / 2, Z + 0.008), (xb - xa - 0.02, y1 - yb - 0.04, 0.016))
    wainscot(m, xa + 0.01, yb, y1, Z, "t_wall_blue")
    m.box("t_wall_blue", (xb - 0.012, (yb + y1) / 2, Z + 0.525), (0.024, y1 - yb, 1.05))
    m.box("t_white", (xb - 0.03, (yb + y1) / 2, Z + 1.05), (0.06, y1 - yb, 0.07))
    # the barred front, with its gate standing open toward the door
    ga, gb, h = -3.75, -2.45, 1.25
    for a, b in ((xa, ga), (gb, xb)):
        for zz in (0.06, h):
            m.box("t_steel", ((a + b) / 2, yb, Z + zz), (b - a, 0.04, 0.04))
        n = int((b - a) / 0.1)
        for q in range(n + 1):
            m.cyl("t_steel", (a + (b - a) * q / n, yb, Z + 0.06), 0.009, h - 0.06, sides=6)
    for x in (ga, gb):
        m.box("t_steel", (x, yb, Z + h / 2 + 0.02), (0.06, 0.06, h + 0.04))
    for zz in (0.08, h - 0.02):
        m.box("t_steel", (ga, yb - 0.65, Z + zz), (0.04, 1.24, 0.04))
    for q in range(13):
        m.cyl("t_steel", (ga, yb - 0.05 - q * 0.1, Z + 0.08), 0.009, h - 0.1, sides=6)
    m.box("g_gold", (ga + 0.04, yb - 1.18, Z + 0.95), (0.05, 0.14, 0.05))
    # a raised cot and a soft bed in the back corners, the toy chest between them
    cx, cy = -5.2, 13.75
    for sx in (-1, 1):
        for sy in (-1, 1):
            m.cyl("t_steel", (cx + sx * 0.52, cy + sy * 0.4, Z), 0.018, 0.17, sides=8)
    m.box("t_weave_blue", (cx, cy, Z + 0.165), (1.12, 0.88, 0.03))
    pet_bed(m, -0.85, 13.85, Z + 0.016, 0.46, rim="t_weave_red")
    tx, ty = -3.0, y1 - 0.34
    m.box("t_wood", (tx, ty, Z + 0.05), (1.0, 0.46, 0.06))
    for a, b, c, d in ((tx, ty - 0.22, 1.0, 0.03), (tx, ty + 0.22, 1.0, 0.03), (tx - 0.485, ty, 0.03, 0.46), (tx + 0.485, ty, 0.03, 0.46)):
        m.box("t_wood", (a, b, Z + 0.21), (c, d, 0.38))
    m.box("g_cream", (tx, ty, Z + 0.24), (0.93, 0.4, 0.03))
    paw(m, "t_white", tx, ty - 0.24, Z + 0.21, 0.11, d=0.012)
    for k in range(9):                                                     # toys heaped in the chest
        ball(m, ("t_red", "t_paint_yellow", "t_blue", "t_green")[k % 4], tx - 0.38 + (k % 5) * 0.19, ty - 0.1 + (k // 5) * 0.19, Z + 0.31 + 0.012 * (k % 3), 0.055, sides=12)
    toy_bone(m, tx + 0.36, ty + 0.1, Z + 0.255, 0.5)
    cat_tree(m, -5.35, 10.0, Z, 1.35, 1)
    slab_bench(m, -5.6, 11.85, Z, 1.5, axis='y', fx=1, fy=0)
    # a trail of paw prints walks up along the back wall
    for k in range(8):
        paw(m, ("t_paint_yellow", "t_blue", "t_white", "t_green")[k % 4], -5.45 + k * 0.7, y1 - 0.024, Z + 1.62 + 0.13 * (k % 2) + 0.035 * k, 0.12, d=0.012)
    # the bowls' rubber mat and the tap over it; the food shelf outside the bars
    m.box("t_wall_gray", (-0.5, 11.0, Z + 0.022), (0.62, 1.6, 0.012))
    rod(m, "t_steel", (-0.12, 11.45, Z + 0.3), (-0.12, 11.45, Z + 1.0), 0.014, sides=8)
    rod(m, "t_steel", (-0.12, 11.45, Z + 1.0), (-0.3, 11.45, Z + 0.98), 0.016, sides=10)
    rod(m, "t_steel", (-0.3, 11.45, Z + 0.98), (-0.3, 11.45, Z + 0.9), 0.014, sides=10)
    m.box("t_blue", (-0.16, 11.45, Z + 1.07), (0.03, 0.12, 0.02))
    goods_shelf(m, -5.66, 7.45, Z, -1)


def outside(m, W, D, CY, HH, yf):
    yb = CY + D / 2
    top = HH + 0.35
    _P(m, "t_roof_green", (0, CY, top), W + 1.4, D + 1.4, 4.4, along="x")
    # stone foot, white eaves and corner boards
    for e in (-1, 1):
        m.box("t_ashlar", (e * (W / 2 + 0.05), CY, 0.35), (0.16, D + 0.2, 0.7))
        m.box("t_white", (0, CY + e * (D / 2 + 0.42), top - 0.05), (W + 1.5, 0.6, 0.22))
        for f in (-1, 1):
            m.box("t_white", (e * (W / 2 - 0.1), CY + f * (D / 2 + 0.05), top / 2), (0.55, 0.16, top - 0.1))
            m.box("t_white", (e * (W / 2 + 0.05), CY + f * (D / 2 - 0.1), top / 2), (0.16, 0.55, top - 0.1))
    m.box("t_ashlar", (0, yb + 0.05, 0.35), (4.0, 0.16, 0.7))
    for a, b in ((-W / 2, -1.9), (1.9, W / 2)):
        m.box("t_ashlar", ((a + b) / 2, yf - 0.05, 0.35), (b - a, 0.16, 0.7))
    # big windows on every side; from the street you see the pets' rooms behind them
    for xx in (-15.0, -11.6, -8.2, 8.2, 11.6, 15.0):
        tall_window(m, 'x', yf, -1, xx, 1.0, 2.3, 2.1, trim="t_white", bars=(2, 2))
    for xx in (-4.4, 4.4):
        tall_window(m, 'x', yf, -1, xx, 1.0, 1.9, 2.1, trim="t_white", bars=(2, 2))
    for sx in (-1, 1):
        for k in range(5):
            tall_window(m, 'y', sx * W / 2, sx, yf + 2.8 + k * 4.6, 1.2, 1.8, 1.9, trim="t_white", bars=(2, 2))
    for xx in (-14.5, -10.5, -6.5, -2.4, 2.4, 14.5):
        tall_window(m, 'x', yb, 1, xx, 1.2, 1.7, 1.9, trim="t_white", bars=(2, 2))
    for xx in (-16.6, 16.6):
        downpipe(m, xx, yb + 0.05, top - 0.2)
    # the entrance: a gabled porch on four white posts with the name across it
    pw, pd = 8.6, 3.2
    m.box("c_pave", (0, yf - pd / 2, 0.02), (pw + 0.6, pd, 0.04))
    for sx in (-1, 1):
        for xx in (sx * 2.2, sx * (pw / 2 - 0.25)):
            m.box("t_white", (xx, yf - pd + 0.3, 1.75), (0.3, 0.3, 3.5))
            m.box("t_ashlar", (xx, yf - pd + 0.3, 0.42), (0.5, 0.5, 0.84))
        wall_lantern(m, sx * 1.95, yf - 0.02, 2.5)
    m.box("t_white", (0, yf - pd / 2 - 0.05, 3.62), (pw + 0.2, pd + 0.1, 0.24))
    m.box("t_wood", (0, yf - pd - 0.14, 4.06), (pw, 0.14, 0.7))
    text(m, "PET ADOPTION CENTER", 0, yf - pd - 0.23, 4.06, 0.44, "t_white", depth=0.1)
    m.prism("t_white", [(-pw / 2 - 0.1, 4.42), (pw / 2 + 0.1, 4.42), (0, 6.5)], 'y', yf - pd - 0.08, yf - pd + 0.1)
    paw(m, "g_leather", 0, yf - pd - 0.1, 5.15, 0.52, d=0.06)
    ny = yf + 6.2
    for e in (-1, 1):                                                     # the porch roof, running back into the main one
        a, b = e * (pw / 2 + 0.35), 0.0
        m.poly("t_roof_green", [(a, yf - pd - 0.3, 4.36), (b, yf - pd - 0.3, 6.72), (b, ny, 6.72), (a, ny, 4.36)][::e])
        m.poly("t_white", [(a, yf - pd - 0.3, 4.3), (b, yf - pd - 0.3, 6.62), (b, ny, 6.62), (a, ny, 4.3)][::-e])
    # a cupola with a weathervane
    cupola(m, 0.0, CY, top + 4.1, 1.0, vane=True)
    # the front garden: a path, two lawns with trees, beds, benches, a water bowl for passing dogs
    m.box("c_pave", (0, (-28.0 + yf - pd) / 2, 0.03), (5.0, 28.0 + yf - pd, 0.06))
    for sx in (-1, 1):
        lawn(m, sx * 11.0, -19.4, 16.0, 13.0, [(sx * 4.8, -2.5, "TreeA", 0.62), (sx * -3.6, 3.4, "TreeB", 0.5)])
        flower_round(m, sx * 7.0, -21.0, 0.16, 1.3, seed=1 + sx)
        benches(m, sx * 12.5, -13.6, 0.17, 1)
        for k in range(6):
            bush(m, sx * (6.6 + k * 1.95), yf - 0.95, 0.05, 0.55)
        college_lamp(m, sx * 3.4, -24.0, 0.05)
    bowl(m, 2.9, yf - pd - 0.5, 0.06, r=0.2)
    # a carved dog and cat would only guess at a likeness, so the garden sign carries the paw
    m.box("t_ashlar", (-4.4, -26.2, 0.3), (2.6, 0.5, 0.6))
    m.box("t_wood", (-4.4, -26.2, 1.1), (2.4, 0.14, 1.0))
    text(m, "ADOPT", -4.05, -26.29, 1.1, 0.4, "t_white", depth=0.03)
    paw(m, "t_white", -5.25, -26.28, 1.1, 0.24, d=0.03)


def yard(m, yb):
    """The exercise yard behind the building, reached from the dog hall: grass, a fence, a tunnel, hoops, a jump, a pool."""
    xa, xb, ya, y2 = 1.5, 17.6, yb + 0.1, 27.4
    m.box("t_lawn", ((xa + xb) / 2, (ya + y2) / 2, 0.02), (xb - xa, y2 - ya, 0.05))
    m.box("c_pave", (10.2, yb + 1.0, 0.03), (2.6, 2.0, 0.06))
    for (ax, ay), (bx, by) in (((xa, y2), (xb, y2)), ((xa, yb), (xa, y2)), ((xb, yb), (xb, y2))):
        L = math.hypot(bx - ax, by - ay)
        n = max(1, round(L / 2.0))
        alongx = abs(bx - ax) > 1
        for k in range(n + 1):
            m.box("t_white", (ax + (bx - ax) * k / n, ay + (by - ay) * k / n, 0.7), (0.12, 0.12, 1.4))
        for zz in (0.35, 1.1):
            m.box("t_white", ((ax + bx) / 2, (ay + by) / 2, zz), (L, 0.05, 0.1) if alongx else (0.05, L, 0.1))
        q = int(L / 0.16)
        for k in range(q):
            m.box("t_white", (ax + (bx - ax) * (k + 0.5) / q, ay + (by - ay) * (k + 0.5) / q, 0.68), (0.09, 0.025, 1.16) if alongx else (0.025, 0.09, 1.16))
    # tunnel: ribbed cloth on hoops
    n = 20
    for k in range(n):
        a0, a1 = math.pi * k / n, math.pi * (k + 1) / n
        p, r_ = [(5.0 + 0.42 * math.cos(a), 0.06 + 0.62 * math.sin(a)) for a in (a0, a1)], 2.6
        m.poly("t_blue", [(p[0][0], 21.0, p[0][1]), (p[1][0], 21.0, p[1][1]), (p[1][0], 21.0 + r_, p[1][1]), (p[0][0], 21.0 + r_, p[0][1])])
    for q in range(5):
        for k in range(12):
            a0, a1 = math.pi * k / 12, math.pi * (k + 1) / 12
            yy = 21.0 + q * 0.65
            rod(m, "t_paint_yellow", (5.0 + 0.43 * math.cos(a0), yy, 0.06 + 0.64 * math.sin(a0)), (5.0 + 0.43 * math.cos(a1), yy, 0.06 + 0.64 * math.sin(a1)), 0.02, sides=6)
    for e in (-0.6, 0.6):                                                 # a low jump
        m.box("t_white", (14.0 + e, 22.0, 0.45), (0.08, 0.08, 0.9))
        m.box("t_white", (14.0 + e, 22.0, 0.06), (0.12, 0.6, 0.06))
    rod(m, "t_red", (13.4, 22.0, 0.35), (14.6, 22.0, 0.35), 0.022, sides=10)
    for k in range(6):                                                    # weave poles
        m.cyl(("t_red", "t_white")[k % 2], (8.0 + k * 0.6, 24.6, 0.04), 0.018, 0.95, sides=8)
    m.cyl("t_wall_blue", (15.2, 18.2, 0.04), 0.95, 0.24, sides=30)            # a paddling pool
    m.cyl("t_poolwater", (15.2, 18.2, 0.26), 0.88, 0.03, sides=30)
    benches(m, 4.0, 17.4, 0.05, 1)
    pen("yard", 8.6, 13.0, 19.6, 23.6, 0.05)
    lawn(m, -9.0, 21.6, 17.0, 10.5, [(-4.5, 1.0, "TreeA", 0.7), (3.0, -1.5, "TreeB", 0.6)])


def write_pens():
    """Blender (x, y) is Unity (-x, -y); each pen as center x, floor y, center z, half width, half depth."""
    path = os.path.normpath(os.path.join(DATA, "../../Pets/Resources/Pets/center.json"))
    os.makedirs(os.path.dirname(path), exist_ok=True)
    rows = [{"kind": k, "x": round(-(a + b) / 2, 3), "y": round(z, 3), "z": round(-(c + d) / 2, 3),
             "hx": round((b - a) / 2, 3), "hz": round((d - c) / 2, 3)} for k, a, b, c, d, z in PENS]
    dx, dy, dz = DESK[0]
    json.dump({"note": "Pens of the Pet Adoption Center, written by Tools/world/pet_center.py (model space, Unity axes).",
               "deskX": -dx, "deskY": dz, "deskZ": -dy, "pens": rows,
               "kennel": {"x0": -KENNEL["x1"], "x1": -KENNEL["x0"], "z0": -KENNEL["y1"], "z1": -KENNEL["y0"], "y": 0.036,
                          "foodX": -KENNEL["food"][0], "foodZ": -KENNEL["food"][1], "waterX": -KENNEL["water"][0], "waterZ": -KENNEL["water"][1],
                          "bowlY": 0.048, "youX": -KENNEL["you"][0], "youZ": -KENNEL["you"][1]}}, open(path, "w"), indent=1)
    open(path, "a").write("\n")
