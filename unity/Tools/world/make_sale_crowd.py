"""The people watching the sale from the stands of the City Horse Market's sale hall (B1388).

Run from unity/ (Blender's bpy module):
  python -I Tools/world/make_sale_crowd.py
The same seated townsfolk as the Majestic Cinema's audience (Tools/world/make_moviegoers.py, whose code this file
borrows, and whose picture town_moviegoers_diff.jpg and material t_crowd_skin it shares), hands in the lap, set on the
plank seats that sale_hall() of build_horse_market.py builds, facing the ring. Writes
Assets/World/Art/Models/Town/SaleCrowd.fbx in the market model's own space: Crowd_a_0 and Crowd_a_1 are the bodies of
two groups (the second is left out on the oldest iPads) and Head_a_0_07 is one head, which turns about its neck
(World.CinemaCrowd moves them; World.SaleCrowd shows them in sale hours).
The Rocketbox models and textures are MIT licensed (Assets/People/Art/ROCKETBOX_LICENSE.md).
"""
import math, os, random, sys
HERE = os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(HERE, "make_moviegoers.py")).read().rsplit("\nmain()", 1)[0])

RUN, RISE, ROWS, EACH = 0.85, 0.45, 6, 0.8
PEOPLE_IN_ALL = 44


def planks():
    """Every row of every stand: (seat points, seat top, the turn that faces the ring), as sale_hall() lays them."""
    rows = []
    for xa, xb, face in ((-55.45, -50.35, "+x"), (-25.65, -20.55, "-x")):
        for k in range(ROWS):
            x = xb - RUN * (k + 0.5) + RUN * 0.3 if face == "+x" else xa + RUN * (k + 0.5) - RUN * 0.3
            n = int(14.2 / EACH)                       # as seats_along() of build_town_art.py spreads the sit points
            rows.append(([(x, -15.6 + (i + 0.5) * 14.2 / n) for i in range(n)], RISE * (k + 1) + 0.06,
                         math.pi / 2 if face == "+x" else -math.pi / 2, k))
    for xa, xb in ((-44.5, -39.5), (-36.5, -31.5)):
        for k in range(ROWS):
            y = -15.9 - RUN * (k + 0.5) + RUN * 0.3
            n = int(4.2 / EACH)
            rows.append(([(xa + 0.4 + (i + 0.5) * 4.2 / n, y) for i in range(n)], RISE * (k + 1) + 0.06, math.pi, k))
    return rows


def watchers(rnd):
    rows = planks()
    rnd.shuffle(rows)
    rows.sort(key=lambda r: r[3] == 0)                 # the row at the floor fills last: you walk along it
    seated, deck, half = [], [], [0, 0]
    for places, top, turn, k in rows:
        if len(seated) >= PEOPLE_IN_ALL:
            break
        size = min(rnd.choice((1, 2, 2, 3, 3, 4)), len(places) - 2)
        start = rnd.randrange(1, len(places) - size)
        group = 0 if half[0] <= half[1] else 1
        half[group] += size
        for q in range(size):
            child = size >= 3 and 0 < q < size - 1 and rnd.random() < 0.5
            pool = CHILDREN if child else WOMEN + MEN
            left = [n for n in deck if n in pool]
            if not left:
                fresh = pool[:]
                rnd.shuffle(fresh)
                deck += fresh
                left = fresh
            name = left[0]
            deck.remove(name)
            seated.append((places[start + q], top, turn, group, name))
    return seated


def sale_main():
    seated = watchers(random.Random(1388))

    class Low:
        pass

    class Item:
        def __init__(self, **kw):
            self.__dict__.update(kw)
    kept = {}
    for name in sorted({s[4] for s in seated}):
        pieces, mats, neck = busts.seated(name, POSES["lap"], HEAD_TRIS, BODY_TRIS)
        got = []
        for low, head in pieces:
            p = Low()
            p.vertices = [Item(co=v.co.copy()) for v in low.vertices]
            p.uv_layers = Item(active=Item(data=[Item(uv=tuple(d.uv)) for d in low.uv_layers.active.data]))
            p.loop_triangles = [Item(vertices=tuple(t.vertices), loops=tuple(t.loops)) for t in low.loop_triangles]
            got.append(p)
        kept[name] = (got[0], got[1], neck.copy())
        print("RESULT person", name, len(got[0].loop_triangles), len(got[1].loop_triangles))
    bpy.ops.wm.read_factory_settings(use_empty=True)
    heads, made = {}, []
    bodies = [Piece("Crowd_a_%d" % g) for g in (0, 1)]
    rnd = random.Random("sale")
    for n, ((x, y), top, turn, group, name) in enumerate(seated):
        head, body, neck = kept[name]
        i = PEOPLE.index(name)
        s = rnd.uniform(0.95, 1.03)
        t = turn + rnd.uniform(-0.1, 0.1)
        fx, fy = math.sin(turn), -math.cos(turn)       # the way they look
        M = Matrix.Translation((x + 0.06 * fx, y + 0.06 * fy, top + 0.1)) @ Matrix.Rotation(t, 4, 'Z') @ Matrix.Scale(s, 4)
        bodies[group].add(body, M, uv_cell(i, False))
        if name not in heads:
            p = Piece("Face_" + name[3:])
            p.add(head, Matrix.Translation(-neck), uv_cell(i, True))
            heads[name] = p.done()
        ob = bpy.data.objects.new("Head_a_%d_%02d" % (group, n), heads[name])
        ob.matrix_world = M @ Matrix.Translation(neck)
        made.append(ob)
    for p in bodies:
        made.append(bpy.data.objects.new(p.name, p.done()))
    print("RESULT stands", len(seated), "people,", sum(1 for q in seated if q[3] == 0), "on every device")
    for ob in made:
        bpy.context.scene.collection.objects.link(ob)
        ob.select_set(True)
    bpy.context.view_layer.objects.active = made[0]
    if "--blend" in sys.argv:
        bpy.ops.wm.save_as_mainfile(filepath=sys.argv[sys.argv.index("--blend") + 1])
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "Models", "Town", "SaleCrowd.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    print("RESULT model SaleCrowd tris", sum(len(o.data.polygons) for o in made))


sale_main()
