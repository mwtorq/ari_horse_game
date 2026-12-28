"""The tricks pets learn (B1797): what each one does to the bones, and how high each body must be held so that it never sinks into
the floor or floats over it while it does it.

    python -I Tools/pets/build_tricks.py -- Assets/Pets/Resources/Pets [--only trick/body ...] [--show FOLDER trick/body/coat/second ...]

Writes Assets/Pets/Resources/Pets/tricks.json, read by Assets/Pets/Scripts/PetTricks.cs. A trick starts from a pose the pet already
has (Sit, Lie, Stand, Walk) and turns parts of it over time. A part is a bone with everything that hangs from it. Turns are degrees
about the pet's own axes (x: up is minus, y: to its right is plus, z: roll). "lift" is in body heights, "go" in body lengths, "turn"
in degrees. The floor numbers are measured here on the skin itself, 12 a second.
"""
import json
import math
import os
import struct
import sys

import numpy as np

FPS = 12
Z = np.zeros(3)


def tr(part, axis, *keys):
    return dict(part=part, axis=axis, t=[float(k[0]) for k in keys], v=[float(k[1]) for k in keys])


def hold(part, axis, a, up, down, end, value):
    """0 until a, value from a + up until end, then back to 0 in down seconds."""
    return tr(part, axis, (0, 0), (a, 0), (a + up, value), (end, value), (end + down, 0))


def wave(part, axis, a, b, period, value, mid=0.0):
    keys, t, s = [(0, 0), (a, 0)], a + period / 4, 1
    while t < b - period / 4 + 1e-6:
        keys.append((t, mid + s * value))
        t += period / 2
        s = -s
    return tr(part, axis, *keys, (b, 0))


def upright(a, up, end, down, tip, head):
    """Up on the hind legs: the trunk tips up about the hips, the hind legs stay under them and the front paws hang."""
    h = lambda p, ax, v: hold(p, ax, a, up, down, end, v)
    return [h("Hips", "x", -tip), h("HLThigh", "x", tip * .93), h("HRThigh", "x", tip * .93), h("Neck", "x", head),
            h("FLShoulder", "x", tip * .55), h("FRShoulder", "x", tip * .55), h("FLFore", "x", -tip * .55), h("FRFore", "x", -tip * .55),
            h("FLPaw", "x", 62), h("FRPaw", "x", 62)]


TRICKS = {
    "sit": dict(pose="Sit", seconds=3.0, tracks=[tr("Neck2", "x", (0, 0), (.5, -10), (2.4, -10), (3, 0))]),
    "down": dict(pose="Lie", seconds=3.2, tracks=[tr("Neck", "x", (0, 0), (.6, 8), (2.6, 8), (3.2, 0))]),
    "speak": dict(pose="Sit", seconds=2.8, barks=[.5, 1.5], tracks=[
        tr("Neck", "x", (0, 0), (.35, -6), (.5, -24), (.75, -6), (1.35, -6), (1.5, -24), (1.8, -6), (2.4, 0)),
        tr("Chest", "x", (0, 0), (.4, 0), (.5, -5), (.7, 0), (1.4, 0), (1.5, -5), (1.7, 0))]),
    "paw": dict(pose="Sit", seconds=3.4, tracks=[
        tr("FRShoulder", "x", (0, 0), (.3, 0), (.8, -74), (1.2, -60), (1.6, -78), (2.0, -60), (2.4, -74), (3.0, 0)),
        tr("FRFore", "x", (0, 0), (.3, 0), (.65, -40), (.9, -30), (2.4, -30), (3.0, 0)),
        tr("FRPaw", "x", (0, 0), (.3, 0), (.65, 60), (.9, 34), (2.4, 34), (3.0, 0)),
        hold("Chest", "z", .3, .5, .6, 2.4, -5), hold("Neck", "x", .3, .5, .6, 2.4, -8)]),
    "highfive": dict(pose="Sit", seconds=2.8, tracks=[
        tr("FRShoulder", "x", (0, 0), (.25, 0), (.7, -92), (1.0, -100), (1.7, -92), (2.4, 0)),
        tr("FRFore", "x", (0, 0), (.25, 0), (.6, -38), (.9, -28), (1.7, -28), (2.4, 0)),
        tr("FRPaw", "x", (0, 0), (.25, 0), (.6, 40), (.9, 0), (1.7, 10), (2.4, 0)),
        hold("Chest", "z", .25, .45, .6, 1.7, -7), hold("Chest", "x", .25, .45, .6, 1.7, -6), hold("Neck", "x", .25, .45, .6, 1.7, -8)]),
    "beg": dict(pose="Sit", seconds=4.0, tracks=[
        hold("Spine", "x", .3, .7, .7, 3.0, -38), hold("Neck", "x", .3, .7, .7, 3.0, 30),
        hold("FLShoulder", "x", .3, .6, .7, 3.0, 2), hold("FRShoulder", "x", .3, .6, .7, 3.0, 2),
        hold("FLFore", "x", .3, .6, .7, 3.0, -52), hold("FRFore", "x", .3, .6, .7, 3.0, -52),
        tr("FLPaw", "x", (0, 0), (.3, 0), (.9, 95), (1.5, 78), (1.9, 98), (2.3, 78), (2.7, 95), (3.7, 0)),
        tr("FRPaw", "x", (0, 0), (.3, 0), (.9, 95), (1.5, 98), (1.9, 78), (2.3, 98), (2.7, 95), (3.7, 0))]),
    "bow": dict(pose="Stand", seconds=3.2, tracks=[
        hold("Hips", "x", .2, .6, .7, 2.2, 27), hold("HLThigh", "x", .2, .6, .7, 2.2, -27), hold("HRThigh", "x", .2, .6, .7, 2.2, -27),
        hold("FLShoulder", "x", .2, .6, .7, 2.2, -62), hold("FRShoulder", "x", .2, .6, .7, 2.2, -62),
        hold("FLFore", "x", .2, .6, .7, 2.2, -34), hold("FRFore", "x", .2, .6, .7, 2.2, -34),
        hold("FLPaw", "x", .2, .6, .7, 2.2, 22), hold("FRPaw", "x", .2, .6, .7, 2.2, 22),
        hold("Neck", "x", .2, .6, .7, 2.2, -30), wave("Tail1", "y", .5, 2.5, .36, 26)]),
    "spin": dict(pose="Walk", seconds=2.4, tracks=[
        tr("", "turn", (0, 0), (.25, 0), (2.15, 360), (2.4, 360)),
        hold("Chest", "y", 0, .35, .4, 1.9, 13), hold("Neck", "y", 0, .35, .4, 1.9, 24), hold("Tail1", "y", 0, .35, .4, 1.9, 18)]),
    "roll": dict(pose="Lie", seconds=3.0, tracks=[
        hold("Neck", "x", .1, .5, .5, 2.3, 58), hold("Head", "x", .1, .5, .5, 2.3, -30),
        hold("FLShoulder", "x", .5, .4, .4, 2.0, 24), hold("FRShoulder", "x", .5, .4, .4, 2.0, 24),
        hold("HLThigh", "x", .5, .4, .4, 2.0, -14), hold("HRThigh", "x", .5, .4, .4, 2.0, -14),
        tr("", "z", (0, 0), (.4, 0), (1.0, 95), (1.6, 185), (2.4, 360), (3, 360))]),
    "dead": dict(pose="Lie", seconds=4.6, tracks=[
        hold("Neck", "x", .1, .4, .6, 3.6, 52), hold("Head", "x", .1, .4, .6, 3.6, -30),
        hold("FLShoulder", "x", .4, .5, .5, 3.6, 12), hold("FRShoulder", "x", .4, .5, .5, 3.6, 26),
        hold("HLThigh", "x", .4, .5, .5, 3.6, 30), hold("HRThigh", "x", .4, .5, .5, 3.6, 44),
        tr("Tail1", "y", (0, 0), (2.4, 0), (2.55, 20), (2.7, 0), (2.85, 20), (3, 0)),
        tr("", "z", (0, 0), (.35, 0), (.95, 86), (3.7, 86), (4.3, 0))]),
    "crawl": dict(pose="Lie", seconds=4.4, tracks=[
        tr("", "go", (0, 0), (.4, 0), (1.3, .3), (2.2, .62), (3.1, .94), (4.0, 1.2)),
        wave("FLShoulder", "x", .3, 4.1, 1.8, 17), wave("FRShoulder", "x", .3, 4.1, 1.8, -17),
        wave("HLThigh", "x", .3, 4.1, 1.8, -9), wave("HRThigh", "x", .3, 4.1, 1.8, 9),
        wave("Chest", "y", .3, 4.1, 1.8, 5), hold("Neck", "x", .1, .4, .5, 3.8, 14)]),
    "jump": dict(pose="Stand", seconds=2.0, tracks=[
        tr("", "lift", (0, 0), (.5, 0), (.62, .28), (.76, .58), (.92, .72), (1.08, .58), (1.22, .28), (1.34, 0), (2, 0)),
        tr("Hips", "x", (0, 0), (.3, 9), (.48, 0), (.6, -26), (.92, -8), (1.25, 12), (1.5, 0)),
        tr("FLShoulder", "x", (0, 0), (.3, -9), (.5, 0), (.75, -30), (1.1, -34), (1.35, -10), (1.5, 0)),
        tr("FRShoulder", "x", (0, 0), (.3, -9), (.5, 0), (.75, -30), (1.1, -34), (1.35, -10), (1.5, 0)),
        tr("FLFore", "x", (0, 0), (.5, 0), (.8, 62), (1.1, 20), (1.3, 0)), tr("FRFore", "x", (0, 0), (.5, 0), (.8, 62), (1.1, 20), (1.3, 0)),
        tr("HLThigh", "x", (0, 0), (.3, -9), (.6, 40), (.95, -14), (1.3, -12), (1.5, 0)), tr("HRThigh", "x", (0, 0), (.3, -9), (.6, 40), (.95, -14), (1.3, -12), (1.5, 0)),
        tr("Neck", "x", (0, 0), (.3, -4), (.6, 4), (1.25, -14), (1.5, 0))]),
    "flip": dict(pose="Stand", seconds=2.2, tracks=[
        tr("", "lift", (0, 0), (.55, 0), (.68, .55), (.82, 1.05), (.98, 1.25), (1.14, 1.05), (1.28, .55), (1.42, 0), (2.2, 0)),
        tr("", "x", (0, 0), (.5, 0), (.66, -45), (1.3, -335), (1.45, -360), (2.2, -360)),
        tr("Hips", "x", (0, 0), (.35, 10), (.55, 0)), tr("HLThigh", "x", (0, 0), (.35, -10), (.55, 0), (.9, -34), (1.15, -34), (1.4, 0)),
        tr("HRThigh", "x", (0, 0), (.35, -10), (.55, 0), (.9, -34), (1.15, -34), (1.4, 0)),
        tr("FLShoulder", "x", (0, 0), (.35, -10), (.55, 0), (.9, 26), (1.15, 26), (1.4, 0)), tr("FRShoulder", "x", (0, 0), (.35, -10), (.55, 0), (.9, 26), (1.15, 26), (1.4, 0)),
        tr("Neck", "x", (0, 0), (.6, -8), (.9, 22), (1.2, 10), (1.45, 0))]),
    # not a trick, but its half of a game with the rope
    "tug": dict(pose="Stand", seconds=3.6, tracks=[
        hold("Hips", "x", .1, .4, .4, 3.1, -9), hold("HLThigh", "x", .1, .4, .4, 3.1, -14), hold("HRThigh", "x", .1, .4, .4, 3.1, -14),
        hold("FLShoulder", "x", .1, .4, .4, 3.1, -16), hold("FRShoulder", "x", .1, .4, .4, 3.1, -16), hold("Neck", "x", .1, .4, .4, 3.1, 24),
        wave("Neck", "y", .5, 3.1, .5, 15), tr("", "go", (0, 0), (.5, 0), (.8, -.10), (1.2, -.02), (1.6, -.14), (2.0, -.04), (2.5, -.16), (3.1, 0))]),
    "tall": dict(pose="Stand", seconds=4.0, tracks=upright(.3, .7, 2.9, .7, 62, 44)),
    "dance": dict(pose="Stand", seconds=5.0, tracks=upright(.3, .6, 4.0, .6, 64, 48) + [
        tr("", "turn", (0, 0), (1.0, 0), (3.9, 360), (5, 360)),
        wave("HLShin", "x", .9, 4.0, .5, 13), wave("HRShin", "x", .9, 4.0, .5, -13)]),
}

# Which breeds do it (PetTricks.cs holds the order they learn in); the floor is measured for these bodies.
DOGS = ("corgi", "shepherd", "jackrussell", "yorkie", "greatdane", "dalmatian", "bernese", "bordercollie")
CATS = ("slimcat", "siamese", "british")
WHO = {
    "sit": DOGS + CATS, "tug": DOGS, "down": ("greatdane", "bernese", "bordercollie", "british"), "speak": ("shepherd", "siamese"),
    "paw": ("corgi", "shepherd", "yorkie", "greatdane", "dalmatian", "bernese") + CATS, "highfive": ("bordercollie",) + CATS,
    "beg": ("jackrussell", "yorkie", "slimcat", "british"), "bow": ("greatdane", "dalmatian"), "spin": ("corgi", "jackrussell", "yorkie", "greatdane", "dalmatian", "bernese", "shepherd", "bordercollie", "slimcat", "siamese", "british"),
    "roll": ("corgi", "bernese") + CATS, "dead": ("shepherd", "bernese"), "crawl": ("shepherd", "bordercollie"),
    "jump": ("jackrussell", "dalmatian") + CATS, "flip": ("jackrussell",), "tall": ("greatdane",), "dance": ("yorkie", "slimcat", "siamese"),
}


def read(path):
    d, o = open(path, "rb").read(), [4]

    def u(f):
        v = struct.unpack_from("<" + f, d, o[0])
        o[0] += struct.calcsize("<" + f)
        return v

    def text():
        n = u("B")[0]
        s = d[o[0]:o[0] + n].decode()
        o[0] += n
        return s
    n = u("B")[0]
    bones, six, clips = [text() for _ in range(n)], u("6f"), {}
    for _ in range(u("B")[0]):
        name, _loop, keys = text(), u("B"), u("H")[0]
        hips, turns = [], []
        for _ in range(keys):
            hips.append(u("3f"))
            turns.append(np.array(u("%dh" % (4 * n))).reshape(n, 4) / 32767)
        clips[name] = (np.array(hips), np.array(turns))
    return bones, six, clips


def rot(q):
    x, y, z, w = q / np.linalg.norm(q)
    return np.array([[1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)], [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)],
                     [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)]])


def turn(axis, deg):
    c, s = math.cos(math.radians(deg)), math.sin(math.radians(deg))
    return np.array({"x": [[1, 0, 0], [0, c, -s], [0, s, c]], "y": [[c, 0, s], [0, 1, 0], [-s, 0, c]], "z": [[c, -s, 0], [s, c, 0], [0, 0, 1]]}[axis])


def value(track, t):
    T, V = track["t"], track["v"]
    if t <= T[0]:
        return V[0]
    for i in range(1, len(T)):
        if t <= T[i]:
            k = (t - T[i - 1]) / max(1e-6, T[i] - T[i - 1])
            return V[i - 1] + (V[i] - V[i - 1]) * k * k * (3 - 2 * k)
    return V[-1]


class Body:
    """A pet's skin and bones in Unity's axes, posed as PetMotion does it."""

    def __init__(self, folder, name):
        import bpy
        self.name = name
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=os.path.join(folder, "Models", name + ".fbx"))
        arm = [o for o in bpy.data.objects if o.type == "ARMATURE"][0]
        P = np.array([[-1, 0, 0], [0, 0, 1], [0, -1, 0]], float)
        self.P = P
        self.bones, six, self.clips = read(os.path.join(folder, "Models", name + "_moves.bytes"))
        self.high, self.long = six[3], six[4]
        self.rest = {b.name: P @ np.array(arm.matrix_world @ b.head_local) for b in arm.data.bones}
        self.par = {b.name: b.parent.name if b.parent else None for b in arm.data.bones}
        self.under = {b: [c for c in self.rest if self.below(c, b)] for b in self.rest}
        self.obs = [o for o in bpy.data.objects if o.type == "MESH"]
        self.skin = []
        for o in self.obs:
            m = np.array(o.matrix_world)
            v = np.array([p.co for p in o.data.vertices]) @ m[:3, :3].T + m[:3, 3]
            v = v @ P.T
            names = [g.name for g in o.vertex_groups]
            ix = np.zeros((len(v), 4), int)
            w = np.zeros((len(v), 4))
            for p in o.data.vertices:
                for k, g in enumerate(sorted((g for g in p.groups if names[g.group] in self.rest), key=lambda g: -g.weight)[:4]):
                    ix[p.index, k], w[p.index, k] = self.bones.index(names[g.group]) if names[g.group] in self.bones else 0, g.weight
            self.skin.append((v, ix, w / np.maximum(w.sum(1, keepdims=True), 1e-6)))

    def below(self, c, b):
        while c is not None:
            if c == b:
                return True
            c = self.par[c]
        return False

    def at(self, trick, t, floor=0.0):
        """Bone turns and places for a trick at a time; the pose under it is taken where it rests."""
        hips, turns = self.clips[trick["pose"]]
        k = int(t * 15) % max(1, len(hips) - 1) if trick["pose"] == "Walk" else 0
        R = {b: rot(turns[k][i]) for i, b in enumerate(self.bones)}
        h = np.array(hips[k], float)
        for q in trick["tracks"]:
            a = value(q, t)
            if q["part"]:
                m = turn(q["axis"], a)
                for b in self.under[q["part"]]:
                    if b in R:
                        R[b] = m @ R[b]
        for q in trick["tracks"]:
            a = value(q, t)
            if q["part"]:
                continue
            if q["axis"] == "lift":
                h[1] += a * self.high
            elif q["axis"] == "go":
                h[2] += a * self.long
            else:
                m = turn("y" if q["axis"] == "turn" else q["axis"], a)
                c = np.array((0, h[1], 0)) if q["axis"] != "turn" else Z
                h = m @ (h - c) + c
                R = {b: m @ v for b, v in R.items()}
        h[1] += floor
        pos = {}

        def place(b):
            if b not in pos:
                p = self.par[b]
                pos[b] = h if b == "Hips" else self.rest[b] if p is None else place(p) + R.get(p, np.eye(3)) @ (self.rest[b] - self.rest[p])
            return pos[b]
        return R, {b: place(b) for b in self.rest}

    def points(self, R, pos):
        M = np.array([R.get(b, np.eye(3)) for b in self.bones])
        A = np.array([pos[b] - R[b] @ self.rest[b] for b in self.bones])
        return [np.einsum("nk,nkij,nj->ni", w, M[ix], v) + np.einsum("nk,nki->ni", w, A[ix]) for v, ix, w in self.skin]

    def low(self, trick, t):
        """How high the lowest part of it is, but for the lift that is meant."""
        still = dict(trick, tracks=[q for q in trick["tracks"] if q["axis"] != "lift"])
        y = np.concatenate([p[:, 1] for p in self.points(*self.at(still, t))])
        return float(np.sort(y)[max(1, len(y) // 1500)])             # a stray hair or two may touch the floor


def main():
    args = sys.argv[sys.argv.index("--") + 1:]
    folder = args[0]
    OUT = args[1] if len(args) > 1 and not args[1].startswith("--") else folder
    bodies = {}
    if "--show" in args:
        import bpy
        from mathutils import Matrix, Vector
        k = args.index("--show")
        for job in args[k + 2:]:
            trick, name, coat, *when = job.split("/")
            for sec in when:
                body = Body(folder, name)
                T = TRICKS[trick]
                base = body.low(dict(T, tracks=[]), 0)
                R, pos = body.at(T, float(sec), base - body.low(T, float(sec)))
                s = bpy.context.scene
                for o, p in zip(body.obs, body.points(R, pos)):
                    o.modifiers.clear()
                    o.parent = None
                    o.matrix_world = Matrix.Identity(4)
                    o.data.vertices.foreach_set("co", (p @ body.P).ravel())
                    m = bpy.data.materials.new("m")
                    m.use_nodes = True
                    t = m.node_tree.nodes.new("ShaderNodeTexImage")
                    t.image = bpy.data.images.load(os.path.join(folder, "Coats", coat + ".jpg"))
                    b = m.node_tree.nodes["Principled BSDF"]
                    b.inputs["Roughness"].default_value = 1
                    m.node_tree.links.new(t.outputs[0], b.inputs[0])
                    o.data.materials.clear()
                    o.data.materials.append(m)
                    o.data.update()
                bpy.ops.mesh.primitive_plane_add(size=20)
                g = bpy.data.materials.new("g")
                g.use_nodes = True
                g.node_tree.nodes["Principled BSDF"].inputs[0].default_value = (.32, .27, .2, 1)
                bpy.context.object.data.materials.append(g)
                L = max(body.long, body.high)
                c = bpy.data.cameras.new("c")
                c.angle = math.radians(26)
                co = bpy.data.objects.new("c", c)
                s.collection.objects.link(co)
                s.camera = co
                look = Vector((0, 0, body.high * (.55 if T["pose"] != "Lie" else .35) + (body.high * .5 if trick in ("jump", "flip", "tall", "dance") else 0)))
                d = Vector((-.78, -.60, .22)).normalized()
                co.location = look + d * L * 4.0
                co.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
                w = bpy.data.worlds.new("w")
                s.world = w
                w.use_nodes = True
                w.node_tree.nodes["Background"].inputs[0].default_value = (.55, .57, .58, 1)
                sun = bpy.data.lights.new("l", "SUN")
                sun.energy = 2
                so = bpy.data.objects.new("l", sun)
                s.collection.objects.link(so)
                so.rotation_euler = Vector((.5, .5, -.8)).to_track_quat("-Z", "Y").to_euler()
                s.render.engine = "CYCLES"
                s.cycles.samples = 8
                s.cycles.use_denoising = False
                s.render.resolution_x = s.render.resolution_y = 260
                s.view_settings.view_transform = "Standard"
                s.render.filepath = os.path.join(args[k + 1], "%s-%s-%s.png" % (trick, name, sec))
                bpy.ops.render.render(write_still=True)
        sys.stdout.flush()
        os._exit(0)
    floors = []
    for name in DOGS + CATS:
        for age in ("adult", "young"):
            mine = [t for t, who in WHO.items() if name in who and t != "sit"]
            body = Body(folder, name + "_" + age)
            for t in mine:
                T = TRICKS[t]
                base = body.low(dict(T, tracks=[]), 0)
                y = [round(base - body.low(T, i / FPS), 4) for i in range(int(T["seconds"] * FPS) + 1)]
                if T["pose"] == "Walk":
                    y = [0.0] * len(y)                                     # its feet are already on the ground
                floors.append(dict(key=t + "/" + body.name, y=y))
            print("[tricks]", body.name, " ".join(mine))
    out = dict(rate=FPS, tricks=[dict(id=k, pose=v["pose"], seconds=v["seconds"], barks=v.get("barks", []), tracks=v["tracks"]) for k, v in TRICKS.items()], floors=floors)
    with open(os.path.join(OUT, "tricks.json"), "w") as f:
        json.dump(out, f, separators=(",", ":"))
    sys.stdout.flush()
    os._exit(0)


main()
