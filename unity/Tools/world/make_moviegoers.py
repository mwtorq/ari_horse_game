"""The seated audience of the Majestic Cinema's two halls (B1806), made from the game's own Rocketbox townsfolk.

User, Dec 27, 2026: "there need to be people sitting in the theatre when watching movies at Majestic Cinema".

Run from unity/ (Blender's bpy module):
  python -I Tools/world/make_moviegoers.py
Poses each of PEOPLE on a cinema chair (Tools/theater/make_crowd_busts.py does the posing) with the hands in the lap,
round a tub of popcorn, or taking a bite, and seats them in the chairs film_hall() of build_landmarks.py builds. Writes
- Assets/World/Art/Models/Town/CinemaCrowd.fbx, in the cinema model's own space: for each hall (a, b) and each of two
  groups (0 on every device, 1 left out on the oldest iPads) one mesh of bodies, Crowd_a_0, and one object per head,
  Head_a_0_07, which turns about the bottom of its neck (World.CinemaCrowd moves them);
- Assets/World/Art/Textures/Town/town_moviegoers_diff.jpg, everyone's face and clothes, so one material draws them all.
At most one party sits in a block of chairs of a row, so every free chair can be walked to from one of its ends.
The Rocketbox models and textures are MIT licensed (Assets/People/Art/ROCKETBOX_LICENSE.md).
"""
import math, os, random, sys
import bpy, bmesh
from mathutils import Matrix, Vector
from PIL import Image

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "theater"))
import make_crowd_busts as busts

WOMEN = ["RB_Female_Adult_01", "RB_Female_Adult_02", "RB_Female_Adult_04", "RB_Female_Adult_07", "RB_Female_Adult_08",
         "RB_Female_Adult_12", "RB_Female_Adult_14", "RB_Female_Adult_17"]
MEN = ["RB_Male_Adult_01", "RB_Male_Adult_02", "RB_Male_Adult_04", "RB_Male_Adult_06", "RB_Male_Adult_09",
       "RB_Male_Adult_12", "RB_Male_Adult_14", "RB_Male_Adult_16"]
CHILDREN = ["RB_Female_Child_01", "RB_Female_Child_02", "RB_Male_Child_01", "RB_Male_Child_02"]
PEOPLE = WOMEN + MEN + CHILDREN
HEAD_TRIS, BODY_TRIS = 750, 900                # you sit beside them, so they carry more than the Grand Theater's house
SIZE, HEAD, BODY = 2048, 384, 204              # the picture, and its squares for a head (5 a row) and for clothes (10 a row)
LAP = ((0.1, -0.25, -1), (-0.12, -1, -0.35))
TUB = ((0.12, -0.12, -1), (-0.42, -1, 0.02))    # a hand on the side of the tub
BITE = ((0.05, -0.75, -0.75), (-0.55, -0.32, 0.86))  # the other hand on its way up to the mouth
POSES = {"lap": (LAP, LAP), "tub": (TUB, TUB), "bite": (TUB, BITE)}
SEAT = 0.485                                    # the top of a cinema chair's cushion over the floor
PEOPLE_A_HALL = 45
OUT = os.path.join("Assets", "World", "Art")


def uv_cell(i, head):
    x, y, s = ((i % 5) * HEAD, (i // 5) * HEAD, HEAD) if head else ((i % 10) * BODY, 4 * HEAD + (i // 10) * BODY, BODY)
    return x, y, s


def picture():
    sheet = Image.new("RGB", (SIZE, SIZE), (40, 36, 34))
    for i, name in enumerate(PEOPLE):
        rb = RB[name]
        for head in (True, False):
            x, y, s = uv_cell(i, head)
            f = os.path.join(busts.PTEX, "RB_%s_%s_col.jpg" % (rb, "head" if head else "body"))
            sheet.paste(Image.open(f).convert("RGB").resize((s, s), Image.LANCZOS), (x, y))
    sheet.save(os.path.join(OUT, "Textures", "Town", "town_moviegoers_diff.jpg"), quality=90)


def chairs():
    """Every chair, as film_hall() sets them: {hall: [(row, block, [(x, y), ...]), ...]}, the row counted from the door."""
    out = {}
    for hall, side in (("a", -1), ("b", 1)):
        x0, x1 = (-12.6, -0.2) if side < 0 else (0.2, 12.6)
        door, blocks = side * 6.0, []
        for r in range(10):
            for b, (lo, hi) in enumerate(((x0 + 1.15, door - 0.95), (door + 0.95, x1 - 1.15))):
                k = int((hi - lo) / 0.55)
                first = (lo + hi) / 2 - (k - 1) * 0.275
                blocks.append((r, b, [(first + q * 0.55, -1.9 + r * 1.3) for q in range(k)]))
        out[hall] = blocks
    return out


def parties(blocks, rnd):
    """Who sits where: one party of 1 to 5 in some of the blocks, families with a child between grown-ups."""
    pick = blocks[:]
    rnd.shuffle(pick)
    pick.sort(key=lambda b: b[0] == 9)          # the front row fills last
    seated, deck, half = [], [], [0, 0]
    while pick and len(seated) < PEOPLE_A_HALL:
        row, _, places = pick.pop(0)
        size = min(rnd.choice((2, 2, 3, 3, 3, 4, 4, 5)), len(places) - 2)
        start = rnd.randrange(0, len(places) - size + 1)
        group = 0 if half[0] <= half[1] else 1
        half[group] += size
        for q in range(size):
            child = size >= 3 and 0 < q < size - 1 and rnd.random() < 0.7
            pool = CHILDREN if child else WOMEN + MEN
            left = [n for n in deck if n in pool]
            if not left:
                fresh = pool[:]
                rnd.shuffle(fresh)
                deck += fresh
                left = fresh
            name = left[0]
            deck.remove(name)
            pose = "lap" if rnd.random() < 0.65 else "tub"
            if pose == "tub" and not child and sum(1 for p in seated if p[3] == "bite") < 4 and seated and seated[-1][3] != "bite" and rnd.random() < 0.35:
                pose = "bite"
            seated.append((places[start + q], group, name, pose))
    return seated


class Piece:
    def __init__(self, name):
        self.name, self.bm = name, bmesh.new()
        self.uv = self.bm.loops.layers.uv.new("UVMap")
        self.tubs = 0

    def add(self, low, M, cell):
        x, y, s = cell
        verts = [self.bm.verts.new(M @ v.co) for v in low.vertices]
        uvs = low.uv_layers.active.data
        for t in low.loop_triangles:
            try:
                f = self.bm.faces.new([verts[v] for v in t.vertices])
            except ValueError:
                continue                         # the same three corners twice
            f.smooth = True
            for l, k in zip(f.loops, t.loops):
                u, v = (min(max(c, 0.0), 1.0) * 0.98 + 0.01 for c in uvs[k].uv)
                l[self.uv].uv = ((x + u * s) / SIZE, 1 - (y + (1 - v) * s) / SIZE)

    def tub(self, M):
        """A striped paper tub of popcorn, standing in the lap."""
        n, lo, hi, h = 16, 0.058, 0.082, 0.19
        ring = lambda r, z: [self.bm.verts.new(M @ Vector((r * math.cos(2 * math.pi * k / n), r * math.sin(2 * math.pi * k / n), z))) for k in range(n)]
        a, b = ring(lo, 0), ring(hi, h)
        for k in range(n):
            self.bm.faces.new((a[k], a[(k + 1) % n], b[(k + 1) % n], b[k])).material_index = 1 + (k // 2) % 2
        self.bm.faces.new(a[::-1]).material_index = 2
        rnd = random.Random(self.tubs)
        self.tubs += 1
        for k in range(26):                      # the popped corn on top
            t, r = rnd.uniform(0, 6.283), hi * 0.86 * math.sqrt(rnd.random())
            at = Matrix.Translation((r * math.cos(t), r * math.sin(t), h + 0.022 * (1 - (r / hi) ** 2))) @ Matrix.Rotation(rnd.uniform(0, 3), 4, (0.6, 0.5, 0.62))
            for f in bmesh.ops.create_icosphere(self.bm, subdivisions=1, radius=rnd.uniform(0.013, 0.02), matrix=M @ at)["verts"]:
                for g in f.link_faces:
                    g.material_index = 3

    def done(self):
        me = bpy.data.meshes.new(self.name)
        self.bm.normal_update()
        self.bm.to_mesh(me)
        self.bm.free()
        for mat in ("t_crowd_skin",) + (("t_red", "t_white", "g_cream") if self.tubs else ()):
            me.materials.append(bpy.data.materials.get(mat) or bpy.data.materials.new(mat))
        return me


RB = {}


def main():
    want, halls = {}, {}
    for k, (hall, blocks) in enumerate(chairs().items()):
        halls[hall] = parties(blocks, random.Random(1806 + k))
        for _, _, name, pose in halls[hall]:
            want.setdefault(name, set()).add(pose)
    # seated() starts Blender afresh for each person, so the posed pieces are kept as plain numbers
    class Low:
        pass
    class Item:
        def __init__(self, **kw):
            self.__dict__.update(kw)
    kept = {}
    for name in PEOPLE:
        for pose in sorted(want.get(name, ())) or ["lap"]:
            pieces, mats, neck = busts.seated(name, POSES[pose], HEAD_TRIS, BODY_TRIS)
            RB[name] = mats[0].split("_")[0]
            got = []
            for low, head in pieces:
                p = Low()
                p.vertices = [Item(co=v.co.copy()) for v in low.vertices]
                p.uv_layers = Item(active=Item(data=[Item(uv=tuple(d.uv)) for d in low.uv_layers.active.data]))
                p.loop_triangles = [Item(vertices=tuple(t.vertices), loops=tuple(t.loops)) for t in low.loop_triangles]
                got.append(p)
            kept[name, pose] = (got[0], got[1], neck.copy())
            print("RESULT person", name, pose, len(got[0].loop_triangles), len(got[1].loop_triangles), [round(c, 2) for c in neck])
    picture()
    bpy.ops.wm.read_factory_settings(use_empty=True)
    heads, made = {}, []
    for hall, seated in halls.items():
        bodies = [Piece("Crowd_%s_%d" % (hall, g)) for g in (0, 1)]
        rnd = random.Random(hall)
        for n, ((x, y), group, name, pose) in enumerate(seated):
            head, body, neck = kept[name, pose]
            i = PEOPLE.index(name)
            s = rnd.uniform(0.95, 1.03)
            M = Matrix.Translation((x, y + 0.06, SEAT + 0.1)) @ Matrix.Rotation(math.pi + rnd.uniform(-0.08, 0.08), 4, 'Z') @ Matrix.Scale(s, 4)
            bodies[group].add(body, M, uv_cell(i, False))
            if pose != "lap":
                bodies[group].tub(M @ Matrix.Translation((0, -0.32 if name not in CHILDREN else -0.24, 0.07)))
            if name not in heads:                # one mesh per face, shared by everyone who wears it
                p = Piece("Face_" + name[3:])
                p.add(head, Matrix.Translation(-neck), uv_cell(i, True))
                heads[name] = p.done()
            ob = bpy.data.objects.new("Head_%s_%d_%02d" % (hall, group, n), heads[name])
            ob.matrix_world = M @ Matrix.Translation(neck)
            made.append(ob)
        for p in bodies:
            made.append(bpy.data.objects.new(p.name, p.done()))
        if "--who" in sys.argv:
            print("RESULT who", [(q[2][3:], q[3], round(q[0][0], 2), round(q[0][1], 2)) for q in seated])
        print("RESULT hall", hall, len(seated), "people,", sum(1 for q in seated if q[1] == 0), "on every device,",
              sum(1 for q in seated if q[3] != "lap"), "with popcorn")
    for ob in made:
        bpy.context.scene.collection.objects.link(ob)
        ob.select_set(True)
    bpy.context.view_layer.objects.active = made[0]
    if "--blend" in sys.argv:
        bpy.ops.wm.save_as_mainfile(filepath=sys.argv[sys.argv.index("--blend") + 1])
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "Models", "Town", "CinemaCrowd.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    print("RESULT model CinemaCrowd tris", sum(len(o.data.polygons) for o in made))


main()
