"""The City Horse Market's yard (B1984): the muck heap beside the farrier's shed was a smooth cone with a flat yellow patch and a
fork of square sticks, and the four round hay feeders in the paddocks were plain drums behind twelve poles. Now a lumpy heap of
damp straw with a real fork in it, and half-eaten round bales in rolled steel ring feeders with hay dropped around them.

    python3 -I Tools/blender/town_muck.py Assets/World/Art/Models/Town/LM_HorseMarket.fbx        changes the model as it is

build_landmarks.py calls yard() for the same model. The light copy for far away keeps its plain shapes. A second run changes nothing.
"""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

HEAP = (.8, 27.6)
FEEDERS = ((-49.0, 34.0), (-31.5, 34.0), (-49.0, 57.0), (-31.5, 57.0))
GROUND = .022                                              # the paddocks' turf
NAMES = {"br_handle": "t_stallframe", "metal_dark": "t_iron"}


def grid(g, rows, mat, tile, closed=True, flat=True):
    """A smooth skin over rows of places; its picture lies flat on the ground plan, or runs round and up."""
    V = [[g.bm.verts.new(p) for p in r] for r in rows]
    n = len(rows[0])
    for i in range(len(rows) - 1):
        for j in range(n if closed else n - 1):
            k = (j + 1) % n
            q = [(i, j), (i, k), (i + 1, k), (i + 1, j)]
            uv = []
            for a, b in q:
                p = rows[a][b]
                b2 = n if k == 0 and b == 0 and closed else b
                uv.append((p[0] / tile, p[1] / tile) if flat else (b2 / n * 6 / tile, p[2] / tile))
            g.face([V[a][b] for a, b in q], mat, True, uv)
    return V


def straws(g, rnd, at, count, mat="t_bale", long=(.10, .24)):
    """Loose stems: thin three-sided slips, at(rnd) gives the place and the way out of the surface."""
    from mathutils import Vector
    for _ in range(count):
        p, up = at(rnd)
        a = rnd.uniform(0, math.tau)
        d = (Vector((math.cos(a), math.sin(a), 0)) + up * rnd.uniform(-.25, .55)).normalized()
        s = d.cross(up).normalized() * rnd.uniform(.0022, .0042)
        h = up * .003
        L = rnd.uniform(*long)
        b = [p + s, p + h, p - s]
        m = p + d * L * .55 + up * .012
        e = p + d * L + up * rnd.uniform(-.03, .01)
        mid = [m + s, m + h, m - s]
        u, w = rnd.random(), rnd.random()
        for i in range(3):
            k = (i + 1) % 3
            g.face([g.bm.verts.new(c) for c in (b[i], b[k], mid[k], mid[i])], mat, False, [(u, w), (u + .002, w), (u + .002, w + .002), (u, w + .002)])
            g.face([g.bm.verts.new(c) for c in (mid[i], mid[k], e)], mat, False, [(u, w), (u + .002, w), (u, w + .002)])


def heap(g):
    from mathutils import Vector, noise
    from hung_gear import fork
    x0, y0 = HEAP
    rnd = random.Random(27)

    def height(x, y):
        """A dumped heap: two or three barrow loads run together, slumped at the foot."""
        t = 0
        for cx, cy, r, h in ((-.1, .1, 1.62, .66), (.62, -.45, 1.15, .50), (-.75, .35, 1.0, .40), (.0, -.85, .95, .30), (.35, .6, .95, .30)):
            d = math.hypot(x - cx, y - cy) / r
            t = max(t, h * max(0, 1 - d * d) ** 1.35) + .16 * h * max(0, 1 - d * d) ** 1.5
        n = noise.noise(Vector((x * 2.1, y * 2.1, 3))) * .10 + noise.noise(Vector((x * 5.3, y * 5.3, 9))) * .055 + noise.noise(Vector((x * 12, y * 12, 5))) * .024
        return max(0, t) + n * min(1, t / .15)
    N, M = 72, 24
    rows = []
    for i in range(M + 1):
        row = []
        for k in range(N):
            a = math.tau * k / N
            edge = 1.66 + .13 * noise.noise(Vector((math.cos(a) * 1.3, math.sin(a) * 1.3, 1))) * 2
            r = edge * (1 - i / M) + .004
            x, y = r * math.cos(a), r * math.sin(a)
            row.append((x0 + x, y0 + y, -.02 if i == 0 else max(.004, height(x, y))))
        rows.append(row)
    top = grid(g, rows, "t_muck", 1.1)
    g.face(top[-1], "t_muck", True, [(p[0] / 1.1, p[1] / 1.1) for p in rows[-1]])

    def on(rnd, low=0, far=1.55):
        r, a = far * math.sqrt(rnd.uniform(low, 1)), rnd.uniform(0, math.tau)
        x, y = r * math.cos(a), r * math.sin(a)
        e = .03
        up = Vector((height(x - e, y) - height(x + e, y), height(x, y - e) - height(x, y + e), 2 * e)).normalized()
        return Vector((x0 + x, y0 + y, max(height(x, y), .004))), up
    straws(g, rnd, on, 340)
    straws(g, rnd, lambda q: on(q, .75, 2.05), 90)
    fx, fy = .62, -.42
    z = height(fx, fy)
    fork(g, (x0 + fx, y0 + fy, z - .17), (x0 + fx + .33, y0 + fy - .24, z + 1.12))


def feeder(g, cx, cy, seed):
    from mathutils import Vector, noise
    rnd = random.Random(seed)
    turn = rnd.uniform(0, 6)
    N, top = 40, 1.02
    eaten = lambda a: max(0, math.cos(a - turn)) ** 1.5 * .34 + .05 * noise.noise(Vector((math.cos(a) * 2, math.sin(a) * 2, seed)))
    at = lambda a, r, z: (cx + r * math.cos(a), cy + r * math.sin(a), z)

    def skin(a, t, k):
        n = noise.noise(Vector((math.cos(a) * 4, math.sin(a) * 4, t * 5 + seed)))
        return n * k
    rows = []
    for t in (0, .12, .3, .5, .7, .88, .97):              # the bale's side, pulled out on the side they eat from
        rows.append([at(a, .90 - eaten(a) * t * .55 + skin(a, t, .035), GROUND - .02 + t * (top - eaten(a) * .8)) for a in (math.tau * k / N for k in range(N))])
    grid(g, rows, "t_bale", 1.05, flat=False)
    roll = [rows[-1]]
    for i, r in enumerate((.84, .72, .60, .47, .34, .21, .09)):       # the rolled end: rings of hay, each a little over or under the next
        roll.append([at(a, r * (1 - eaten(a) * .5) + skin(a, i, .012), GROUND + top + (.022 if i % 2 else -.012) + skin(a, i + 3, .03) - eaten(a) * .8 * (r / .9)) for a in (math.tau * k / N for k in range(N))])
    V = grid(g, roll, "t_bale", 1.05)
    g.face(V[-1], "t_bale", True, [(p[0] / 1.05, p[1] / 1.05) for p in roll[-1]])
    low = []                                               # hay pulled out and dropped around the foot
    for i, r in enumerate((1.62, 1.45, 1.28, 1.08, .92, .80)):
        low.append([at(a, r + (.16 * noise.noise(Vector((math.cos(a) * 3, math.sin(a) * 3, seed + 7))) if i < 3 else 0),
                       GROUND + (-.015 if i == 0 else .004 + (.02, .055, .09, .13, .16)[i - 1] * (.6 + 1.1 * abs(noise.noise(Vector((math.cos(a) * 5, math.sin(a) * 5, i + seed))))))) for a in (math.tau * k / N for k in range(N))])
    grid(g, low, "t_bale", 1.05)

    def loose(q):
        r, a = q.uniform(.95, 1.85), q.uniform(0, math.tau)
        return Vector(at(a, r, GROUND + (.05 if r < 1.4 else .006))), Vector((0, 0, 1))
    straws(g, rnd, loose, 150)
    R = 1.14
    ring = lambda z, r: [at(math.tau * k / 36, r, z) for k in range(37)]
    for z, d in ((GROUND + .03, .038), (.55, .038), (1.29, .044)):
        g.sweep(ring(z, R), (d, d), "t_galv", 2, 7, ends=False)
    for r, out in ((R + .002, 1), (R - .002, -1)):         # the sheet round the foot, from both sides
        for k in range(36):
            a, b = math.tau * k / 36, math.tau * (k + 1) / 36
            q = [at(a, r, GROUND + .03), at(b, r, GROUND + .03), at(b, r, .55), at(a, r, .55)]
            uv = [(k / 6, 0), ((k + 1) / 6, 0), ((k + 1) / 6, .5), (k / 6, .5)]
            g.face([g.bm.verts.new(p) for p in (q if out > 0 else q[::-1])], "t_galv", True, uv if out > 0 else uv[::-1])
    for k in range(16):                                    # bent bars, a head's width apart
        a = math.tau * k / 16 + turn
        g.sweep([at(a, R, .55), at(a + .02, R + .012, .8), at(a + .06, R + .018, 1.05), at(a + .075, R, 1.29)], (.03, .03), "t_galv", 2, 6, ends=False)
    for k in range(3):                                     # the three sections are pinned together
        a = math.tau * k / 3 + turn + .1
        for z in (.55, 1.29):
            g.box(at(a, R, z), (.07, .07, .075), "t_galv", .004)


def yard(ob):
    import bmesh
    from ranch_gear import Gear
    from yard_props import work
    W = ob.matrix_world.copy()
    spots = [(HEAP, 2.3, 1.7, ("t_earth", "t_bale", "t_wood", "t_iron"))] + [(f, 1.3, 1.45, ("t_bale", "t_iron")) for f in FEEDERS]

    def todo(bm, uv, names, slot):
        bmesh.ops.transform(bm, matrix=W, verts=bm.verts)
        found, gone = [], []
        for (x, y), r, h, kinds in spots:
            old = [f for f in bm.faces if names[f.material_index] in kinds and all(math.hypot(v.co.x - x, v.co.y - y) < r and v.co.z < h for v in f.verts)]
            if (x, y) == HEAP:                             # keep the loose bales and the shed
                old = [f for f in old if all(math.hypot(v.co.x - x, v.co.y - y) < 1.95 for v in f.verts) and (names[f.material_index] != "t_wood" or all(1.5 < v.co.x < 2.2 and v.co.y < 27.3 for v in f.verts))]
            if not any(names[f.material_index] == ("t_earth" if (x, y) == HEAP else "t_iron") for f in old):
                continue                                   # done before
            gone += old
            if any(names[f.material_index] == "t_bale" for f in old):
                found.append(((x, y), sum(names[f.material_index] == "t_bale" for f in old)))
        if gone:
            bmesh.ops.delete(bm, geom=list(set(gone)), context='FACES')
            bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
            g = Gear(bm, uv, lambda n: slot(NAMES.get(n, n)))
            for (x, y), n in found:
                if n < 9:                                  # only a slice of it: the part with its other half draws it
                    continue
                heap(g) if (x, y) == HEAP else feeder(g, x, y, int(x) % 97 + int(y))
        bmesh.ops.transform(bm, matrix=W.inverted(), verts=bm.verts)
        print("YARD", ob.name, found, len(gone), "old faces")
        return len(gone)
    return work(ob, todo)


if __name__ == "__main__":
    import bpy
    from town_stall_kit import save
    path = os.path.abspath(sys.argv[1])
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    done = sum(yard(o) for o in list(bpy.data.objects) if o.type == 'MESH' and "_Far" not in o.name)
    print("RESULT", done)
    if done:
        for o in bpy.data.objects:
            o.select_set(True)
        save(sys.argv[2] if len(sys.argv) > 2 else path)
