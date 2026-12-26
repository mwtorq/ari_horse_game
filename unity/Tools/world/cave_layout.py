"""Layouts of the explorable side caves (B524, user: "Need to be able to fully explore caves").

Pure Python (no bpy), shared by build_town_art.py (which builds the CaveSystem<k> models) and make_world.py (which
keeps the hill over each cave, opens the ground at its mouth and places it). Coordinates are the model's own, in
Blender axes: x across the cave, y into the hill (the mouth is at y = 0 and looks along -y), z up from the mouth floor.

A cave is a winding passage, wide and high enough to ride through, opening into two or three chambers; it ends in the
last chamber. Lanterns hang along the way and crystals glow in the chambers.
"""
import math
import random

STEP = 1.5          # m between cross-sections
START = 6.8         # where the passage takes over from the CaveMouth's own short tunnel (its 9 m box ends at 7.8)


MINE = 7            # the seventh "cave" is the Gem Mine (B1454): straight timbered drifts, not a natural cave

QUARRY = 8          # the Old Quarry's gallery (B1679): wide square-cut rooms where stone was sawn out under the hill


def layout(seed, drop=2.4):
    """Returns dict(stations=[(x, y, floor, width, height)], chambers=[(x, y, r)], lanterns=[(x, y, z, side)],
    lights=[(x, y, z, range)], crystals=[(x, y, z, size, tilt, turn)], rocks=[(x, y, r, h)])."""
    if seed == MINE:
        return mine_layout()
    if seed == QUARRY:
        return quarry_layout()
    rnd = random.Random(1000 + seed)
    length = rnd.uniform(78.0, 96.0)
    chamber_s = sorted([rnd.uniform(24, 34), rnd.uniform(52, 62)] + ([length - 6.0] if rnd.random() < 0.85 else []))
    ph = [rnd.uniform(0, 6.3) for _ in range(4)]
    amp = [rnd.uniform(0.5, 0.8), rnd.uniform(0.2, 0.35)]
    turn_sign = rnd.choice((-1, 1))
    st, x, y, hd = [], 0.0, START, 0.0
    s = 0.0
    while s <= length:
        g = sum(math.exp(-((s - c) / 7.5) ** 2) for c in chamber_s)
        g = min(1.0, g)
        w = 5.2 + 0.6 * math.sin(s * 0.21 + ph[0]) + 15.0 * g
        hgt = 5.2 + 0.4 * math.sin(s * 0.17 + ph[1]) + 5.5 * g
        if s < 10.0:                                   # match the mouth's tunnel (4.4 x 4.6) where they meet
            k = s / 10.0
            w = 4.8 * (1 - k) + w * k
            hgt = 4.9 * (1 - k) + hgt * k
        fl = -drop * min(1.0, s / 30.0) + 0.35 * math.sin(s * 0.11 + ph[2]) * min(1.0, s / 30.0)
        st.append((x, y, fl, w, hgt))
        # heading: gentle bends, pulled back toward the hill's middle line (|x| under about 30 m)
        target = turn_sign * (amp[0] * math.sin(s * 0.045 + ph[3]) + amp[1] * math.sin(s * 0.11 + ph[0])) if s > 8 else 0.0
        target -= max(-0.7, min(0.7, x / 30.0))
        hd += (target - hd) * 0.18
        x += math.sin(hd) * STEP
        y += math.cos(hd) * STEP
        s += STEP
    def at(s_):
        i = max(0, min(len(st) - 1, int(round(s_ / STEP))))
        return st[i], i
    chambers, lanterns, lights, crystals, rocks = [], [], [], [], []
    for c in chamber_s:
        (cx, cy, fl, w, hgt), i = at(c)
        chambers.append((cx, cy, w / 2))
        lights.append((cx, cy, fl + hgt * 0.62, 16.0))
        # crystals round the chamber walls, a few stalagmites on its floor
        for k in range(rnd.randint(6, 9)):
            a = rnd.uniform(0, 2 * math.pi)
            j = max(0, min(len(st) - 1, i + rnd.randint(-4, 4)))
            px, py, pf, pw, ph_ = st[j]
            side = rnd.choice((-1, 1))
            nx, ny = _normal(st, j)
            r = pw / 2 - 0.9
            crystals.append((px + nx * side * r, py + ny * side * r, pf + rnd.uniform(0.0, 0.4), rnd.uniform(0.7, 1.4),
                             rnd.uniform(-25, 25), rnd.uniform(0, 360)))
        for k in range(rnd.randint(3, 5)):
            j = max(0, min(len(st) - 1, i + rnd.randint(-3, 3)))
            px, py, pf, pw, ph_ = st[j]
            nx, ny = _normal(st, j)
            off = rnd.choice((-1, 1)) * rnd.uniform(pw * 0.22, pw * 0.38)
            rocks.append((px + nx * off, py + ny * off, rnd.uniform(0.5, 1.0), rnd.uniform(1.2, 2.6)))
    # lanterns on the passage walls, every 10-12.5 m, alternating sides, not inside the chambers
    s, side = 8.0, 1
    while s < length - 4:
        if all(abs(s - c) > 9 for c in chamber_s):
            (px, py, pf, pw, ph_), j = at(s)
            nx, ny = _normal(st, j)
            r = pw / 2 - 0.45
            lanterns.append((px + nx * side * r, py + ny * side * r, pf, side))
            lights.append((px + nx * side * (r - 0.6), py + ny * side * (r - 0.6), pf + 2.4, 11.0))
            side = -side
        s += rnd.uniform(10.0, 12.5)
    # Side branches (user: "Random side branches in some caves"): out of a chamber's wall, a smaller passage that
    # wanders off 16-32 m and ends in a little grotto with crystals.
    branches = []
    for ci, c in enumerate(chamber_s):
        if c > length - 10 or rnd.random() > 0.45:
            continue
        (cx, cy, fl, w, hgt), i = at(c)
        nx, ny = _normal(st, i)
        side = rnd.choice((-1, 1))
        hd0 = math.atan2(nx * side, ny * side) + rnd.uniform(-0.35, 0.35)
        bx, by = cx + math.sin(hd0) * (w / 2 - 2.2), cy + math.cos(hd0) * (w / 2 - 2.2)
        if abs(bx + math.sin(hd0) * 30) > 38:           # would leave the hill: turn the other way
            hd0 = math.atan2(-nx * side, -ny * side)
            bx, by = cx + math.sin(hd0) * (w / 2 - 2.2), cy + math.cos(hd0) * (w / 2 - 2.2)
        blen = rnd.uniform(16.0, 32.0)
        bst, hd, s_ = [], hd0, 0.0
        bend = rnd.uniform(-0.03, 0.03)
        while s_ <= blen:
            g = math.exp(-((s_ - blen) / 4.0) ** 2)
            fl_ = 1 - min(1.0, max(0.0, (s_ - 2.5) / 3.0))      # flared where it breaks through the chamber wall
            bw = (4.0 + 0.4 * math.sin(s_ * 0.3) + 4.5 * g) * (1 + 0.6 * fl_)
            bh = (4.0 + 0.3 * math.sin(s_ * 0.23) + 2.0 * g) * (1 + 0.35 * fl_)
            bst.append((bx, by, fl - 0.12 + 0.25 * min(1.0, s_ / 12.0) * math.sin(s_ * 0.2), bw, bh))
            hd += bend + 0.02 * math.sin(s_ * 0.4)
            bx += math.sin(hd) * STEP
            by += math.cos(hd) * STEP
            s_ += STEP
        branches.append(bst)
        mx, my, mf, mw, mh = bst[len(bst) // 2]
        bnx, bny = _normal(bst, len(bst) // 2)
        lanterns.append((mx + bnx * (mw / 2 - 0.45), my + bny * (mw / 2 - 0.45), mf, 1))
        lights.append((mx + bnx * (mw / 2 - 1.0), my + bny * (mw / 2 - 1.0), mf + 2.3, 11.0))
        ex, ey, ef, ew, eh = bst[-2]
        lights.append((ex, ey, ef + eh * 0.6, 10.0))
        for k in range(rnd.randint(4, 6)):
            j = len(bst) - 1 - rnd.randint(0, 3)
            px, py, pf, pw, ph_ = bst[j]
            qx, qy = _normal(bst, j)
            sd = rnd.choice((-1, 1)) * (pw / 2 - 0.8)
            crystals.append((px + qx * sd, py + qy * sd, pf + rnd.uniform(0.0, 0.3), rnd.uniform(0.6, 1.2),
                             rnd.uniform(-25, 25), rnd.uniform(0, 360)))
    # Gem veins (user: "Some caves should have gems to harvest randomly"): in about half the caves, 4-7 red and
    # violet clusters by the walls of the chambers and grottos. Each is a gather spot in the game (WorldTown).
    gems = []
    if rnd.random() < 0.6:
        spots = [(i, st) for c in chamber_s for i in [at(c)[1]]] + [(len(b) - 2, b) for b in branches]
        for g in range(rnd.randint(4, 7)):
            i, line = spots[g % len(spots)]
            j = max(0, min(len(line) - 1, i + rnd.randint(-4, 4)))
            px, py, pf, pw, ph_ = line[j]
            qx, qy = _normal(line, j)
            sd = rnd.choice((-1, 1)) * (pw / 2 - 1.1)
            gems.append((px + qx * sd, py + qy * sd, pf, rnd.uniform(0, 360)))
    return dict(stations=st, chambers=chambers, lanterns=lanterns, lights=lights, crystals=crystals, rocks=rocks,
                branches=branches, gems=gems)


def mine_layout(seed=7007, length=72.0, stopes=(30.0, 66.0), wide=4.4, high=4.2, room=(10.0, 3.8)):
    """The Gem Mine (B1454, user: "Should be a large mineable gem mine"): a straight main drift (adit) 72 m into the
    hill, sloping gently down, with two big stopes (worked-out chambers) on it, and a cross-cut out of each side of
    both stopes, 18-26 m long, ending in a smaller stope. Drifts are 4.4 m wide and 4.2 m high (room to ride), squared
    off and held up by timber sets (a post each side and a cap across) every 2.5 m; rails run down the main drift.
    Gem veins glint in the walls of every stope and along the drifts. Same keys as layout(), plus timbers=[(x, y,
    floor, width, height, nx, ny)] and rails=[(x, y, floor)], and mine=True."""
    rnd = random.Random(seed)

    def drift(x, y, hd, ln, w0, h0, chambers_s, end_wide, drop_):
        line, s_ = [], 0.0
        while s_ <= ln:
            g = min(1.0, sum(math.exp(-((s_ - c) / 6.0) ** 2) for c in chambers_s))
            w = w0 + 0.15 * math.sin(s_ * 0.37) + end_wide[0] * g
            hgt = h0 + 0.1 * math.sin(s_ * 0.29) + end_wide[1] * g
            line.append((x, y, -drop_ * s_ / max(ln, 1.0), w, hgt))
            x += math.sin(hd) * STEP
            y += math.cos(hd) * STEP
            s_ += STEP
        return line

    st = drift(0.0, START, 0.0, length, wide, high, stopes, room, 1.6)
    for i, (x, y, fl, w, hgt) in enumerate(st):
        if i * STEP < 10.0:                              # match the mouth's tunnel (4.4 x 4.6) where they meet
            k = i * STEP / 10.0
            st[i] = (x, y, fl, 4.8 * (1 - k) + w * k, 4.9 * (1 - k) + hgt * k)

    def at(line, s_):
        i = max(0, min(len(line) - 1, int(round(s_ / STEP))))
        return line[i], i

    chambers, lanterns, lights, crystals, rocks, gems, timbers, branches = [], [], [], [], [], [], [], []
    for c in stopes:
        (cx, cy, fl, w, hgt), i = at(st, c)
        chambers.append((cx, cy, w / 2))
        lights.append((cx, cy, fl + hgt * 0.7, 16.0))
        for side in (-1, 1):                             # cross-cuts out of both walls, toward the hill's flanks
            if c == stopes[-1] and side == 1:
                continue
            ln = rnd.uniform(18.0, 26.0)
            hd = side * math.radians(rnd.uniform(80, 95))
            bx, by = cx + math.sin(hd) * (w / 2 - 2.0), cy + math.cos(hd) * (w / 2 - 2.0)
            br = drift(bx, by, hd, ln, 4.0, 3.9, (ln,), (4.5, 1.6), -0.3)
            # flare where it breaks through the stope wall, so the hole stays inside the cross-cut (see cave_system)
            br = [(x_, y_, fl + f_ - 0.12, w_ * (1 + 0.6 * max(0.0, 1 - j * STEP / 4.0)), h_ * (1 + 0.35 * max(0.0, 1 - j * STEP / 4.0)))
                  for j, (x_, y_, f_, w_, h_) in enumerate(br)]
            branches.append(br)
            ex, ey, ef, ew, eh = br[-2]
            lights.append((ex, ey, ef + eh * 0.6, 12.0))
    lines = [st] + branches
    # timber sets every 2.5 m where the drift is narrow (not in the stopes), lanterns every 7.5 m between them
    for li, line in enumerate(lines):
        s_, side, last_lamp = (3.0 if li == 0 else 4.5), 1, -99.0
        total = (len(line) - 1) * STEP
        while s_ < total - (1.5 if li == 0 else 5.0):
            (x, y, fl, w, hgt), j = at(line, s_)
            if w < wide + 1.2:
                nx, ny = _normal(line, j)
                timbers.append((x, y, fl, w, hgt, nx, ny))
                if s_ - last_lamp >= 7.5 and s_ > 6.0:
                    r = w / 2 - 0.55
                    lanterns.append((x + nx * side * r, y + ny * side * r, fl, side))
                    lights.append((x + nx * side * (r - 0.6), y + ny * side * (r - 0.6), fl + 2.4, 11.0))
                    side, last_lamp = -side, s_
            s_ += 2.5
    # gem veins: 4 round each big stope, 2 at the end of every cross-cut, and a few along the drifts
    def vein(line, j, sd_frac=1.0):
        px, py, pf, pw, ph_ = line[j]
        qx, qy = _normal(line, j)
        sd = rnd.choice((-1, 1)) * (pw / 2 - 1.1) * sd_frac
        gems.append((px + qx * sd, py + qy * sd, pf, rnd.uniform(0, 360)))
    for c in stopes:
        _, i = at(st, c)
        for d in (-4, -2, 2, 4):
            vein(st, max(0, min(len(st) - 1, i + d)))
    for br in branches:
        vein(br, len(br) - 2)
        vein(br, len(br) - 4)
    for s_ in (length * 17 / 72, length * 47 / 72):
        vein(st, at(st, s_)[1])
    for c in stopes:                                     # quartz and fallen rock in the stopes
        (cx, cy, fl, w, hgt), i = at(st, c)
        for k in range(5):
            j = max(0, min(len(st) - 1, i + rnd.randint(-3, 3)))
            px, py, pf, pw, ph_ = st[j]
            nx, ny = _normal(st, j)
            side = rnd.choice((-1, 1))
            crystals.append((px + nx * side * (pw / 2 - 0.9), py + ny * side * (pw / 2 - 0.9), pf + rnd.uniform(0.0, 0.3),
                             rnd.uniform(0.6, 1.1), rnd.uniform(-25, 25), rnd.uniform(0, 360)))
        for k in range(2):
            px, py, pf, pw, ph_ = st[max(0, min(len(st) - 1, i + rnd.randint(-3, 3)))]
            rocks.append((px + rnd.choice((-1, 1)) * pw * 0.34, py, rnd.uniform(0.4, 0.7), rnd.uniform(0.8, 1.4)))
    # the big stopes were lit only from one light high in the middle and read dark (B1454 pass 2): four lanterns
    # on posts round each, near the walls and clear of the rails and the walk down the middle
    for c in stopes:
        _, i = at(st, c)
        for d, side in ((-3, 1), (-3, -1), (3, 1), (3, -1)):
            j = max(0, min(len(st) - 1, i + d))
            px, py, pf, pw, ph_ = st[j]
            nx, ny = _normal(st, j)
            r = pw / 2 - 1.5
            lanterns.append((px + nx * side * r, py + ny * side * r, pf, side))
            lights.append((px + nx * side * (r - 0.6), py + ny * side * (r - 0.6), pf + 2.4, 11.0))
    rails = [(x, y, fl) for (x, y, fl, w, hgt) in st if y > 1.0]
    return dict(stations=st, chambers=chambers, lanterns=lanterns, lights=lights, crystals=crystals, rocks=rocks,
                branches=branches, gems=gems, timbers=timbers, rails=rails, mine=True)


def quarry_layout():
    """The Old Quarry's gallery (B1679, user: "can go in Old Quarry - like a mine, etc."): a cart drift 60 m into the hill
    from the foot of the quarry face, wider and squarer than the Gem Mine's, through two high sawing rooms, each with a
    side heading. Same keys as mine_layout(), with quarry=True, few timbers, a small pocket of crystals at the far end,
    and finds=[(x, y, z, turn)]: spots where cut stone lies to be taken (Economy.GatherSpot)."""
    L = mine_layout(seed=8008, length=60.0, stopes=(25.0, 53.0), wide=5.0, high=4.4, room=(13.0, 4.0))
    st = L["stations"]
    rnd = random.Random(8009)
    finds = []
    for line in [st] + L["branches"]:
        for j in range(8 if line is st else 4, len(line) - 1, 5 if line is st else 4):
            x, y, fl, w, _ = line[j]
            nx, ny = _normal(line, j)
            side = 1 if len(finds) % 2 else -1
            r = side * (w / 2 - 1.2)
            finds.append((x + nx * r, y + ny * r, fl + 0.04, rnd.uniform(0, 360)))
    gx, gy = st[-3][0], st[-3][1]
    L["gems"] = sorted(L["gems"], key=lambda g: (g[0] - gx) ** 2 + (g[1] - gy) ** 2)[:3]
    far = [f for f in finds if all((f[0] - g[0]) ** 2 + (f[1] - g[1]) ** 2 > 4.0 for g in L["gems"])]
    L.update(finds=far, quarry=True, timbers=L["timbers"][::2])
    return L


def all_stations(L):
    """Main passage and branch cross-sections together (for the hill over the cave and the openings in the ground)."""
    return L["stations"] + [t for b in L["branches"] for t in b]


def _normal(st, j):
    """Unit vector across the passage (to its +x side) at station j."""
    a = st[max(0, j - 1)]
    b = st[min(len(st) - 1, j + 1)]
    dx, dy = b[0] - a[0], b[1] - a[1]
    l = math.hypot(dx, dy) or 1.0
    return dy / l, -dx / l
