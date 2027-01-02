"""What hangs and stands in the city's box stalls (B1984): a hay net, a water bucket on a hook, a folded blanket over a bar
on the stall front, and hay bales. They were a yellow cone, a blue drum, a blue slab and a yellow block baked into the
landmarks; now they are four small models that WorldTown.StallKit.cs puts in each stall from landmarks.json "kitFlat".

    python3 -I Tools/blender/town_stall_kit.py Assets/World            makes the four models, takes the old things out of the
                                                                       three landmarks that have box stalls and writes kitFlat
    python3 -I Tools/blender/town_stall_kit.py Assets/World models     makes only the four models

build_landmarks.box_stalls calls kit() for the same list, so a landmark built again needs nothing from here.
Every model has its origin on the floor under the wall it hangs on and comes out of the wall along -Y (Unity +Z).
"""
import json, math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

BUCKET, NET, BLANKET_RED, BLANKET_NAVY, BALES = range(5)
MODELS = ("StallBucket", "StallHayNet", "StallBlanketRed", "StallBlanketNavy", "StallBales")     # same order as WorldTown.StallKit.cs


def kit(fx, ox, sa, sb, k, dw, blankets, bale):
    """One stall's things: (x, y, z, the way out of the wall, which model). Front line x = fx, back wall x = ox, sides sa and sb."""
    s = 1 if ox > fx else -1
    out = [(ox, sa + .45, 0.0, -s, 0, BUCKET), (ox, sb - .6, 0.0, -s, 0, NET)]
    if blankets and k % 4 == 1:
        out.append((fx, (sa + .12 + sb - .12 - dw) / 2, 0.0, -s, 0, BLANKET_RED if k % 3 == 0 else BLANKET_NAVY))
    if bale:
        out.append((ox, (sa + sb) / 2 + .1, .055, -s, 0, BALES))
    return out


# ------------------------------------------------------------------ the models
def bucket(g):
    from stall_boards import bucket as hang
    hang(g.bm, g.uv, (g.slot("t_blue"), g.slot("t_water"), g.slot("t_iron")), (0, -.245, .98), (0, 1))


def net(g):
    """A rope net pulled tight around an uneven lump of hay, hung by its drawstring from a ring on the wall."""
    from mathutils import Vector, noise
    rnd = random.Random(7)
    top, low, out = 1.62, .98, -.245
    prof = ((0, .0), (.11, .012), (.195, .065), (.24, .15), (.243, .25), (.205, .37), (.14, .48), (.085, .56), (.045, .615), (.022, .64))
    N = 16

    def skin(a, h, lift=0.0):
        """A point of the hay's surface at angle a, height h over its lowest point."""
        for (r0, h0), (r1, h1) in zip(prof, prof[1:]):
            if h <= h1 or (r1, h1) == prof[-1]:
                t = max(0, min(1, (h - h0) / (h1 - h0)))
                r = r0 + (r1 - r0) * t
                break
        d = Vector((math.cos(a), math.sin(a), 0))
        lump = (noise.noise(d * 1.6 + Vector((3, 0, h * 5))) * .05 + noise.noise(d * 3.5 + Vector((0, 5, h * 11))) * .022) * min(1, r / .1)
        r = r + lump + lift
        y = d.y * r
        if y > 0:                                # pressed flat against the wall
            y = min(y, -out - .012 + (lift * .3))
        return Vector((d.x * r, out + y, low + h))
    hs = [h for _, h in prof]
    rows = [[skin(math.tau * k / N, h) for k in range(N)] for h in hs[1:]]
    uvs = lambda i, j: [((j + a) / N * 1.3, (hs[i + 1 + b]) / 1.05) for a, b in ((0, 0), (1, 0), (1, 1), (0, 1))]
    g.rings(rows, "t_bale", uvs=uvs)
    g.cap(rows[0], "t_bale", True)
    # the net: two sets of strands that cross and make diamonds, close together where it is drawn shut
    S, steps = 9, 12
    for way in (-1, 1):
        for q in range(S):
            pts = []
            for i in range(steps + 1):
                t = i / steps
                h = .004 + .634 * t
                pts.append(skin(math.tau * (q / S + way * .30 * t), h, .010))
            g.sweep(pts, (.0095, .0095), "t_rope_laid", 2, 4, rope=12)
    # the drawstring up to the ring, its knot and the loose end
    neck = Vector((0, out, top))
    ring = Vector((0, -.045, 1.84))
    g.sweep([neck + Vector((0, 0, -.02)), neck.lerp(ring, .5) + Vector((0, 0, -.004)), ring], (.011, .011), "t_rope_laid", 2, 6, rope=10)
    g.sweep([neck + Vector((.012, 0, .01)), neck + Vector((.016, -.012, .05)), neck + Vector((.03, -.02, .0)), neck + Vector((.045, -.05, -.1)), neck + Vector((.05, -.075, -.2))], (.009, .009), "t_rope_laid", 2, 6, rope=10)
    g.lathe([(0, -.022), (.019, -.016), (.025, 0), (.019, .016), (0, .022)], neck + Vector((0, 0, .004)), (0, 0, 1), "t_rope_laid", 8)
    g.box((0, -.004, 1.865), (.055, .008, .08), "t_iron", .002)
    loop = [Vector((.024 * math.sin(math.tau * k / 12), -.03 - .012 * math.cos(math.tau * k / 12) * .5, 1.855 + .026 * math.cos(math.tau * k / 12))) for k in range(13)]
    g.sweep(loop, (.007, .007), "t_iron", 2, 6, ends=False)
    g.sweep([(0, -.006, 1.882), (0, -.03, 1.884), (0, -.034, 1.876)], (.011, .008), "t_iron", 2, 6)
    # stalks that poke through
    for _ in range(46):
        h, a = rnd.uniform(.05, .55), rnd.uniform(math.pi * .95, math.tau * 1.025)
        p = skin(a, h, -.004)
        d = (Vector((math.cos(a), math.sin(a), 0)) * .7 + Vector((rnd.uniform(-.7, .7), rnd.uniform(-.3, .2), rnd.uniform(-1, .5)))).normalized()
        L = rnd.uniform(.03, .1)
        w = d.cross(Vector((rnd.uniform(-1, 1), rnd.uniform(-1, 1), 1))).normalized() * .0022
        e = p + d * L + Vector((0, 0, -.3 * L))
        for tri in ((p - w, p + w, e), (p + w, p - w, e)):
            g.face([g.bm.verts.new(c) for c in tri], "t_bale", False, [(.20, .3), (.205, .3), (.2, .34)])


def blanket(cloth):
    def make(g):
        """A wool stable blanket folded double over a bar that hooks on the stall front, with a pale binding along its edges."""
        from mathutils import Vector, noise
        W, bar, r = 1.22, Vector((0, -.085, 2.03)), .014
        g.rod(bar, (1, 0, 0), .011, W + .16, "t_iron", 10, .002)
        for s in (-1, 1):                        # a flat hook over the iron rail's bars at each end
            x = s * (W / 2 + .05)
            g.sweep([(x, -.085, 2.03), (x, -.05, 2.035), (x, -.02, 2.04), (x, .0, 2.04)], (.02, .006), "t_iron", 8, 8)
            g.box((x, -.018, 2.04), (.05, .006, .07), "t_iron", .001)
        NX = 18
        for layer, (front, back, lift, side) in enumerate(((.50, .44, .012, 0.0), (.525, .47, .0, .012))):
            arc = [(0, -front)] + [(0, -front * t) for t in (.955, .87, .7, .5, .25, .08)]     # down the front, from the hem up
            prof = [(-(r + lift), z) for _, z in arc]
            prof += [((r + lift) * math.cos(math.radians(a)) * -1, (r + lift) * math.sin(math.radians(a))) for a in (30, 65, 90, 115, 150)]
            prof += [((r + lift), -back * t) for t in (.08, .3, .6, .955, 1)]
            path = [0.0]
            for a, b in zip(prof, prof[1:]):
                path.append(path[-1] + math.dist(a, b))

            def spot(i, k, off):
                u = k / NX
                y, z = prof[i]
                x = (u - .5) * (W - 2 * side)
                hang = max(0, -z) / .5
                wave = (math.sin(u * 17 + layer) * .5 + noise.noise(Vector((u * 5, layer * 3, hang * .8))) * 1.6) * .021 * hang
                skew = noise.noise(Vector((u * 3, 9, layer))) * .01 * hang
                sgn = -1 if y < 0 else 1
                n = Vector((0, y, max(z, 0))).normalized()
                return bar + Vector((x, y - abs(wave) * (1 if sgn < 0 else -1) * 1.0, z + skew)) + n * off
            thick = .0055
            for off, flip in ((thick, False), (0.0, True)):
                V = [[g.bm.verts.new(spot(i, k, off)) for k in range(NX + 1)] for i in range(len(prof))]
                for i in range(len(prof) - 1):
                    for k in range(NX):
                        q = [(i, k), (i, k + 1), (i + 1, k + 1), (i + 1, k)]
                        if flip:
                            q.reverse()
                        edge = i == 0 or i == len(prof) - 2
                        g.face([V[a][b] for a, b in q], "t_linen" if edge else cloth, True, [(b / NX * W / .5, path[a] / .5) for a, b in q])
            rim = [(0, k) for k in range(NX + 1)] + [(i, NX) for i in range(1, len(prof))] + [(len(prof) - 1, k) for k in range(NX - 1, -1, -1)] + [(i, 0) for i in range(len(prof) - 2, 0, -1)]
            for a, b in zip(rim, rim[1:] + rim[:1]):
                g.face([g.bm.verts.new(p) for p in (spot(*a, 0.0), spot(*b, 0.0), spot(*b, thick), spot(*a, thick))], "t_linen" if a[0] in (0, len(prof) - 1) and b[0] == a[0] else cloth, False,
                       [(0, 0), (.1, 0), (.1, .02), (0, .02)])
    return make


def bales(g):
    from hay_bales import bale
    from mathutils import Vector
    a, b = g.slot("t_bale"), g.slot("t_rope")
    for k, (x, y, z, turn) in enumerate(((-.27, -.62, .19, .03), (.25, -.60, .19, -.05), (-.06, -.64, .565, .22))):
        bale(g.bm, g.uv, a, b, Vector((x, y, z)), math.pi / 2 + turn, (.98, .47, .375), 40 + k)


SHAPES = (bucket, net, blanket("t_stable_red"), blanket("t_stable_navy"), bales)


def build(folder):
    import bpy
    from ranch_gear import Gear
    from yard_props import work
    for name, shape in zip(MODELS, SHAPES):
        bpy.ops.wm.read_factory_settings(use_empty=True)
        ob = bpy.data.objects.new(name, bpy.data.meshes.new(name))
        bpy.context.scene.collection.objects.link(ob)

        def todo(bm, uv, names, slot):
            import bmesh
            shape(Gear(bm, uv, slot))
            bmesh.ops.dissolve_degenerate(bm, edges=[e for e in bm.edges if e.calc_length() < 3e-4], dist=3e-4)
            return len(bm.faces)
        faces = work(ob, todo)
        V = [v.co for v in ob.data.vertices]
        print("RESULT", name, faces, "faces", [(round(min(v[i] for v in V), 3), round(max(v[i] for v in V), 3)) for i in range(3)], [m.name for m in ob.data.materials])
        ob.select_set(True)
        bpy.context.view_layer.objects.active = ob
        save(os.path.join(folder, name + ".fbx"))


def save(path):
    import bpy
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH', 'EMPTY'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)


if __name__ == "__main__":
    world = os.path.abspath(sys.argv[1])
    build(os.path.join(world, "Art", "Models", "Town"))
    if "models" in sys.argv:
        sys.exit()
    import bpy, bmesh
    folder, data = os.path.join(world, "Art", "Models", "Town"), os.path.join(world, "Data", "landmarks.json")
    text = open(data).read()
    found = json.loads(text)
    marks = found["landmarks"] if isinstance(found, dict) else found
    # a row's stalls share a length and a depth: (stall length, back wall from the front line for a row that opens toward -x
    # and toward +x in Blender, door place, blankets, bales), as box_stalls is called
    ROWS = {"LM_HorseMarket": (47.56 / 12, 4.38, 4.38, 1.35, True, True), "LmEquestrian": (5.8, 7.2, 7.2, 1.35, True, True),
            "LM_ArenaHall": (3.7, 6.9, 5.45, 1.3, False, False)}
    for mark in marks:
        name = mark.get("m")
        if name not in ROWS or mark.get("kitFlat"):
            continue
        sl, deep_a, deep_b, dw, cloth, hay = ROWS[name]
        n = {"LM_HorseMarket": 12, "LmEquestrian": 10, "LM_ArenaHall": 4}[name]
        G, stalls = mark["gatesFlat"], []
        for i in range(len(G) // 8):
            hx, _, hz, _, _, _, ox_, _ = G[i * 8:i * 8 + 8]
            fx, hy, s = -hx, -hz, 1 if ox_ > 0 else -1              # the aisle is at -x in Blender when its Unity x is over 0
            sb = hy + .19
            stalls.append((fx, fx + s * (deep_a if s > 0 else deep_b), sb - sl, sb, i % n, s))
        path = os.path.join(folder, name + ".fbx")
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=path)
        zones = []                                                  # (stall, what, materials, low corner, high corner)
        for q, (fx, ox, sa, sb, k, s) in enumerate(stalls):
            sy = (sa + sb) / 2
            fix = (sa + .12 + sb - .12 - dw) / 2, sb - sa - .24 - dw
            zones += [(q, "bucket", ("t_blue", "t_iron"), (ox - s * .2 - .23, sa + .45 - .19, .84), (ox - s * .2 + .23, sa + .45 + .19, 1.26)),
                      (q, "net", ("t_hay", "g_black", "t_bale"), (ox - s * .3 - .32, sb - .6 - .3, 1.28), (ox - s * .3 + .32, sb - .6 + .3, 1.84)),
                      (q, "bale", ("t_hay", "t_bale"), (ox - s * .9 - .51, sy + .1 - .62, .055), (ox - s * .9 + .51, sy + .1 + .62, .67)),
                      (q, "blanket", ("t_red", "t_blue", "t_green"), (fx - s * .08 - .05, fix[0] - fix[1] / 2, 1.56), (fx - s * .08 + .05, fix[0] + fix[1] / 2, 2.14))]
        hit = {}
        meshes = [o for o in bpy.data.objects if o.type == 'MESH']
        for o in meshes:
            M, me = o.matrix_world, o.data
            names = [m.name.split(".")[0] for m in me.materials]
            bm = bmesh.new()
            bm.from_mesh(me)
            at = {v: M @ v.co for v in bm.verts}
            gone = []
            for f in bm.faces:
                mat = names[f.material_index]
                if mat not in ("t_blue", "t_iron", "t_hay", "t_bale", "g_black", "t_red", "t_green"):
                    continue
                P = [at[v] for v in f.verts]
                for q, what, mats, lo, hi in zones:
                    if mat in mats and all(lo[a] - .012 <= p[a] <= hi[a] + .012 for p in P for a in range(3)):
                        gone.append(f)
                        if "_Far" not in o.name:
                            hit[(q, what)] = hit.get((q, what), 0) + 1
                        break
            if gone:
                bmesh.ops.delete(bm, geom=gone, context='FACES')
                bm.to_mesh(me)
            bm.free()
            if "t_hay" in names:                                    # bedding and stacked bales: packed straw, not carpet
                if "t_bale" in names:
                    a, b = names.index("t_hay"), names.index("t_bale")
                    for p in me.polygons:
                        if p.material_index == a:
                            p.material_index = b
                    bpy.ops.object.select_all(action='DESELECT')
                    o.select_set(True)
                    bpy.context.view_layer.objects.active = o
                    bpy.ops.object.material_slot_remove_unused()
                else:
                    me.materials[names.index("t_hay")] = bpy.data.materials.get("t_bale") or bpy.data.materials.new("t_bale")
        flat = []
        for q, (fx, ox, sa, sb, k, s) in enumerate(stalls):
            things = kit(fx, ox, sa, sb, k, dw, cloth, hay and (q, "bale") in hit)
            want = {"bucket", "net"} | ({"blanket"} if cloth and k % 4 == 1 else set())
            if not all((q, w) in hit for w in want):
                print("MISSING", name, "stall", q, [w for w in want if (q, w) not in hit])
            for x, y, z, ax, ay, which in things:
                flat += [round(v, 3) + 0.0 for v in (-x, z, -y, -ax, -ay, which)]
        mark["kitFlat"] = flat
        for o in bpy.data.objects:
            o.select_set(True)
        bpy.context.view_layer.objects.active = meshes[0]
        save(path)
        print("RESULT", name, len(stalls), "stalls", len(flat) // 6, "things, faces taken out", sum(hit.values()))
    with open(data, "w") as f:
        f.write(json.dumps(found, **({"indent": 1} if "\n" in text[:200] else {"separators": (",", ":")} if '": ' not in text[:200] else {})))
