"""The "how this game was made" exhibit on the middle floor of the Observation Tower (B1717).

Run from unity/ (Blender's bpy module, Python 3.11):
  python -I Tools/world/build_exhibit.py -- /tmp/none Assets/World/Data Assets/World/Art [--preview DIR]
Writes Assets/World/Art/Models/Town/LmTowerExhibit.fbx (everything that stands on the floor; the floor's own walls,
windows and doors are part of the tower, lm_obstower_in in build_landmarks.py), its seats in seats.json, and
Assets/World/Data/exhibit.json: where every panel and screen hangs, for WorldExhibitBuilder.cs.
The panels' pictures and words come from make_exhibit.py.

Here x is east, y is north and z is up from the exhibit's floor; a bearing a is (sin a, cos a), as in obs_deck().
The horses are the game's own paint horse ("Horse" by henrysteve973, CC BY 4.0, credited in THIRD_PARTY_NOTICES.md).
"""
import json, math, os, sys, zlib
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
PREVIEW = sys.argv[sys.argv.index("--preview") + 1] if "--preview" in sys.argv else None
if PREVIEW:
    i = sys.argv.index("--preview")
    del sys.argv[i:i + 2]
_src = open(os.path.join(HERE, "build_landmarks.py")).read()
_src = _src[:_src.rindex("\nmain()")]
_ns = {"__file__": os.path.join(HERE, "build_landmarks.py"), "__name__": "build_landmarks"}
exec(compile(_src, "build_landmarks.py", "exec"), _ns)
Mesh, export, clear, text, chair, slab_bench, DATA = (_ns[k] for k in ("Mesh", "export", "clear", "text", "chair", "slab_bench", "DATA"))
_text = text


def text(*a, font="marcellus", **k):
    _text(*a, font=font, **k)


_ns["MIN_HGT"] = 0.03               # small plates here are read from close by; the panels carry the words
HORSE = "Assets/Ranch/Art/Models/PaintHorse.fbx"
BAY = 2 * math.pi / 28
R_WALL = 11.5
UNITS = []                       # (object) everything exported
PANELS, SCREENS = [], []
_ns["_ns"]["UVS"].update({"x_grass": 0.6, "x_sand": 0.6, "x_snow": 0.6, "x_redrock": 0.6, "x_rock": 0.6})


def at(r, deg, z=0.0):
    a = math.radians(deg)
    return Vector((math.sin(a) * r, math.cos(a) * r, z))


class Turned:
    """Draws into a mesh as if standing at a spot of the room: u to the right, v away from someone who looks at it from
    the core, so v = 0 is the exhibit's middle and the front is toward -v."""
    def __init__(self, m, r, deg):
        self.m, self.o, self.yaw = m, at(r, deg), -math.radians(deg)
        self.M = Matrix.Translation(self.o) @ Matrix.Rotation(self.yaw, 4, 'Z')

    def p(self, u, v, z=0.0):
        return tuple(self.M @ Vector((u, v, z)))

    def box(self, mat, c, s, tilt=0.0, turn=0.0):
        self.m.box(mat, self.p(*c), s, rot=(tilt, 0, self.yaw + turn))

    def cyl(self, mat, c, r0, h, **k):
        self.m.cyl(mat, self.p(*c), r0, h, **k)

    def beam(self, mat, a, b, w, t=None):
        self.m.beam(mat, self.p(*a), self.p(*b), w, t)


def picture(kind, name, pos, faces, w, h, tilt=0.0):
    """A panel's or screen's picture. faces: the bearing it looks toward; tilt: degrees it leans back."""
    (PANELS if kind == "panel" else SCREENS).append(
        {"id": name, "x": round(-pos[0], 4), "y": round(pos[2], 4), "z": round(-pos[1], 4),
         "face": round((faces + 180) % 360, 2), "tilt": tilt, "w": w, "h": h})


def frame(T, z, w, h, face, pw, ph, back, mat="t_goldleaf", front=-1):
    """Four bars round a picture of pw x ph, w x h over all: from the board at v = back out to v = face. Nothing gold
    lies behind the picture, which hangs a finger's width off its board: thin layers flicker through each other from
    across the room."""
    bu, bz, d, c = (w - pw) / 2 + 0.004, (h - ph) / 2 + 0.004, abs(face - back) + 0.004, (face + back) / 2 - front * 0.002
    for s in (-1, 1):
        T.box(mat, (s * (w - bu) / 2, c, z), (bu, d, h))
        T.box(mat, (0, c, z + s * (h - bz) / 2), (w - 2 * bu, d, bz))


def done(m, smooth=False, solid=True):
    ob = m.finish(recalc="out")
    if not solid:
        ob.name = ob.data.name = ob.name + "_Bare"           # WorldExhibitBuilder gives these no collider
    UNITS.append(ob)
    return ob


# ------------------------------------------------------------------ the room
def room():
    # an oak floor over the tower's stone one, in four parts so each is lit by the lamps over it
    for q in range(4):
        m = Mesh("Floor%d" % q)
        n = 14
        for k in range(n):
            a0, a1 = 90 * q + 90 * k / n, 90 * q + 90 * (k + 1) / n
            for r0, r1, mat in ((2.6, 3.1, "t_marble_slate"), (3.1, 5.0, "t_parquet"), (5.0, 8.7, "t_marble_slate"), (8.7, 11.46, "t_parquet")):
                m.poly(mat, [at(r0, a0, 0.012), at(r0, a1, 0.012), at(r1, a1, 0.012), at(r1, a0, 0.012)][::-1])
            for r in (3.1, 5.0, 8.7):
                m.poly("t_goldleaf", [at(r - 0.02, a0, 0.015), at(r - 0.02, a1, 0.015), at(r + 0.02, a1, 0.015), at(r + 0.02, a0, 0.015)][::-1])
        ob = m.finish(recalc=False)
        for p in ob.data.polygons:
            if p.normal.z < 0:
                p.flip()
        ob.name = ob.data.name = "Floor%d_Bare" % q
        UNITS.append(ob)
    # the wall between the windows: plaster over an oak dado, a panel and its lamp on each
    walls = ["idea", "engine", "models", "horses", "gaits", "people", "map", "ground", "look", "city", "sound", "tests", "devices", "thanks"]
    order = [12, 10, 8, 6, 4, 2, 0, 26, 24, 22, 20, 18, 16, 14]          # bays, in the way you read them: to the right along the wall
    for q in range(4):
        m = Mesh("Walls%d" % q)
        for k in range(28):
            deg = math.degrees((k + 0.5) * BAY)
            if int(deg // 90) != q:
                continue
            T = Turned(m, R_WALL, deg)
            side = 2 * R_WALL * math.tan(BAY / 2)
            T.box("t_wood", (0, -0.03, 0.33), (side - 0.02, 0.05, 0.66))
            T.box("t_wood_old", (0, -0.045, 0.69), (side, 0.09, 0.06))
            T.box("t_wood_old", (0, -0.045, 0.07), (side, 0.07, 0.14))
            T.box("t_trim", (0, -0.05, 4.22), (side, 0.12, 0.18))
            if k % 2:
                continue
            T.box("x_wall", (0, -0.02, 2.42), (side - 0.02, 0.04, 3.4))
            name = walls[order.index(k)]
            T.box("t_wood_old", (0, -0.065, 1.72), (2.0, 0.05, 1.34))
            frame(T, 1.72, 1.92, 1.284, -0.125, 1.86, 1.2237, -0.09)
            c = T.p(0, -0.112, 1.72)
            picture("panel", name, c, deg + 180, 1.86, 1.2237)
            T.beam("t_iron", (0, -0.05, 2.62), (0, -0.32, 2.62), 0.025)
            T.box("t_iron", (0, -0.34, 2.6), (1.3, 0.09, 0.05))
            T.box("lamp_bulb", (0, -0.34, 2.572), (1.24, 0.05, 0.008))
        done(m)
    # lights on a track under the ceiling
    m = Mesh("Track")
    for k in range(28):
        a = math.degrees(k * BAY)
        m.beam("t_iron", at(6.9, a, 4.18), at(6.9, a + math.degrees(BAY), 4.18), 0.05)
        if k % 2 == 0:
            p = at(6.9, a, 3.98)
            m.cyl("g_black", tuple(p), 0.075, 0.2, sides=10)
            m.cyl("lamp_bulb", (p.x, p.y, p.z - 0.004), 0.06, 0.006, sides=10)
    ob = done(m, solid=False)
    # benches under four windows
    for k in (3, 11, 17, 25):
        deg = math.degrees((k + 0.5) * BAY)
        m = Mesh("Bench%d" % k)
        T = Turned(m, R_WALL - 0.42, deg)
        T.box("g_leather", (0, 0, 0.45), (1.7, 0.44, 0.08))
        T.box("t_wood", (0, 0, 0.39), (1.74, 0.48, 0.05))
        for u in (-0.7, 0.7):
            T.box("t_iron", (u, 0, 0.19), (0.05, 0.36, 0.36))
            T.box("t_iron", (u, 0, 0.02), (0.07, 0.42, 0.02))
        f = at(1, deg)
        a, b = T.p(-0.82, 0), T.p(0.82, 0)
        _ns["seats_along"](a[0], a[1], b[0], b[1], 0.49, -f.x, -f.y, d=0.44, h=0.49, back=False)
        done(m)


def core():
    """The timeline round the elevator shaft: eight panels, reading to the right from the elevator doors."""
    m = Mesh("Timeline")
    for i, deg in enumerate((125, 98, 71, 44, 316, 289, 262, 235)):
        a = math.radians(deg)
        T = Turned(m, 2.72, deg + 180)                      # T's front looks away from the core here
        T.o = at(2.72, deg)
        T.M = Matrix.Translation(T.o) @ Matrix.Rotation(-math.radians(deg + 180), 4, 'Z')
        T.box("t_wood_old", (0, 0, 1.6), (1.27, 0.05, 1.05))
        frame(T, 1.6, 1.24, 1.024, -0.058, 1.2, 0.984, -0.025)
        c = T.p(0, -0.046, 1.6)
        picture("panel", "time%d" % (i + 1), c, deg, 1.2, 0.984)
        T.box("t_iron", (0, 0, 1.0), (1.27, 0.07, 0.05))
        T.box("t_goldleaf", (0, -0.04, 1.0), (0.06, 0.03, 0.09))
    done(m)
    m = Mesh("Signs")
    for deg, word in ((125, "THE TIMELINE"),):
        p = at(2.82, deg, 2.42)
        m.box("g_black", tuple(p), (1.5, 0.16, 0.26), rot=(0, 0, -math.radians(deg + 180)))
        q = at(2.905, deg, 2.42)
        text(m, word, q.x, q.y, q.z, 0.12, "g_gold", depth=0.012, yaw=-math.radians(deg + 180))
    done(m, solid=False)


def lectern(m, name, r, deg, du=0.0):
    """A slanted label in front of an exhibit, toward the core."""
    T = Turned(m, r, deg)
    lean, z = math.radians(32), 0.66
    T.box("t_iron", (du, 0, z / 2 - 0.02), (0.07, 0.05, z - 0.04))
    T.box("t_iron", (du, 0, 0.012), (0.42, 0.3, 0.024))
    T.box("t_wood_old", (du, -0.02, z), (0.72, 0.5, 0.03), tilt=lean)
    c = Vector((du, -0.02 - math.sin(lean) * 0.018, z + math.cos(lean) * 0.018))
    picture("panel", name, T.p(*c), deg + 180, 0.675, 0.45, tilt=58.0)


def arc_block(m, mat, r0, r1, a0, a1, z0, z1):
    """A piece of a ring from bearing a0 to a1: a curved shelf is made of these, with no gaps between them."""
    c = [at(r0, a0), at(r0, a1), at(r1, a1), at(r1, a0)]
    lo, hi = [Vector((p.x, p.y, z0)) for p in c], [Vector((p.x, p.y, z1)) for p in c]
    m.poly(mat, lo)
    m.poly(mat, hi[::-1])
    for i in range(4):
        j = (i + 1) % 4
        m.poly(mat, [lo[i], hi[i], hi[j], lo[j]])


def plinth(T, w, d, h, mat="t_trim", top="t_plaster"):
    T.box("t_iron", (0, 0, 0.04), (w - 0.1, d - 0.1, 0.08))
    T.box(mat, (0, 0, h / 2 + 0.02), (w, d, h - 0.08))
    T.box(top, (0, 0, h - 0.02), (w + 0.05, d + 0.05, 0.04))


# ------------------------------------------------------------------ the horse in its stages
def tris(me):
    return sum(len(p.vertices) - 2 for p in me.polygons)


def thin(me, want):
    ob = bpy.data.objects.new("t", me)
    bpy.context.scene.collection.objects.link(ob)
    n = tris(me)
    if n > want:
        mod = ob.modifiers.new("d", "DECIMATE")
        mod.ratio = want / n
    dg = bpy.context.evaluated_depsgraph_get()
    out = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
    bpy.data.objects.remove(ob)
    return out


HAIR, COAT, EYE, SHOE, SADDLE, BRIDLE = "Object_119", "Object_121", "Object_117", "Object_113", "Object_115", "Object_12"


def horse_poses():
    """The paint horse's meshes and joints in a standing pose and at eight moments of its gallop."""
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=HORSE)
    new = [o for o in bpy.data.objects if o not in before]
    arm = next(o for o in new if o.type == "ARMATURE")
    sc = bpy.context.scene

    def take(action, frame, parts, joints=False):
        arm.animation_data.action = bpy.data.actions["PaintHorse|PaintHorse|" + action]
        sc.frame_set(int(frame), subframe=frame - int(frame))
        bpy.context.view_layer.update()
        dg = bpy.context.evaluated_depsgraph_get()
        out = {}
        for n in parts:
            src = next(o for o in new if o.name.split(".")[0] == n)
            ev = src.evaluated_get(dg)
            me = bpy.data.meshes.new_from_object(ev)
            me.transform(ev.matrix_world)
            out[n] = me
        if joints:
            W = arm.matrix_world
            out["joints"] = [(b.name, W @ b.head, W @ b.tail, b.parent.name if b.parent else None) for b in arm.pose.bones]
        return out
    every = (COAT, HAIR, EYE, SHOE, SADDLE, BRIDLE)
    stand = take("Idle", 1, every, True)
    run = [take("Gallop", 1 + 23 * i / 8, (COAT, HAIR, SADDLE, BRIDLE)) for i in range(8)]
    for o in new:
        bpy.data.objects.remove(o)
    return stand, run


def put(name, meshes, M, smooth=True):
    """One object from (mesh, material) parts, moved by M."""
    bm = bmesh.new()
    mats = []
    out = bpy.data.meshes.new(name)
    for me, mat in meshes:
        me = me.copy()
        me.transform(M)
        if mat not in mats:
            mats.append(mat)
        k = mats.index(mat)
        while len(me.uv_layers) > 1:
            me.uv_layers.remove(me.uv_layers[-1])
        if me.uv_layers:
            me.uv_layers[0].name = "UVMap"
        for p in me.polygons:
            p.material_index = k
            p.use_smooth = smooth
        bm.from_mesh(me)
    bm.to_mesh(out)
    bm.free()
    for mat in mats:
        out.materials.append(bpy.data.materials.get(mat) or bpy.data.materials.new(mat))
    ob = bpy.data.objects.new(name, out)
    bpy.context.scene.collection.objects.link(ob)
    UNITS.append(ob)
    return ob


def wires(me, w):
    """The edges of a mesh as thin three-sided rods."""
    v, f = [], []
    co = [p.co.copy() for p in me.vertices]
    for e in me.edges:
        a, b = co[e.vertices[0]], co[e.vertices[1]]
        d = b - a
        if d.length < 1e-5:
            continue
        s = d.normalized().orthogonal().normalized()
        t = d.normalized().cross(s)
        n = len(v)
        for c in (a, b):
            for k in range(3):
                q = 2 * math.pi * k / 3
                v.append(c + (s * math.cos(q) + t * math.sin(q)) * w)
        for k in range(3):
            j = (k + 1) % 3
            f.append((n + k, n + j, n + 3 + j, n + 3 + k))
    out = bpy.data.meshes.new("w")
    out.from_pydata([tuple(p) for p in v], [], f)
    out.uv_layers.new(name="UVMap")
    return out


def bones(joints, w):
    """The rig: a tapered rod for each bone and a ball for each joint of the legs, back, neck and head."""
    m = Mesh("rig")
    keep = [j for j in joints if not any(s in j[0] for s in ("Hair", "Eye", "Lip", "Nose", "Ear", "_end", "Stirrup", "root", "Tail_04", "Neck_01_07_", "Stomach"))]
    heads = {n: h for n, h, _, _ in keep}
    for n, h, t, parent in keep:
        if parent in heads and (heads[parent] - h).length > 0.02:
            _ns["rod"](m, "x_bone", heads[parent], h, w * 1.25, w * 0.6, sides=7)
        _ns["ball"](m, "t_goldleaf", h.x, h.y, h.z, w * 1.7, sides=8)
    return m.finish(recalc=True)


def horses(stand, run):
    clay = lambda me: (me, "x_clay")
    lo = min(v.co.z for v in stand[SHOE].vertices)
    mid = sum((v.co for v in stand[COAT].vertices), Vector()) / len(stand[COAT].vertices)
    m = Mesh("HorsePlinth")
    T = Turned(m, 7.1, 270)
    W, H, S = 5.4, 0.55, 0.56
    plinth(T, W, 1.0, H, mat="x_wall")
    for u in (-1.35, 0, 1.35):
        T.box("t_goldleaf", (u, 0, H + 0.002), (0.012, 0.98, 0.006))
    for i, word in enumerate(("WIRE AND BONES", "CLAY", "COAT", "FINISHED")):
        q = T.p(-2.02 + 1.35 * i, -0.515, H * 0.62)
        text(m, word, *q, 0.075, "t_goldleaf", depth=0.01, yaw=T.yaw)
    lectern(m, "horse", 5.95, 270, du=-0.67)
    done(m)
    for i in range(4):
        c = T.p(-2.02 + 1.35 * i, 0, H)
        # the horse's nose is toward -y: turn it to look along the plinth, to the right
        M = Matrix.Translation(c) @ Matrix.Rotation(T.yaw + math.radians(90), 4, 'Z') @ Matrix.Scale(S, 4) @ Matrix.Translation((-mid.x, -mid.y, -lo))
        if i == 0:
            low = thin(stand[COAT], 1500)
            rig = bones(stand["joints"], 0.022)
            rme = rig.data
            bpy.data.objects.remove(rig)
            put("HorseWire_Bare", [(wires(low, 0.0035), "x_wire")], M, smooth=False)
            ob = bpy.data.objects.new("HorseRig_Bare", rme)
            rme.transform(M)
            bpy.context.scene.collection.objects.link(ob)
            UNITS.append(ob)
        elif i == 1:
            put("HorseClay_Bare", [clay(thin(stand[COAT], 5000))], M)
        elif i == 2:
            put("HorseCoat_Bare", [(thin(stand[COAT], 7000), "x_coat"), (stand[EYE], "x_eye"), (stand[SHOE], "x_shoe")], M)
        else:
            put("HorseDone_Bare", [(thin(stand[COAT], 7000), "x_coat"), (stand[EYE], "x_eye"), (stand[SHOE], "x_shoe"), (stand[HAIR], "x_hair"),
                              (stand[SADDLE], "x_tack"), (stand[BRIDLE], "x_tack")], M)
    # the gallop, moment by moment, on a curved shelf
    m = Mesh("GallopPlinth")
    H = 0.95
    for i in range(8):
        deg = (i - 3.5) * 6.4
        T = Turned(m, 7.0, deg)
        arc_block(m, "t_iron", 6.79, 7.21, deg - 3.2, deg + 3.2, 0.0, 0.08)
        arc_block(m, "x_wall", 6.75, 7.25, deg - 3.2, deg + 3.2, 0.08, H - 0.04)
        arc_block(m, "t_plaster", 6.72, 7.28, deg - 3.2, deg + 3.2, H - 0.04, H)
        T.box("g_black", (0, -0.265, H - 0.2), (0.34, 0.016, 0.11))
        text(m, "ONE TWO THREE FOUR FIVE SIX SEVEN EIGHT".split()[i], *T.p(0, -0.275, H - 0.2), 0.055, "g_gold", depth=0.006, yaw=T.yaw)
        S = 0.27
        base = min(v.co.z for v in stand[SHOE].vertices)
        M = Matrix.Translation(T.p(0, 0, H)) @ Matrix.Rotation(T.yaw + math.radians(90), 4, 'Z') @ Matrix.Scale(S, 4) @ Matrix.Translation((-mid.x, -mid.y, -base))
        lift = min(v.co.z for v in run[i][COAT].vertices) - base
        r = run[i]
        put("Gallop%d_Bare" % i, [(thin(r[COAT], 1800), "x_coat"), (thin(r[HAIR], 1500), "x_hair"), (thin(r[SADDLE], 700), "x_tack"), (thin(r[BRIDLE], 500), "x_tack")], M)
        if lift > 0.06:                                                 # all four feet off the ground: a glass rod holds it up
            m.cyl("t_steel", T.p(0, 0, H), 0.006, (lift + 0.55) * S, sides=6)
    lectern(m, "gallop", 5.85, 0)
    done(m)


# ------------------------------------------------------------------ the world on a table
def relief():
    raw = np.frombuffer(zlib.decompress(open(os.path.join(DATA, "height.bin"), "rb").read()), "<u2")
    n = int(round(len(raw) ** 0.5))
    h = (np.cumsum(raw.reshape(n, n).astype(np.int64), axis=1) % 65536) / 65535 * 700 - 60        # row = north, column = east
    SIDE, H, G, UP = 3.0, 0.78, 120, 2.6
    st = (n - 1) // G
    # each corner is the mean round it, so ridges stay and single cliffs don't spike
    pad = np.pad(h, st // 2, mode="edge")
    cs = np.cumsum(np.cumsum(np.pad(pad, ((1, 0), (1, 0))), 0), 1)
    k = 2 * (st // 2) + 1
    mean = (cs[k:, k:] - cs[:-k, k:] - cs[k:, :-k] + cs[:-k, :-k]) / k ** 2
    z = np.maximum(mean[::st, ::st], -4.0) / 9000 * SIDE * UP
    g = z.shape[0]
    m = Mesh("ReliefTable")
    T = Turned(m, 7.15, 90)
    T.yaw = 0.0                                                          # square to the compass, as the land is
    T.M = Matrix.Translation(T.o)
    T.box("t_iron", (0, 0, 0.05), (SIDE - 0.2, SIDE - 0.2, 0.1))
    T.box("t_wood", (0, 0, H / 2), (SIDE + 0.05, SIDE + 0.05, H - 0.12))
    for s in (-1, 1):
        T.box("t_wood_old", (s * (SIDE / 2 + 0.05), 0, H - 0.005), (0.1, SIDE + 0.2, 0.11))
        T.box("t_wood_old", (0, s * (SIDE / 2 + 0.05), H - 0.005), (SIDE, 0.1, 0.11))
        T.box("t_viewglass", (s * (SIDE / 2 + 0.05), 0, H + 0.2), (0.012, SIDE + 0.1, 0.3))
        T.box("t_viewglass", (0, s * (SIDE / 2 + 0.05), H + 0.2), (SIDE + 0.1, 0.012, 0.3))
    names = {"RANCH": "ranch", "CITY": "city", "DESERT": "desert", "TUNDRA": "tundra", "SEA CITY": "mercity", "WILD OAKS": "town"}
    places = json.load(open(os.path.join(DATA, "world.json")))["places"]
    print("PLACES", [k for k in places if not k.startswith(("farm", "town_"))])
    for n_, (word, key) in enumerate(names.items()):
        if key not in places:
            print("NO PLACE", key)
            continue
        x, y = places[key][0] / 9000 * SIDE, places[key][1] / 9000 * SIDE
        j, i = min(g - 1, max(0, round((x / SIDE + 0.5) * (g - 1)))), min(g - 1, max(0, round((y / SIDE + 0.5) * (g - 1))))
        top = H + float(z[i, j]) + (0.09 if key == "town" else 0.0)            # the town is next to the ranch: its flag stands higher
        p = T.p(x, y, top - 0.01)
        m.cyl("g_black", (p[0], p[1], p[2] - 0.09), 0.004, 0.26, sides=6)
        m.box("t_white", (p[0], p[1], top + 0.17), (0.012, 0.03 + 0.024 * len(word), 0.05))        # flags read from the core's side
        text(m, word, p[0] - 0.009, p[1], top + 0.17, 0.03, "g_black", depth=0.004, yaw=-math.pi / 2)
    lectern(m, "relief", 5.15, 90, du=-1.1)
    done(m)
    bm = bmesh.new()
    uv = bm.loops.layers.uv.new("UVMap")
    vs = [[bm.verts.new(T.p((j / (g - 1) - 0.5) * SIDE, (i / (g - 1) - 0.5) * SIDE, H + float(z[i, j]))) for j in range(g)] for i in range(g)]
    for i in range(g - 1):
        for j in range(g - 1):
            f = bm.faces.new((vs[i][j], vs[i][j + 1], vs[i + 1][j + 1], vs[i + 1][j]))
            f.smooth = True
            for l, (a, b) in zip(f.loops, ((i, j), (i, j + 1), (i + 1, j + 1), (i + 1, j))):
                l[uv].uv = (b / (g - 1), a / (g - 1))
    me = bpy.data.meshes.new("Relief_Bare")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(bpy.data.materials.new("x_relief"))
    ob = bpy.data.objects.new("Relief_Bare", me)
    bpy.context.scene.collection.objects.link(ob)
    UNITS.append(ob)


# ------------------------------------------------------------------ a building in three steps
def building():
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath="Assets/World/Art/Models/Town/ClockTower.fbx")
    new = [o for o in bpy.data.objects if o not in before]
    src = next(o for o in new if o.type == "MESH")
    me = src.data.copy()
    me.transform(src.matrix_world)
    mats = [m.name.split(".")[0] for m in me.materials]
    for o in new:
        bpy.data.objects.remove(o)
    m = Mesh("BuildingPlinth")
    T = Turned(m, 7.1, 45)
    H, S = 0.5, 0.062
    plinth(T, 2.9, 0.9, H, mat="x_wall")
    for i, word in enumerate(("SHAPES", "CLAY", "FINISHED")):
        text(m, word, *T.p(-0.95 + 0.95 * i, -0.465, H * 0.62), 0.07, "t_goldleaf", depth=0.01, yaw=T.yaw)
    lectern(m, "building", 5.95, 45, du=1.4)
    done(m)
    for i in range(3):
        M = Matrix.Translation(T.p(-0.95 + 0.95 * i, 0, H)) @ Matrix.Rotation(T.yaw, 4, 'Z') @ Matrix.Scale(S, 4)
        c = me.copy()
        if i == 0:
            put("ClockWire_Bare", [(wires(c, 0.055), "x_wire")], M, smooth=False)
        elif i == 1:
            put("ClockClay_Bare", [(c, "x_clay")], M, smooth=False)
        else:
            c.transform(M)
            for k, n in enumerate(mats):
                c.materials[k] = bpy.data.materials.get(n) or bpy.data.materials.new(n)
            ob = bpy.data.objects.new("ClockDone_Bare", c)
            bpy.context.scene.collection.objects.link(ob)
            UNITS.append(ob)


# ------------------------------------------------------------------ the title wall, the desk, the devices, the samples
def title():
    m = Mesh("TitleWall")
    T = Turned(m, 7.3, 180)
    T.box("t_iron", (0, 0, 0.05), (3.3, 0.34, 0.1))
    T.box("x_wall", (0, 0, 1.42), (3.4, 0.22, 2.66))
    T.box("t_wood_old", (0, 0, 2.78), (3.5, 0.3, 0.08))
    for s in (-1, 1):
        T.box("t_wood_old", (s * 1.7, 0, 1.42), (0.07, 0.28, 2.66))
        frame(T, 1.5, 3.02, 2.014, s * 0.147, 2.94, 1.934, s * 0.11, front=s)
    picture("panel", "title", T.p(0, -0.134, 1.5), 0, 2.94, 1.934)
    picture("panel", "numbers", T.p(0, 0.134, 1.5), 180, 2.94, 1.934)
    done(m)


def screen(m, T, name, u, v, z, w, h, lean=8, body="g_black", rim=0.02, back=0.02):
    """A flat screen facing the core, its picture's middle at (u, v, z), leaning back by lean degrees."""
    a = math.radians(-lean)
    T.box(body, (u, v + back / 2 + 0.002, z), (w + rim * 2, back, h + rim * 2), tilt=a)
    picture("screen", name, T.p(u, v - 0.004, z), math.degrees(-T.yaw) + 180, w, h, tilt=lean)


def desk_():
    m = Mesh("DeskSet")
    T = Turned(m, 7.2, 225)
    T.box("t_wood", (0, 0, 0.73), (2.1, 0.85, 0.05))
    for s in (-1, 1):
        for q in (-1, 1):
            T.box("t_iron", (s * 0.98, q * 0.36, 0.355), (0.05, 0.05, 0.71))
        T.box("t_iron", (s * 0.98, 0, 0.1), (0.04, 0.7, 0.04))
    T.box("t_iron", (0, 0.36, 0.5), (1.92, 0.02, 0.36))
    for u, n in ((-0.37, "code"), (0.37, "editor")):
        screen(m, T, n, u, 0.2, 1.12, 0.66, 0.37, lean=4, rim=0.014)
        T.box("t_iron", (u, 0.26, 0.86), (0.05, 0.03, 0.26))
        T.box("t_iron", (u, 0.24, 0.762), (0.26, 0.2, 0.014))
    T.box("t_steel", (0, -0.16, 0.766), (0.44, 0.14, 0.018))                         # keyboard, with rows of keys
    for r in range(4):
        for k in range(14):
            T.box("g_black", (-0.203 + k * 0.0312, -0.21 + r * 0.032, 0.778), (0.026, 0.026, 0.008))
    T.box("g_black", (0.34, -0.17, 0.768), (0.065, 0.11, 0.026))                     # mouse
    T.cyl("t_blue", (-0.78, -0.12, 0.755), 0.042, 0.1, sides=16)                     # mug of pencils
    for k, (dx, dy) in enumerate(((0.01, 0.015), (-0.015, 0.0), (0.012, -0.016))):
        T.beam(("t_paint_yellow", "t_red", "t_green")[k], (-0.78 + dx, -0.12 + dy, 0.77), (-0.78 + dx * 3.4, -0.12 + dy * 3.4, 0.95), 0.008)
    T.box("t_white", (0.78, -0.12, 0.7575), (0.3, 0.215, 0.004), turn=0.14)          # the first map, in pencil
    picture("screen", "sketch", T.p(0.78, -0.12, 0.762), 225 + 180 - 8, 0.29, 0.2, tilt=90)
    T.box("t_iron", (-0.8, 0.22, 0.77), (0.13, 0.13, 0.02))                          # desk lamp
    T.beam("t_iron", (-0.8, 0.22, 0.78), (-0.92, 0.24, 1.1), 0.014)
    T.beam("t_iron", (-0.92, 0.24, 1.1), (-0.72, 0.1, 1.28), 0.014)
    T.cyl("t_green", (-0.72, 0.09, 1.2), 0.075, 0.09, sides=14, r1=0.03)
    T.cyl("lamp_bulb", (-0.72, 0.09, 1.196), 0.055, 0.006, sides=12)
    done(m)
    m = Mesh("DeskChair")
    p = T.p(0, -0.72)
    chair(m, p[0], p[1], 0.012, rot=T.yaw + math.pi, mat="g_leather")
    done(m)
    m = Mesh("DeskLabel")
    lectern(m, "desk", 5.8, 225, du=1.15)
    done(m)


def devices():
    m = Mesh("Devices")
    T = Turned(m, 7.1, 135)
    H = 0.86
    plinth(T, 2.7, 0.85, H, mat="x_wall", top="t_wood")
    screen(m, T, "pc", -0.72, 0.16, H + 0.36, 0.8, 0.45, lean=4, rim=0.016)
    T.box("t_iron", (-0.72, 0.23, H + 0.12), (0.06, 0.03, 0.24))
    T.box("t_iron", (-0.72, 0.21, H + 0.008), (0.3, 0.22, 0.016))
    screen(m, T, "tablet", 0.13, 0.0, H + 0.17, 0.32, 0.24, lean=16, rim=0.018, back=0.012, body="t_steel")
    T.box("t_iron", (0.13, 0.08, H + 0.09), (0.12, 0.012, 0.19), tilt=0.5)
    T.box("t_iron", (0.13, 0.05, H + 0.012), (0.16, 0.16, 0.012))
    screen(m, T, "phone", 0.6, -0.04, H + 0.105, 0.2, 0.0925, lean=16, rim=0.008, back=0.01)
    screen(m, T, "android", 0.98, -0.04, H + 0.105, 0.2, 0.0925, lean=16, rim=0.006, back=0.01, body="t_blue")
    for u in (0.6, 0.98):
        T.box("t_iron", (u, 0.0, H + 0.035), (0.08, 0.05, 0.05), tilt=-0.28)
        T.box("t_iron", (u, 0.0, H + 0.008), (0.12, 0.13, 0.012))
    # a gamepad for the PC
    T.box("g_black", (-0.72, -0.24, H + 0.025), (0.15, 0.07, 0.034))
    for s in (-1, 1):
        T.box("g_black", (-0.72 + s * 0.07, -0.27, H + 0.02), (0.045, 0.1, 0.034), turn=s * 0.3)
        T.cyl("t_steel", (-0.72 + s * 0.03, -0.25, H + 0.04), 0.011, 0.014, sides=10)
    lectern(m, "ports", 5.95, 135, du=1.0)
    done(m)


def samples():
    m = Mesh("Samples")
    T = Turned(m, 7.1, 315)
    H = 0.86
    plinth(T, 2.7, 0.9, H, mat="x_wall", top="t_wood")
    kinds = ("x_grass", "x_sand", "x_redrock", "x_snow", "x_rock", "t_brick", "t_ashlar", "t_wood_old", "t_roof_slate", "t_marble_green", "t_weave_red", "x_coatswatch")
    for i, mat in enumerate(kinds):
        u, v = -1.075 + 0.43 * (i % 6), 0.2 - 0.4 * (i // 6)
        T.box("t_iron", (u, v, H + 0.012), (0.38, 0.35, 0.024))
        T.box(mat, (u, v, H + 0.035), (0.35, 0.32, 0.05))
    lectern(m, "samples", 5.95, 315, du=1.0)
    done(m)


def main():
    clear()
    stand, run = horse_poses()
    room()
    core()
    title()
    horses(stand, run)
    relief()
    building()
    desk_()
    devices()
    samples()
    # the swatch of horse coat shows one flat patch of the coat's own picture
    for ob in UNITS:
        ids = [i for i, mm in enumerate(ob.data.materials) if mm and mm.name == "x_coatswatch"]
        if ids:
            lay = ob.data.uv_layers.active.data
            for p in ob.data.polygons:
                if p.material_index in ids:
                    u0 = [Vector(lay[l].uv) for l in p.loop_indices]
                    o = Vector((min(u.x for u in u0), min(u.y for u in u0)))
                    for l, u in zip(p.loop_indices, u0):
                        lay[l].uv = (0.30 + (u.x - o.x) * 0.45, 0.42 + (u.y - o.y) * 0.45)
    export(UNITS, "LmTowerExhibit")
    _ns["_ns"]["write_seats"]()
    json.dump({"note": "The Observation Tower's exhibit (Tools/world/build_exhibit.py). Unity space of the tower: x, y over the exhibit's floor, z of the"
                       " picture's middle; face = yaw of a Unity quad seen from its front; tilt = degrees it leans back; w, h in meters.",
               "panels": PANELS, "screens": SCREENS}, open(os.path.join(DATA, "exhibit.json"), "w"), indent=1)
    if PREVIEW:
        exec(compile(open("/tmp/exh/preview.py").read(), "preview.py", "exec"), {**globals()})


main()
