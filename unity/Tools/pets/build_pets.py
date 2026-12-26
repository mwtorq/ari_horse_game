"""Builds the adoptable dogs and cats (B1718) from the downloaded source models.

  python -I Tools/pets/build_pets.py -- <work folder> <output folder> <breed> <adult|young> [folder for the game's files]

Sources (all CC BY 4.0, credited in THIRD_PARTY_NOTICES.md) are not in the repository; one folder each, as named in
pet_bodies.SOURCES. A body is trimmed to a phone's budget and given the pets' own 28-bone skeleton (weights solved on a
closed copy of it). Then, for one breed and age, it is reshaped to the breed or to a puppy or kitten, and the script works out its movements
(standing, walking, trotting, sitting, lying, sleeping, eating) with the feet kept on the ground, and writes
<breed>_<age>.fbx plus <breed>_<age>_moves.bytes (every movement, the ground speeds of the two gaits, and sizes).

  python -I Tools/pets/build_pets.py -- <folder of unpacked sources> <work folder> body:<name>

makes the shared body first (<name>_body.blend and <name>_maps.npz): one new texture layout for all ages and coats, and maps
of where each texel lies on the animal, its source color and its bones, from which paint_coats.py paints the coats.
"""
import json, math, os, struct, sys
import bpy
import numpy as np
from mathutils import Matrix, Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pet_bodies import SOURCES, BREEDS, PUP, KIT  # noqa: E402

FPS = 30
LEGS = ("FL", "FR", "HL", "HR")


# ------------------------------------------------------------------ the source body
def load(folder, name):
    S = SOURCES[name]
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=os.path.join(folder, name, "scene.gltf"))
    for a in bpy.data.objects:
        if a.type == "ARMATURE":
            a.data.pose_position = "REST"
    bpy.context.view_layer.update()
    dg = bpy.context.evaluated_depsgraph_get()
    new = []
    for o in [o for o in bpy.data.objects if o.type == "MESH" and not o.name.startswith("Icosphere")]:
        if S.get("collie") and o.active_material.name.split(".")[0] in ("material_2", "material_4"):
            continue                                                    # its ground and lettering, and the loose hair strips (see fluff)
        me = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
        me.transform(o.matrix_world)
        for uv in [u.name for u in me.uv_layers][1:]:
            me.uv_layers.remove(me.uv_layers[uv])
        if me.uv_layers:
            me.uv_layers[0].name = "UV"
        n = bpy.data.objects.new("part", me)
        bpy.context.scene.collection.objects.link(n)
        new.append(n)
    strips = None
    if S.get("collie"):
        strips = np.concatenate([np.array([tuple(o.matrix_world @ x.co) for x in o.data.vertices]) for o in bpy.data.objects
                                 if o.type == "MESH" and o.active_material and o.active_material.name == "material_4"])
    for o in [o for o in bpy.data.objects if o not in new]:
        bpy.data.objects.remove(o)
    for o in new:
        o.select_set(True)
    bpy.context.view_layer.objects.active = new[0]
    if len(new) > 1:
        bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    me = ob.data
    me.transform(Matrix.Rotation(math.radians(S["yaw"]), 4, "Z"))
    v = coords(me)
    lo, hi = v.min(0), v.max(0)
    fit = Matrix.Scale(1 / (hi[2] - lo[2]), 4) @ Matrix.Translation((-(lo[0] + hi[0]) / 2, -(lo[1] + hi[1]) / 2, -lo[2]))
    me.transform(fit)
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.mesh.remove_doubles(threshold=1e-5)
    bpy.ops.object.mode_set(mode="OBJECT")
    if strips is not None:
        F = np.array(fit)
        fluff(ob, strips @ F[:3, :3].T + F[:3, 3])
    return ob


def fluff(ob, strips):
    """The Border Collie comes as a smooth body under 40,000 hair strips, too many for a phone: the body itself is raised to
    where the coat's strips reach, in uneven locks."""
    from mathutils.kdtree import KDTree
    from mathutils import noise
    me = ob.data
    v = coords(me)
    n = np.empty(len(v) * 3)
    me.vertices.foreach_get("normal", n)
    n = n.reshape(-1, 3)
    kd = KDTree(len(v))
    for i, p in enumerate(v):
        kd.insert(p, i)
    kd.balance()
    hit = [[] for _ in v]
    for p in strips:
        for co, i, d in kd.find_n(p, 3):
            if d < .22:
                hit[i].append(max(0.0, float((p - v[i]) @ n[i])))
    up = np.array([np.percentile(h, 80) if len(h) > 2 else 0.0 for h in hit])
    e = np.empty(len(me.edges) * 2, int)
    me.edges.foreach_get("vertices", e)
    e = e.reshape(-1, 2)
    def smooth(a, times):
        for _ in range(times):
            t, c = a.copy(), np.ones(len(a))
            np.add.at(t, e[:, 0], a[e[:, 1]]); np.add.at(t, e[:, 1], a[e[:, 0]])
            np.add.at(c, e[:, 0], 1); np.add.at(c, e[:, 1], 1)
            a = t / c
        return a
    up = smooth(np.minimum(up, .11), 14)
    face = np.clip((v[:, 1] + 1.02) / .10, 0, 1) * np.clip((v[:, 2] - .24) / .20, .12, 1)   # short hair on the muzzle, eyes and lower legs
    N = np.stack([smooth(n[:, k], 5) for k in range(3)], 1)
    N /= np.maximum(np.linalg.norm(N, axis=1, keepdims=True), 1e-6)
    lock = np.array([noise.noise((p[0] * 22, p[1] * 9, p[2] * 12)) for p in v])
    hang = np.array([0, .35, -.45])
    put(me, v + (N + hang * .5) * (up * face * (1 + .55 * lock))[:, None])


def coords(me):
    v = np.empty(len(me.vertices) * 3)
    me.vertices.foreach_get("co", v)
    return v.reshape(-1, 3)


def put(me, v):
    me.vertices.foreach_set("co", np.asarray(v, float).ravel())
    me.update()


def trim(ob, tris):
    me = ob.data
    if len(me.polygons) > tris:
        d = ob.modifiers.new("trim", "DECIMATE")
        d.ratio = tris / len(me.polygons)
        d.use_collapse_triangulate = True
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.modifier_apply(modifier="trim")
    ob.data.shade_smooth()


def yorkie_stands(ob):
    """The Yorkshire Terrier is modeled lying up on its elbows. Its tucked hind paws are pressed up into the coat, and copies of
    its own feathered front legs stand under the rump; the skeleton then lifts the back level."""
    me = ob.data
    v = coords(me)
    legs = (v[:, 2] < .30) & (v[:, 1] < -.02) & (v[:, 1] > -.46)
    # the front legs, one by one, as faces wholly inside their boxes
    c = v.copy()
    tri = np.array([p.vertices[:] for p in me.polygons])
    faces = {}
    mid = np.median(v[(v[:, 2] < .06) & (v[:, 1] < -.1), 0])
    for sg in (-1, 1):
        ok = legs & ((v[:, 0] - mid) * sg > .015)
        faces[sg] = np.nonzero(ok[tri].all(1) & (v[tri][:, :, 2].max(1) < .20))[0]   # only what shows under the coat
    k = (c[:, 1] > .02) & (c[:, 2] < .17)
    f = np.clip((c[:, 1] - .02) / .12, 0, 1)
    c[k, 2] = c[k, 2] * (1 - f[k]) + (.17 + (c[k, 2] - .17) * .22) * f[k]
    put(me, c)
    parts = []
    for sg in (-1, 1):
        n = ob.copy()
        n.data = me.copy()
        put(n.data, v)
        bpy.context.scene.collection.objects.link(n)
        keep = set(faces[sg].tolist())
        for o in bpy.data.objects:
            o.select_set(False)
        n.select_set(True)
        bpy.context.view_layer.objects.active = n
        for p in n.data.polygons:
            p.select = p.index not in keep
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_mode(type="FACE")
        bpy.ops.object.mode_set(mode="OBJECT")
        for p in n.data.polygons:
            p.select = p.index not in keep
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.delete(type="FACE")
        bpy.ops.object.mode_set(mode="OBJECT")
        w = coords(n.data)
        w[:, 1] += .42 - (-.25)
        w[:, 0] = mid + (w[:, 0] - mid) * .92
        put(n.data, w)
        g = n.vertex_groups.new(name="extra" + ("L" if sg > 0 else "R"))
        g.add(list(range(len(n.data.vertices))), 1.0, "REPLACE")
        parts.append(n)
    for o in [ob] + parts:
        o.select_set(True)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.join()


# ------------------------------------------------------------------ the skeleton
class Rig:
    """Rest joints (3D), parents and lengths. Every bone runs from its joint to the next one down the chain."""

    def __init__(self, S, v):
        mid = 0.0
        body = v[(v[:, 2] > S["chest"][1] - .06) & (v[:, 2] < S["chest"][1] + .06) & (np.abs(v[:, 1] - S["chest"][0]) < .08)]
        mid = float((body[:, 0].min() + body[:, 0].max()) / 2) if len(body) else 0.0
        near = lambda y, z, r=.07: v[(np.abs(v[:, 1] - y) < r) & (np.abs(v[:, 2] - z) < r)]
        def cx(y, z):
            p = near(y, z)
            return float((p[:, 0].min() + p[:, 0].max()) / 2) if len(p) else mid
        P = lambda yz, x=mid: np.array([x, yz[0], yz[1]])
        hx, chx = cx(*S["hips"]), cx(*S["chest"])
        self.names, self.head, self.tail_, self.parent = [], {}, {}, {}
        def bone(n, a, b, p):
            self.names.append(n); self.head[n] = np.array(a, float); self.tail_[n] = np.array(b, float); self.parent[n] = p
        hips, chest, neck, head, nose = P(S["hips"], hx), P(S["chest"], chx), P(S["neck"], cx(*S["neck"])), P(S["head"], cx(*S["head"])), None
        nose = P(S["nose"], cx(*S["nose"]))
        mids = (hips + chest) / 2
        bone("Root", (0, 0, 0), (0, 0, .15), None)
        bone("Hips", hips, hips + (mids - hips) * .5, "Root")
        bone("Spine", hips + (mids - hips) * .5, hips + (chest - hips) * .68, "Hips")
        bone("Chest", hips + (chest - hips) * .68, chest, "Spine")
        bone("Neck", chest, neck, "Chest")
        bone("Neck2", neck, head, "Neck")
        muzzle = head + (nose - head) * (.45 if not S.get("cat") else .6)
        bone("Head", head, muzzle, "Neck2")
        bone("Muzzle", muzzle, nose, "Head")
        eb, et = S["ear"]
        ev = v[(np.abs(v[:, 1] - eb[0]) < .09) & (v[:, 2] > eb[1] - .02)]
        hw = float(ev[:, 0].max() - ev[:, 0].min()) / 2 if len(ev) else .1
        for sg, n in ((1, "EarL"), (-1, "EarR")):
            bone(n, P(eb, head[0] + sg * hw * .55), P(et, head[0] + sg * hw * .85), "Head")
        T = [P(t, cx(*t)) for t in S["tail"]]
        for k in range(3):
            bone("Tail%d" % (k + 1), T[k], T[k + 1], "Hips" if k == 0 else "Tail%d" % k)
        for leg in LEGS:
            sg = 1 if leg[1] == "L" else -1
            J = list(S[leg[0]])
            if "stride" in S:
                a, b = S["stride"][leg[0] + "fwd"], S["stride"][leg[0] + "back"]
                def side(j):                                           # which side of the body has a paw there
                    p = v[(np.abs(v[:, 1] - j[0]) < .06) & (v[:, 2] < .07 + j[1])]
                    return 1 if p[:, 0].mean() > mid else -1
                J = list((a if side(a[3]) == sg else b) if len(a[3]) == 2 else (a if a[3][2] * sg > b[3][2] * sg else b))
            paw = v[(np.abs(v[:, 1] - J[3][0]) < .13) & (v[:, 2] < .05 + J[3][1]) & ((v[:, 0] - mid) * sg > .01)]
            if len(paw) and "stride" not in S and not S.get("sitting"):
                d = np.median(paw[:, 1]) - J[3][0]                        # one foot often stands a little ahead of the other
                J = [J[0], (J[1][0] + d * .45, J[1][1]), (J[2][0] + d, J[2][1]), (J[3][0] + d, J[3][1])]
            px = float((paw[:, 0].min() + paw[:, 0].max()) / 2) if len(paw) else mid + sg * .1
            top = near(J[0][0], J[0][1], .08)
            tx = mid + sg * float(top[:, 0].max() - top[:, 0].min()) / 2 * .58 if len(top) else px
            X = [tx, tx + (px - tx) * .45, px, px]
            pts = [P(j, x if len(j) == 2 else j[2]) for j, x in zip(J, X)]
            toe = pts[3] + np.array([0, -.06, -.02])
            N = ("Shoulder", "Fore", "Paw") if leg[0] == "F" else ("Thigh", "Shin", "Hock")
            bone(leg + N[0], pts[0], pts[1], "Chest" if leg[0] == "F" else "Hips")
            bone(leg + N[1], pts[1], pts[2], leg + N[0])
            bone(leg + N[2], pts[2], pts[3], leg + N[1])
            bone(leg + "Toe", pts[3], toe, leg + N[2])
        self.mid = mid

    def chain(self, leg):
        N = ("Shoulder", "Fore", "Paw") if leg[0] == "F" else ("Thigh", "Shin", "Hock")
        return [leg + n for n in N] + [leg + "Toe"]


def group_of(bone):
    if bone in ("Root", "Hips", "Spine", "Chest", "Neck"):
        return "body"
    if bone in ("Neck2", "Head"):
        return "head"
    return {"Muz": "muzzle", "Ear": "ears", "Tai": "tail"}.get(bone[:3], "legs")


def armature(rig):
    ad = bpy.data.armatures.new("PetRig")
    ao = bpy.data.objects.new("PetRig", ad)
    bpy.context.scene.collection.objects.link(ao)
    for o in bpy.data.objects:
        o.select_set(False)
    ao.select_set(True)
    bpy.context.view_layer.objects.active = ao
    bpy.ops.object.mode_set(mode="EDIT")
    for n in rig.names:
        b = ad.edit_bones.new(n)
        b.head, b.tail = rig.head[n], rig.tail_[n]
        b.roll = 0
        b.use_connect = False
        if rig.parent[n]:
            b.parent = ad.edit_bones[rig.parent[n]]
        b.use_deform = n != "Root"
    bpy.ops.object.mode_set(mode="OBJECT")
    return ao


def weigh(ob, ao, rig, S):
    """Bone weights (vertices x bones): heat weights on a closed voxel copy of the body, read back at the nearest point."""
    for o in bpy.data.objects:
        o.select_set(False)
    px = ob.copy()
    px.data = ob.data.copy()
    px.vertex_groups.clear()
    bpy.context.scene.collection.objects.link(px)
    bpy.context.view_layer.objects.active = px
    r = px.modifiers.new("vox", "REMESH")
    r.mode, r.voxel_size = "VOXEL", .016
    bpy.ops.object.modifier_apply(modifier="vox")
    bpy.ops.object.mode_set(mode="EDIT")                                  # the body alone, no loose curls
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.mesh.separate(type="LOOSE")
    bpy.ops.object.mode_set(mode="OBJECT")
    bits = [o for o in bpy.context.selected_objects if o.type == "MESH"] + [px]
    px = max(set(bits), key=lambda o: len(o.data.vertices))
    for o in set(bits) - {px}:
        bpy.data.objects.remove(o)
    for o in bpy.data.objects:
        o.select_set(False)
    px.select_set(True)
    ao.select_set(True)
    bpy.context.view_layer.objects.active = ao
    bpy.ops.object.parent_set(type="ARMATURE_AUTO")
    names = rig.names
    W0 = np.zeros((len(px.data.vertices), len(names)))
    gi = {g.index: names.index(g.name) for g in px.vertex_groups if g.name in names}
    for vv in px.data.vertices:
        for g in vv.groups:
            if g.group in gi:
                W0[vv.index, gi[g.group]] = g.weight
    pv = coords(px.data)
    empty = W0.sum(1) < 1e-4
    print("closed copy: %d vertices, %d without weights" % (len(pv), empty.sum()))
    from mathutils.kdtree import KDTree
    use = np.nonzero(~empty)[0]
    if len(use) < 100:
        raise SystemExit("bone heat failed")
    kd = KDTree(len(use))
    for i in use:
        kd.insert(pv[i], int(i))
    kd.balance()
    v = coords(ob.data)
    W = np.zeros((len(v), len(names)))
    for i, p in enumerate(v):
        for _co, j, d in kd.find_n(p, 6):
            W[i] += W0[j] / (d + .004)
    bpy.data.objects.remove(px)
    for sg, side in ((1, "L"), (-1, "R")):                                  # the Yorkie's added hind legs follow their own bones
        g = ob.vertex_groups.get("extra" + side)
        if g is None:
            continue
        for vv in ob.data.vertices:
            if any(x.group == g.index for x in vv.groups):
                z = vv.co.z
                W[vv.index] = 0
                a = np.clip((z - .05) / .05, 0, 1)
                b = np.clip((z - .10) / .10, 0, 1)
                c = np.clip((z - .19) / .10, 0, 1)
                W[vv.index, names.index("H" + side + "Toe")] = 1 - a
                W[vv.index, names.index("H" + side + "Hock")] = a * (1 - b)
                W[vv.index, names.index("H" + side + "Shin")] = a * b * (1 - c)
                W[vv.index, names.index("H" + side + "Thigh")] = a * b * c
    if S.get("sitting"):                                                   # its own tucked hind legs stay part of the rump
        ex = {g.index for g in ob.vertex_groups if g.name.startswith("extra")}
        own = np.array([not any(x.group in ex for x in vv.groups) for vv in ob.data.vertices])
        hind = [names.index(h + n) for h in ("HL", "HR") for n in ("Thigh", "Shin", "Hock", "Toe")]
        W[np.ix_(own, [names.index("Hips")])] += W[np.ix_(own, hind)].sum(1, keepdims=True)
        W[np.ix_(own, hind)] = 0
    if S.get("freetail"):                                                  # a tail hanging against the hind legs moves with the tail alone
        def off(n):
            a, b = rig.head[n], rig.tail_[n]
            t = np.clip((v - a) @ (b - a) / max(1e-9, (b - a) @ (b - a)), 0, 1)
            return np.linalg.norm(v - a - t[:, None] * (b - a), axis=1)
        tail = ["Tail1", "Tail2", "Tail3"]
        T = np.array([off(n) for n in tail])
        hind = [h + n for h in ("HL", "HR") for n in ("Thigh", "Shin", "Hock", "Toe")]
        L = np.min([off(n) for n in hind], axis=0)
        ours = (T.min(0) < S["freetail"]) & (T.min(0) < .8 * L) & (T.argmin(0) > 0)
        W[np.ix_(ours, [names.index(n) for n in hind])] = 0
        thin = ours & (W[:, [names.index(n) for n in tail]].sum(1) < 1e-3)
        W[np.nonzero(thin)[0], [names.index(tail[k]) for k in T.argmin(0)[thin]]] = 1
        print("tail: %d points, %d had only leg weights" % (ours.sum(), thin.sum()))
    if "stride" in S:                                                      # legs that touch in the stride: each vertex goes with the nearer one
        def far(leg):
            c = rig.chain(leg)
            out = np.full(len(v), 9.0)
            for n in c:
                a, b = rig.head[n], rig.tail_[n]
                t = np.clip((v - a) @ (b - a) / max(1e-9, (b - a) @ (b - a)), 0, 1)
                out = np.minimum(out, np.linalg.norm(v - a - t[:, None] * (b - a), axis=1))
            return out
        for e in "FH":
            l, r = [names.index(n) for n in rig.chain(e + "L")], [names.index(n) for n in rig.chain(e + "R")]
            soft = .0015 + .035 * np.clip((v[:, 2] - .26) / .16, 0, 1)       # above the elbows and knees it is one chest, one belly
            k = 1 / (1 + np.exp(np.clip((far(e + "L") - far(e + "R")) / soft, -60, 60)))[:, None]
            k[v[:, 2] < .22] = np.round(k[v[:, 2] < .22])
            both = W[:, l] + W[:, r]
            W[:, l], W[:, r] = both * k, both * (1 - k)
        if S.get("shoulders"):                                               # skin high on the shoulder rides with the chest
            a = .85 * np.clip((v[:, 2] - S["shoulders"][0]) / (S["shoulders"][1] - S["shoulders"][0]), 0, 1)
            for n in ("FLShoulder", "FRShoulder"):
                i = names.index(n)
                W[:, names.index("Chest")] += W[:, i] * a
                W[:, i] *= 1 - a
        low = v[:, 2] < .22                                                  # a paw belongs wholly to its leg
        leg = [i for i, n in enumerate(names) if n[:2] in LEGS]
        W[np.ix_(low, [i for i in range(len(names)) if i not in leg])] *= .02
    # a phone skins with four bones a vertex
    drop = np.argsort(-W, axis=1)[:, 4:]
    np.put_along_axis(W, drop, 0, axis=1)
    return W / np.maximum(W.sum(1, keepdims=True), 1e-9)


def reshape(v, W, rig, *shapes):
    """Scales the bone groups about their joints; every joint moves with its parent, so the parts stay joined."""
    f = {n: np.ones(3) for n in rig.names}
    for sh in shapes:
        for n in rig.names:
            s = (sh or {}).get(group_of(n), (1, 1, 1))
            f[n] *= np.array([s[0], s[2], s[1]])                         # stored across, up, fore and aft; vectors are x, y, z
    new = {}
    out = np.zeros_like(v)
    for k, n in enumerate(rig.names):
        p = rig.parent[n]
        new[n] = rig.head[n].copy() if p is None else new[p] + (rig.head[n] - rig.head[p]) * f[p]
        out += W[:, k:k + 1] * (new[n] + (v - rig.head[n]) * f[n])
    for n in rig.names:
        rig.tail_[n] = new[n] + (rig.tail_[n] - rig.head[n]) * f[n]
    rig.head = new
    paws = [rig.head[l + "Toe"][2] for l in LEGS]
    low = np.percentile(out[:, 2], .3)
    for d in (rig.head, rig.tail_):
        for n in rig.names:
            if n != "Root":
                d[n] = d[n] - np.array([0, 0, low])
    out[:, 2] -= low
    return out


def rescale(v, rig, s):
    y = (rig.head["Hips"][1] + rig.head["Chest"][1]) / 2                     # stands over its own middle
    for d in (rig.head, rig.tail_):
        for n in rig.names:
            if n != "Root":
                d[n] = (d[n] - np.array([rig.mid, y, 0])) * s
    return (v - np.array([rig.mid, y, 0])) * s


# ------------------------------------------------------------------ movement
def rx(a):
    """Turns about the X axis; a > 0 lifts the front (-Y) of a body."""
    c, s = math.cos(-a), math.sin(-a)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])


def rz(a):
    c, s = math.cos(a), math.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])


def ry(a):
    c, s = math.cos(a), math.sin(a)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])


def swing(a, b):
    """The smallest turn that takes direction a to direction b."""
    a, b = a / np.linalg.norm(a), b / np.linalg.norm(b)
    v, c = np.cross(a, b), float(a @ b)
    if c < -.9999:
        return rx(math.pi)
    K = np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])
    return np.eye(3) + K + K @ K / (1 + c)


class Mover:
    """Turns a description of a pose into bone transforms."""

    def __init__(self, rig, S, cat):
        self.r, self.cat, self.S, self.stride = rig, cat, S, "stride" in S
        H = rig.head
        self.legF = np.mean([H[l + "Shoulder"][2] for l in ("FL", "FR")])
        self.legH = np.mean([H[l + "Thigh"][2] for l in ("HL", "HR")])
        self.L = abs(H["Hips"][1] - H["Chest"][1])
        # where the feet stand: under the shoulder, and a little behind the hip
        self.foot = {}
        self.toe = {l: S.get("toes", {}).get(l[0], 0) for l in LEGS}
        for l in LEGS:
            toe = H[l + "Toe"].copy()
            if "stride" in S or S.get("sitting"):
                other = l[0] + ("R" if l[1] == "L" else "L")
                y = H[l + "Shoulder"][1] - S.get("ahead", .03) * self.legF if l[0] == "F" else H[l + "Thigh"][1] + .10 * self.legH
                x = (abs(H[l + "Toe"][0]) + abs(H[other + "Toe"][0])) / 2
                toe = np.array([math.copysign(x, H[l + "Toe"][0]), y, min(H[l + "Toe"][2], H[other + "Toe"][2])])
            self.foot[l] = toe
        self.level = 0.0
        self.lift = 0.0
        if S.get("sitting"):
            d = H["Chest"] - H["Hips"]
            self.level = -math.atan2(d[2], -d[1]) * .92
            self.lift = 0.02 * self.legF
        # lengths of the two upper leg bones, and the standing direction of the lowest
        self.len = {}
        self.pasF, self.pasH = {}, {}
        for l in LEGS:
            c = rig.chain(l)
            self.len[l] = [np.linalg.norm(H[c[i + 1]] - H[c[i]]) for i in range(3)]
            d = H[c[2]] - H[c[3]]
            if "stride" in S:                                               # a square stance, not the stride it was caught in
                n = np.linalg.norm(d)
                a = math.radians(24) if l[0] == "F" else math.radians(22)
                d = np.array([0, math.sin(a) * n, math.cos(a) * n]) if l[0] == "F" else np.array([0, math.sin(a) * n, math.cos(a) * n])
            self.pasF[l] = d

    def pose(self, q):
        """q: hips (dy, dz), torso (turn of the hips, spine, chest), neck, neck2, head turns (all from rest, in the world),
        look (yaw, tilt), tail turns and wag, ears, feet {leg: (dy, dz, pitch, bend)}; returns {bone: (R, position)}."""
        H, r = self.r.head, self.r
        out = {"Root": (np.eye(3), np.zeros(3))}
        lv = self.level
        a = [x + lv for x in q.get("torso", (0, 0, 0))]
        roll, yaw = q.get("roll", 0), q.get("sway", 0)
        base = ry(roll) @ rz(yaw)
        Rh, Rs, Rc = base @ rx(a[0]), rx(a[1]), rz(-yaw * .6) @ rx(a[2])
        hips = H["Hips"] + np.array([q.get("side", 0), q.get("hips", (0, 0))[0], q.get("hips", (0, 0))[1]])
        out["Hips"] = (Rh, hips)
        def child(n, R):
            p = r.parent[n]
            Rp, pp = out[p]
            out[n] = (R, pp + Rp @ (H[n] - H[p]))
        child("Spine", Rs)
        child("Chest", Rc)
        ly, lt = q.get("look", (0, 0))
        nk = [x + lv * .25 for x in q.get("neck", (0, 0, 0))]
        child("Neck", rz(ly * .25) @ rx(nk[0]))
        child("Neck2", rz(ly * .6) @ rx(nk[1]))
        Rhd = rz(ly) @ ry(lt) @ rx(nk[2])
        child("Head", Rhd)
        child("Muzzle", Rhd)
        ear = q.get("ears", 0)
        for n, s in (("EarL", 1), ("EarR", -1)):
            child(n, Rhd @ ry(s * ear * .6) @ rx(ear))
        tl, wag = q.get("tail", (0, 0, 0)), q.get("wag", (0, 0, 0))
        R = Rh @ rx(-lv * .5)
        for k in range(3):
            R = R @ rz(wag[k]) @ rx(tl[k])
            child("Tail%d" % (k + 1), R)
        for l in LEGS:
            self.leg(l, q.get("feet", {}).get(l, (0, 0, 0)), out, q)
        return out

    def leg(self, l, f, out, q):
        H, c = self.r.head, self.r.chain(l)
        fore = l[0] == "F"
        P = self.r.parent[c[0]]
        Rp, pp = out[P]
        top = pp + Rp @ (H[c[0]] - H[P])
        toe = self.foot[l] + np.array([0, f[0], f[1]])
        if len(f) > 3:
            toe[0] += f[3] * (1 if l[1] == "L" else -1)
        Rf = rx(f[2])                                                      # f[2] > 0 lays the pastern back flat, < 0 lifts the heel
        wrist = toe + Rf @ self.pasF[l]
        l1, l2, _ = self.len[l]
        d = wrist - top
        D = np.linalg.norm(d)
        reach = (l1 + l2) * .995
        if D > reach:                                                     # the leg can't get there: the paw comes up with it
            shift = d * (1 - reach / D)
            wrist, toe = wrist - shift, toe - shift
            d = wrist - top
            D = reach
        near = abs(l1 - l2) * 1.03 + 1e-5
        if D < near:                                                      # a leg can't fold up shorter than this: the paw slides along the floor
            w = np.array([.6 if l[1] == "L" else -.6, .8 if d[1] > 0 else -.8, 0])
            b = d @ w
            shift = w * (math.sqrt(b * b + near * near - D * D) - b)
            wrist, toe = wrist + shift, toe + shift
            d = wrist - top
            D = near
        u = d / np.linalg.norm(d)
        pole = np.array([0, 1.0, 0]) if fore else np.array([0, -1.0, 0])      # elbows point back, knees forward
        if l in self.S.get("elbow", {}):                                    # an elbow kept in under the chest
            pole = np.array([self.S["elbow"][l], 1.0, 0])
        if "pole" in q and not fore:
            pole = np.array([(1 if l[1] == "L" else -1) * q["pole"], -1.0, q["poleup"]])
        pole = pole - u * (pole @ u)
        pole /= np.linalg.norm(pole)
        ca = np.clip((l1 * l1 + D * D - l2 * l2) / (2 * l1 * D), -1, 1)
        joint = top + u * l1 * ca + pole * l1 * math.sqrt(max(0, 1 - ca * ca))
        R1 = swing(H[c[1]] - H[c[0]], joint - top)
        R2 = swing(H[c[2]] - H[c[1]], wrist - joint)
        R3 = swing(H[c[3]] - H[c[2]], toe - wrist)
        out[c[0]] = (R1, top)
        out[c[1]] = (R2, joint)
        out[c[2]] = (R3, wrist)
        out[c[3]] = (rx((f[2] * .5 if f[2] < 0 else 0) + self.toe[l]), toe)


def ease(t):
    t = min(1, max(0, t))
    return t * t * (3 - 2 * t)


def mix(a, b, t):
    """Blends two pose descriptions."""
    out = {}
    for k in set(a) | set(b):
        x, y = a.get(k), b.get(k)
        if k == "feet":
            z = (0, 0, 0, 0)
            pad = lambda p: tuple(p) + (0,) * (4 - len(p))
            out[k] = {l: tuple(np.array(pad((x or {}).get(l, z))) * (1 - t) + np.array(pad((y or {}).get(l, z))) * t) for l in LEGS}
            continue
        if x is None or y is None:
            x = np.zeros_like(np.array(y, float)) if x is None else x
            y = np.zeros_like(np.array(x, float)) if y is None else y
        r = np.array(x, float) * (1 - t) + np.array(y, float) * t
        out[k] = float(r) if r.ndim == 0 else tuple(r)
    return out


def add(a, b):
    out = dict(a)
    for k, y in b.items():
        if k == "feet":
            f = dict(a.get("feet", {}))
            for l, p in y.items():
                q = f.get(l, (0, 0, 0))
                n = max(len(p), len(q))
                f[l] = tuple(np.array(tuple(q) + (0,) * (n - len(q))) + np.array(tuple(p) + (0,) * (n - len(p))))
            out[k] = f
        elif k in a:
            r = np.array(a[k], float) + np.array(y, float)
            out[k] = float(r) if r.ndim == 0 else tuple(r)
        else:
            out[k] = y
    return out


def poses(M):
    """The still poses everything else moves between, with the rump of a sitting or lying animal right on the floor."""
    sink = [0.0, 0.0]
    n = M.r.names
    if M.stride:                                                            # paws caught in the air come down until each one touches
        for k in range(5):
            q = settle(M, sink)[0]
            for l in LEGS:
                toe = M.W[:, n.index(l + "Toe")] > .5
                if k == 0 and l[0] not in M.S.get("toes", {}):              # and each paw lies flat, whatever part of the stride it was in
                    best = []
                    for a in np.linspace(-1.2, 1.2, 49):
                        M.toe[l] = a
                        best.append((np.std(skin(M, q, toe)[:, 2]), a))
                    M.toe[l] = min(best)[1]
                paw = M.W[:, [n.index(k) for k in M.r.chain(l)[2:]]].sum(1) > .7
                M.foot[l][2] -= np.percentile(skin(M, q, paw)[:, 2], 1)
    rump = M.W[:, [n.index(k) for k in ("Hips", "HLThigh", "HRThigh")]].sum(1) > .7
    for _ in range(4):
        P = settle(M, sink)
        for k in (0, 1):
            sink[k] += np.percentile(skin(M, P[k + 1], rump)[:, 2], .5) - .004 * M.legH
    return P


def skin(M, q, some):
    """Where the skin of a pose lies."""
    T = M.pose(q)
    v, W = M.v[some], M.W[some]
    out = np.zeros_like(v)
    for k, b in enumerate(M.r.names):
        R, p = T[b]
        out += W[:, k:k + 1] * ((v - M.r.head[b]) @ R.T + p)
    return out / W.sum(1, keepdims=True)


def settle(M, sink):
    r, cat = M.r, M.cat
    H = r.head
    st = {"hips": (0, M.lift), "torso": (0, 0, 0), "tail": (0, 0, 0)}
    if M.level:                                                             # the Yorkie: lift the hips until the back is level
        d = H["Chest"] - H["Hips"]
        up = d - rx(M.level) @ d
        st["hips"] = (up[1], up[2] + M.lift)
    st["torso"] = (M.S.get("pitch", 0),) * 3                                # a rump modeled higher than the withers comes down level
    if M.stride:                                                            # caught in a run: straighten up until the legs are nearly straight
        st["hips"] = (st["hips"][0], st["hips"][1] - .15 * M.legF)
        for _ in range(200):
            P = M.pose(st)
            f = 0
            for l in LEGS:
                c = r.chain(l)
                wrist = M.foot[l] + M.pasF[l]
                f = max(f, np.linalg.norm(wrist - P[c[0]][1]) / (M.len[l][0] + M.len[l][1]) / (M.S.get("tall", .98) if l[0] == "F" else .955))
            if f >= 1:
                break
            st["hips"] = (st["hips"][0], st["hips"][1] + .004 * M.legF)
    st["neck"], st["tail"] = M.S.get("neckup", (0, 0, 0)), M.S.get("taildown", (0, 0, 0))
    hip0 = M.pose(st)["Hips"][1]
    pawH = np.mean([M.foot[l][2] for l in ("HL", "HR")])
    lenH = np.mean([M.len[l][2] for l in ("HL", "HR")])
    # sitting: the rump near the floor, the hind paws flat in front of it, the front legs upright. The back tips until the
    # shoulders stand at (almost) their usual height over the front paws
    seat = (.34 if not cat else .30) * M.legH + pawH
    seat = max(.12 * M.legH, seat - sink[0])
    P0 = M.pose(st)
    sh0 = (P0["FLShoulder"][1] + P0["FRShoulder"][1]) / 2
    arm = sh0 - hip0
    want_z = sh0[2] - (.05 if not cat else .02) * M.legF - seat
    th = 0.0
    while th < 1.25 and (rx(th) @ arm)[2] < want_z:
        th += .01
    now = rx(th) @ arm
    dy, dz = sh0[1] + .03 * M.legF - now[1] - hip0[1], seat - hip0[2]
    flat = math.radians(66)
    hipy = hip0[1] + dy
    fy = {l: M.foot[l][1] for l in ("HL", "HR")}
    want = hipy - .55 * lenH - M.S.get("sitfeet", .34 if not cat else .36) * M.legH
    sit = {"hips": (st["hips"][0] + dy, st["hips"][1] + dz), "torso": (th * 1.06, th, th * .93), "neck": (th * .40, th * .15, -.02), "pole": .60, "poleup": .45,
           "tail": (-th - (.1 if not cat else .15), .15, .2 if not cat else .1), "wag": (0, 0, 0),
           "feet": {"HL": (want - fy["HL"], 0, flat, .10 * M.legH), "HR": (want - fy["HR"], 0, flat, .10 * M.legH),
                    "FL": (.04 * M.legF, 0, 0), "FR": (.04 * M.legF, 0, 0)}}
    # lying like a sphinx: chest and hips on the floor, forearms stretched ahead, hind legs folded beside the belly
    v = M.v
    trunk = M.W[:, [i for i, n in enumerate(r.names) if n[:2] in LEGS or n[:4] == "Tail"]].sum(1) < .25
    def under(y):
        k = (np.abs(v[:, 1] - y) < .12 * M.L) & trunk
        return np.percentile(v[k, 2], 2) if k.any() else 0
    belly = under(H["Chest"][1] * .7 + H["Hips"][1] * .3)
    down = -(belly if not M.level else .24 * M.legF) + .01 * M.legH
    hipz = M.S.get("lay", .29 if not cat else .38) * M.legH + pawH
    drop = max(max(hipz - sink[1], .12 * M.legH) - hip0[2], down - .30 * np.linalg.norm(arm))
    tip = math.asin(np.clip((down - drop) / np.linalg.norm(arm), 0, .5))   # the rump lies lower than the deep chest
    fwd = -(M.len["FL"][1] * .95)
    # The knee lies low, ahead of the hip and out to the side; the shin runs back from it along the floor to the hock, and
    # the foot points ahead. (With the hock right under the hip, a shin longer than the thigh stood the knee up in the air.)
    t1, t2 = (np.mean([M.len[l][i] for l in ("HL", "HR")]) for i in (0, 1))
    low, out_ = pawH + .16 * M.legH, .75
    rise = np.clip(low - (hip0[2] + drop), -.8 * t1, .8 * t1)
    ahead = math.sqrt(t1 * t1 - rise * rise) / math.hypot(1, out_)
    hipx = np.mean([abs(H[l + "Thigh"][0]) for l in ("HL", "HR")])
    footx = np.mean([abs(M.foot[l][0]) for l in ("HL", "HR")])
    side = max(footx, hipx + ahead * out_ * .6)
    back = math.sqrt(max(.01 * t2 * t2, t2 * t2 - (low - pawH) ** 2 - (hipx + ahead * out_ - side) ** 2))
    fold = hip0[1] - ahead + back - lenH
    lie = {"hips": (st["hips"][0], st["hips"][1] + drop), "torso": (tip, tip, tip), "neck": (.05 + tip * .5, .02, -.02), "pole": out_, "poleup": rise / ahead,
           "tail": (-.45 - tip if not cat else -.3 - tip, .1, .15), "wag": (0, 0, 0),
           "feet": {"FL": (fwd, .01 * M.legF, math.radians(66)), "FR": (fwd * .93, .01 * M.legF, math.radians(66)),
                    "HL": (fold - fy["HL"], 0, flat, side - footx), "HR": (fold - fy["HR"] - .05 * M.legH, 0, flat, side - footx)}}
    for q in (sit, lie):
        q["neck"] = tuple(np.array(q["neck"]) + np.array(st["neck"]) * (.6, .6, 1))
        q["tail"] = tuple(np.array(q["tail"]) + st["tail"])
    thick = .10 * M.legH
    def off_floor(q):                                                       # no tail goes through the floor
        t = list(q["tail"])
        for _ in range(90):
            T = M.pose(dict(q, tail=tuple(t)))
            zs = []
            for n in ("Tail1", "Tail2", "Tail3"):
                R, p = T[n]
                zs.append((p + R @ (r.tail_[n] - r.head[n]))[2])
            if min(zs) > thick:
                break
            k = int(np.argmax(np.array(zs) <= thick))
            t[k] -= .04
        return dict(q, tail=tuple(t))
    if cat:                                                                  # wrapped round to one side
        sit["wag"] = lie["wag"] = (.55, .65, .7)
    sit, lie, st = off_floor(sit), off_floor(lie), off_floor(st)
    # asleep: the head laid down on the forearms
    n0 = M.pose(lie)
    hz = n0["Head"][1][2]
    N = np.linalg.norm(H["Head"] - H["Neck"])
    hd = M.W[:, [r.names.index("Head"), r.names.index("Muzzle")]].sum(1) > .6
    chin = np.percentile(v[hd, 2], 6)
    target = (H["Head"][2] - chin) + .06 * M.legF
    a = 0.0
    for k in range(60):
        a = -k * .025
        z = M.pose(dict(lie, neck=(a, a * 1.05, a * .30 + .06)))["Head"][1][2]
        if z <= target:
            break
    sleep = dict(lie, neck=(a, a * 1.05, a * .30 + .06), look=(.12, .05), ears=-.12 if not cat else 0)
    return st, sit, lie, sleep


def clips(M):
    """All the movements: name -> (list of poses at FPS, loops)."""
    st, sit, lie, sleep = poses(M)
    cat = M.cat
    LF, LH = M.legF, M.legH
    out = {}
    wave = lambda t, n=1, p=0.0: math.sin(2 * math.pi * (n * t + p))

    def gait(N, stride, duty, phase, lift, bob, swayA, nod, tail, wagA, crouch):
        fr = []
        for i in range(N):
            t = i / N
            feet = {}
            for l in LEGS:
                u = (t + phase[l]) % 1
                S_ = stride
                if u < duty:                                              # on the ground, going back under the body
                    s = u / duty
                    y, z, p = -S_ / 2 + S_ * s, 0, 0
                    if s > .72:
                        p = -math.radians(34) * ease((s - .72) / .28)       # the heel comes up before the paw leaves
                        z = 0
                else:
                    s = (u - duty) / (1 - duty)
                    y = S_ / 2 - S_ * ease(s)
                    z = lift * math.sin(math.pi * min(1, s * 1.05)) ** 1.3 if s < .95 else 0
                    p = -math.radians(34 + 34 * math.sin(math.pi * min(1, s * 1.3))) * (1 - ease((s - .45) / .5)) if s < .95 else 0
                feet[l] = (y, z, p)
            q = add(st, {"hips": (0, -crouch * LH + bob * LH * wave(t, 2, .1)), "torso": (.012 * wave(t, 2, .30), 0, .012 * wave(t, 2, .05)),
                         "roll": .035 * wave(t, 1, .05), "sway": swayA * wave(t, 1, .2), "neck": (nod * wave(t, 2, .35), nod * .6 * wave(t, 2, .4), -nod * .5 * wave(t, 2, .4)),
                         "tail": tail, "wag": (wagA * wave(t, 1), wagA * wave(t, 1, -.12), wagA * wave(t, 1, -.24)), "feet": feet})
            fr.append(q)
        return fr

    def room(share, down):                                                  # how long a step the legs can reach
        P, out = M.pose(st), 9.0
        for l in LEGS:
            c = M.r.chain(l)
            h = P[c[0]][1][2] - down * LH - (M.foot[l] + M.pasF[l])[2]
            out = min(out, 2 * math.sqrt(max(1e-6, ((M.len[l][0] + M.len[l][1]) * .995) ** 2 - h * h)) * share)
        return out

    base = {"HL": 0.0, "FL": .75, "HR": .5, "FR": .25}
    up = (.0, .05, .05) if not cat else (.45, .25, .1)
    leg = min(LF, LH)
    wS, wN = (.78 if not cat else .82) * leg, 28 if not cat else 30
    wS = min(wS, max(.45 * leg, room(1.15, .035)))
    out["Walk"] = (gait(wN, wS, .62, base, .10 * leg, .012, .03, .03, up, .16 if not cat else .06, .035 if not cat else .06), True)
    diag = {"HL": 0.0, "FR": 0.0, "HR": .5, "FL": .5}
    tS, tN = .84 * leg, 16
    tS = min(tS, max(.55 * leg, room(1.25, .05)))
    out["Trot"] = (gait(tN, tS, .46, diag, .20 * leg, .035, .02, .02, (up[0] + .12, up[1], up[2]), .14 if not cat else .05, .05), True)
    # The gallop: the hind paws push off one just after the other, the body stretches out over the ground, the front paws land one
    # after the other and the back rounds to bring the hind paws far under. Dogs run beside a horse with it (B1746).
    rN, duty = 12, .26
    rS = min(1.05 * leg, max(.62 * leg, room(1.55, .09)))
    fast = []
    for i in range(rN):
        t = i / rN
        feet = {}
        for l, ph in (("HL", .0), ("HR", -.10), ("FL", .50), ("FR", .40)):
            u, reach = (t + ph) % 1, rS * (1.15 if l[0] == "F" else 1.0)
            if u < duty:
                s = u / duty
                feet[l] = (-reach / 2 + reach * s, 0, -math.radians(38) * ease((s - .6) / .4))
            else:                                                          # thrown out behind, folded up under the body, reaching ahead
                s = (u - duty) / (1 - duty)
                y = reach / 2 + .16 * leg * math.sin(math.pi * min(1, s * 2.2)) - reach * ease(s) - .10 * leg * math.sin(math.pi * max(0, s * 2 - 1))
                feet[l] = (y, (.36 if l[0] == "F" else .30) * leg * math.sin(math.pi * s) ** 1.2, -math.radians(75) * math.sin(math.pi * min(1, .12 + s * .95)) * (1 - ease((s - .7) / .3)))
        bend = wave(t, 1, .02)                                             # +: stretched out, just after the hind paws leave
        fast.append(add(st, {"hips": (0, -.07 * LH + .05 * LH * wave(t, 1, -.14)), "torso": (.10 * bend, -.13 * bend, -.09 * bend), "sway": 0,
                             "neck": (-.16 + .07 * wave(t, 1, .30), -.08, .10 - .05 * wave(t, 1, .30)), "tail": (up[0] + .30, up[1], up[2]),
                             "wag": (.05 * wave(t, 1),) * 3, "feet": feet}))
    out["Run"] = (fast, True)
    speeds = {"walk": wS / .62 / (wN / FPS), "trot": tS / .46 / (tN / FPS), "run": rS / duty / (rN / FPS)}

    def idle(p0, N, look, wagA, wagN, breath, tilt=0.0):
        fr = []
        for i in range(N):
            t = i / N
            b = wave(t, max(1, round(N / 66)))
            fr.append(add(p0, {"hips": (0, .004 * LH * b * breath), "torso": (.004 * b * breath, 0, -.008 * b * breath), "neck": (.012 * b * breath, 0, 0),
                               "look": (look * (wave(t) * .7 + wave(t, 2, .2) * .4), tilt * wave(t, 1, .3)),
                               "wag": tuple(wagA * wave(t, wagN, -.1 * k) for k in range(3))}))
        return fr

    def go(a, b, N, hop=0.0):
        fr = []
        for i in range(N + 1):
            t = ease(i / N)
            q = mix(a, b, t)
            if hop:
                q = add(q, {"neck": (-hop * math.sin(math.pi * i / N), 0, 0)})
            fr.append(q)
        return fr

    if cat:
        st_i = add(st, {"tail": (.25, .2, .15)})
        out["Stand"] = (idle(st_i, 132, .30, .10, 2, 1), True)
        out["Happy"] = (idle(add(st, {"tail": (.75, .25, .1), "neck": (.10, .05, 0)}), 64, .16, .12, 2, 1.4, .12), True)
    else:
        out["Stand"] = (idle(st, 132, .30, .16, 6, 1), True)
        hp = idle(add(st, {"tail": (.18, .05, 0), "neck": (.10, .05, 0)}), 60, .14, .50, 7, 1.6, .10)
        for i, q in enumerate(hp):                                          # the whole back end wags along
            hp[i] = add(q, {"sway": .045 * wave(i / 60, 7, .1), "roll": .02 * wave(i / 60, 7, .1)})
        out["Happy"] = (hp, True)
    out["SitDown"] = (go(st, sit, 24, .10), False)
    out["Sit"] = (idle(sit, 132, .34, .10 if not cat else .05, 5 if not cat else 2, 1.2, .06), True)
    out["LieDown"] = (go(st, sit, 20, .10)[:-1] + go(sit, lie, 24, .08), False)
    out["Lie"] = (idle(lie, 132, .36, .06, 3, 1.3, .05), True)
    out["DozeOff"] = (go(lie, sleep, 40), False)
    out["Sleep"] = (idle(sleep, 120, 0, 0, 1, 2.2), True)
    # eating: the head goes down to a bowl on the floor just ahead of the paws
    a, best = 0.0, None
    for k in range(80):
        a = -k * .02
        q = add(st, {"hips": (0, -.03 * LH), "torso": (-.05, -.05, -.06), "neck": (a, a * 1.15, a * .75), "feet": {"FL": (-.05 * LF, 0, 0), "FR": (.05 * LF, 0, 0)}})
        P = M.pose(q)
        R, p = P["Muzzle"]
        tip = p + R @ (M.r.tail_["Muzzle"] - M.r.head["Muzzle"])
        best = q
        if tip[2] < .16 * LF:
            break
    eat = []
    for i in range(48):
        t = i / 48
        eat.append(add(best, {"neck": (.035 * wave(t, 4), .02 * wave(t, 4, .2), .05 * wave(t, 4, .3)), "wag": tuple(.14 * wave(t, 3, -.1 * k) for k in range(3))}))
    out["EatDown"] = (go(st, best, 18), False)
    out["Eat"] = (eat, True)
    if not cat:                                                            # the play bow: elbows down, tail up
        bow = add(st, {"torso": (-.42, -.42, -.42), "hips": (.10 * LH, .02 * LH), "neck": (.10, .20, .12), "tail": (.35, .1, .05), "feet": {"FL": (-.42 * LF, .0, math.radians(60)), "FR": (-.42 * LF, .0, math.radians(60))}})
        seq = go(st, bow, 10)
        for i in range(34):
            seq.append(add(bow, {"wag": tuple(.5 * wave(i / 34, 5, -.1 * k) for k in range(3)), "hips": (0, .02 * LH * abs(wave(i / 34, 1.5)))}))
        out["Bow"] = (seq + go(bow, st, 12), False)
    return out, speeds


def bake(ao, M, C):
    """Writes the clips as actions, every second frame a key."""
    names = M.r.names
    rest = {b.name: np.array(b.matrix_local) for b in ao.data.bones}
    ao.animation_data_create()
    for clip, (frames, loop) in C.items():
        act = bpy.data.actions.new(clip)
        act.use_fake_user = True
        ks = list(range(0, len(frames), 2))
        if loop:
            seq = [(k, frames[k]) for k in ks if k < len(frames) - 1] + [(len(frames), frames[0])]
        else:
            seq = [(k, frames[k]) for k in ks] + ([(len(frames) - 1, frames[-1])] if ks[-1] != len(frames) - 1 else [])
        loc = {n: [] for n in names}
        rot = {n: [] for n in names}
        for _k, q in seq:
            T = M.pose(q)
            W = {}
            for n in names:
                R, p = T[n]
                X = np.eye(4)
                X[:3, :3] = R @ rest[n][:3, :3]
                X[:3, 3] = p
                W[n] = X
                par = M.r.parent[n]
                if par is None:
                    b = np.linalg.inv(rest[n]) @ X
                else:
                    b = np.linalg.inv(np.linalg.inv(rest[par]) @ rest[n]) @ np.linalg.inv(W[par]) @ X
                loc[n].append(b[:3, 3])
                rot[n].append(np.array(Matrix(b[:3, :3].tolist()).to_quaternion()))
        fr = [float(k) for k, _q in seq]
        for n in names:
            Q = np.array(rot[n])
            for i in range(1, len(Q)):
                if Q[i] @ Q[i - 1] < 0:
                    Q[i] = -Q[i]
            for path, A in (("rotation_quaternion", Q), ("location", np.array(loc[n]))):
                if path == "location" and n != "Hips":                       # as in the game: only turns below the hips
                    continue
                for ch in range(A.shape[1]):
                    fc = act.fcurves.new('pose.bones["%s"].%s' % (n, path), index=ch, action_group=n)
                    fc.keyframe_points.add(len(fr))
                    fc.keyframe_points.foreach_set("co", np.array([fr, A[:, ch]]).T.ravel())
                    for kp in fc.keyframe_points:
                        kp.interpolation = "LINEAR"
        tr = ao.animation_data.nla_tracks.new()
        tr.name = clip
        s = tr.strips.new(clip, 0, act)
        s.name = clip
        tr.mute = False


def export(ob, ao, path):
    """The model and its bones; the movements go in their own small file (movements())."""
    # The file keeps the bones as they stand when it is written, and PetMotion turns them from there: they must be at rest, not
    # in the last frame of the last clip (which hung every cat's head; Blender puts them right on import, so it never shows).
    if ao.animation_data:
        for tr in ao.animation_data.nla_tracks:
            tr.mute = True
        ao.animation_data.action = None
    for pb in ao.pose.bones:
        pb.matrix_basis = Matrix.Identity(4)
    bpy.context.view_layer.update()
    for o in bpy.data.objects:
        o.select_set(o in (ob, ao))
    bpy.context.view_layer.objects.active = ao
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, object_types={"ARMATURE", "MESH"}, add_leaf_bones=False, bake_anim=False,
                             path_mode="STRIP", mesh_smooth_type="FACE", use_armature_deform_only=False, axis_forward="-Z", axis_up="Y",
                             apply_scale_options="FBX_SCALE_ALL")


def movements(M, C, info, path):
    """All clips in one compact file, read by Assets/Pets/Scripts/PetMotion.cs. As FBX curves they took 2 MB a pet; this is
    about 70 KB. Every second frame holds the hips' place and, for each bone, its turn from the rest pose, both in Unity's axes
    (x, y, z of Blender become -x, z, -y) and in the model's space."""
    X = np.array([[-1, 0, 0], [0, 0, 1], [0, -1, 0]], float)
    names = M.r.names
    out = [struct.pack("<4sB", b"PET2", len(names))]
    text = lambda t: struct.pack("<B", len(t)) + t.encode()
    out += [text(n) for n in names]
    out.append(struct.pack("<6f", info["walk"], info["trot"], info["run"], info["height"], info["length"], info["width"]))
    out.append(struct.pack("<B", len(C)))
    for clip, (frames, loop) in C.items():
        ks = list(range(0, len(frames), 2))
        if not loop and ks[-1] != len(frames) - 1:
            ks.append(len(frames) - 1)
        out.append(text(clip) + struct.pack("<BH", loop, len(ks)))
        for k in ks:
            T = M.pose(frames[k])
            out.append(struct.pack("<3f", *(X @ T["Hips"][1])))
            for n in names:
                q = Matrix((X @ T[n][0] @ X.T).tolist()).to_quaternion()
                out.append(struct.pack("<4h", *[int(round(max(-1, min(1, c)) * 32767)) for c in (q.x, q.y, q.z, q.w)]))
    open(path, "wb").write(b"".join(out))


def lay_out(ob, W, names, rounds):
    """One new texture layout for the whole animal, with the head given twice its share."""
    me = ob.data
    n = me.uv_layers.new(name="Coat")
    me.uv_layers.active = n
    for o in bpy.data.objects:
        o.select_set(o is ob)
    bpy.context.view_layer.objects.active = ob
    v = coords(me)                                                         # cut on a smoothed copy, so shaggy fur gives few large pieces
    e = np.empty(len(me.edges) * 2, int)
    me.edges.foreach_get("vertices", e)
    e = e.reshape(-1, 2)
    s = v.copy()
    for _ in range(rounds):
        t, c = s.copy(), np.ones(len(s))
        np.add.at(t, e[:, 0], s[e[:, 1]]); np.add.at(t, e[:, 1], s[e[:, 0]])
        np.add.at(c, e[:, 0], 1); np.add.at(c, e[:, 1], 1)
        s = t / c[:, None]
    piece = np.arange(len(v))                                              # eyeballs and teeth are pieces of their own: not smoothed away
    while True:
        a = np.minimum(piece[e[:, 0]], piece[e[:, 1]])
        q = piece.copy()
        np.minimum.at(q, e[:, 0], a); np.minimum.at(q, e[:, 1], a)
        if (q == piece).all():
            break
        piece = q
    small = np.bincount(piece, minlength=len(v))[piece] < .06 * len(v)
    s[small] = v[small]
    put(me, s)
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.uv.smart_project(angle_limit=math.radians(66), island_margin=.004, scale_to_bounds=False)
    bpy.ops.object.mode_set(mode="OBJECT")
    put(me, v)
    head = W[:, [names.index(b) for b in ("Head", "Muzzle", "EarL", "EarR")]].sum(1)
    u = np.empty(len(me.loops) * 2)
    me.uv_layers["Coat"].data.foreach_get("uv", u)
    u = u.reshape(-1, 2)
    li = np.empty(len(me.loops), int)
    me.loops.foreach_get("vertex_index", li)
    # islands: loops joined through shared (vertex, uv) and through their face
    key = {}
    par = list(range(len(me.polygons)))
    def find(x):
        while par[x] != x:
            par[x] = par[par[x]]
            x = par[x]
        return x
    for p in me.polygons:
        for l in p.loop_indices:
            k = (li[l], round(u[l, 0], 5), round(u[l, 1], 5))
            if k in key:
                par[find(p.index)] = find(key[k])
            else:
                key[k] = p.index
    isl = {}
    for p in me.polygons:
        isl.setdefault(find(p.index), []).extend(p.loop_indices)
    me.calc_loop_triangles()
    a3, a2 = {}, {}
    for t in me.loop_triangles:                                             # every piece gets texels by its true size
        q = u[list(t.loops)]
        f = find(t.polygon_index)
        a3[f] = a3.get(f, 0) + t.area
        a2[f] = a2.get(f, 0) + abs(np.cross(q[1] - q[0], q[2] - q[0])) / 2
    for f, ls in isl.items():
        k = math.sqrt(a3[f] / max(a2[f], 1e-9)) if a2[f] > 1e-9 else 1
        k = min(k, .02 / max(1e-6, np.ptp(u[ls], axis=0).max()) * 60)
        k *= 1 + .9 * float(np.clip(head[li[ls]].mean() * 1.4 - .2, 0, 1))
        c = u[ls].mean(0)
        u[ls] = c + (u[ls] - c) * k
    me.uv_layers["Coat"].data.foreach_set("uv", u.ravel())
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.uv.select_all(action="SELECT")
    bpy.ops.uv.pack_islands(rotate=True, scale=True, margin=.004)
    bpy.ops.object.mode_set(mode="OBJECT")


def pixels(img):
    a = np.empty(img.size[0] * img.size[1] * 4, np.float32)
    img.pixels.foreach_get(a)
    return a.reshape(img.size[1], img.size[0], 4)


def source_image(mat):
    if not mat or not mat.use_nodes:
        return None
    for l in mat.node_tree.links:
        if l.to_socket.name == "Base Color":
            seen, todo = set(), [l.from_node]
            while todo:
                n = todo.pop()
                if n.type == "TEX_IMAGE":
                    return n.image
                if n not in seen:
                    seen.add(n)
                    todo += [k.from_node for s in n.inputs for k in s.links]
    return None


def maps(ob, W, N=1024):
    """Texel maps (row 0 at the bottom, as Blender stores pictures)."""
    me = ob.data
    v = coords(me)
    me.calc_loop_triangles()
    uo = np.empty(len(me.loops) * 2); me.uv_layers["UV"].data.foreach_get("uv", uo); uo = uo.reshape(-1, 2)
    un = np.empty(len(me.loops) * 2); me.uv_layers["Coat"].data.foreach_get("uv", un); un = un.reshape(-1, 2)
    vn = np.empty(len(v) * 3); me.vertices.foreach_get("normal", vn); vn = vn.reshape(-1, 3)
    imgs = [(lambda i: pixels(i) if i else None)(source_image(m)) for m in me.materials]
    base = [np.array(m.node_tree.nodes["Principled BSDF"].inputs[0].default_value[:3]) if m and m.use_nodes and "Principled BSDF" in m.node_tree.nodes
            else np.array([.5, .5, .5]) for m in me.materials]
    pos, nrm, src = (np.zeros((N, N, 3), np.float32) for _ in range(3))
    wt = np.zeros((N, N, W.shape[1]), np.float16)
    tri_ = np.full((N, N), -1, np.int32)
    for t in me.loop_triangles:
        P = un[list(t.loops)] * N - .5
        lo, hi = np.floor(P.min(0) - 1).astype(int), np.ceil(P.max(0) + 1).astype(int)
        lo, hi = np.maximum(lo, 0), np.minimum(hi, N - 1)
        X, Y = np.meshgrid(np.arange(lo[0], hi[0] + 1), np.arange(lo[1], hi[1] + 1))
        d = (P[1, 0] - P[0, 0]) * (P[2, 1] - P[0, 1]) - (P[2, 0] - P[0, 0]) * (P[1, 1] - P[0, 1])
        if abs(d) < 1e-9:
            continue
        b = ((X - P[0, 0]) * (P[2, 1] - P[0, 1]) - (P[2, 0] - P[0, 0]) * (Y - P[0, 1])) / d
        c = ((P[1, 0] - P[0, 0]) * (Y - P[0, 1]) - (X - P[0, 0]) * (P[1, 1] - P[0, 1])) / d
        a = 1 - b - c
        k = np.minimum(np.minimum(a, b), c) >= -.02
        if not k.any():
            continue
        y, x = Y[k], X[k]
        B = np.stack([a[k], b[k], c[k]], 1)
        B = np.clip(B, 0, 1); B /= B.sum(1, keepdims=True)
        i = list(t.vertices)
        pos[y, x], nrm[y, x], wt[y, x] = B @ v[i], B @ vn[i], B @ W[i]
        tri_[y, x] = t.index
        im = imgs[t.material_index]
        if im is None:
            src[y, x] = base[t.material_index]
        else:
            uv = B @ uo[list(t.loops)]
            h, w = im.shape[:2]
            fx, fy = (uv[:, 0] % 1) * w - .5, (uv[:, 1] % 1) * h - .5
            r = max(1, int(round(w / N / 1.5)))                              # a small box filter when the source is finer
            acc = 0
            for oy in range(r):
                for ox in range(r):
                    acc = acc + im[np.round(fy + oy - (r - 1) / 2).astype(int) % h, np.round(fx + ox - (r - 1) / 2).astype(int) % w, :3]
            src[y, x] = acc / (r * r)
    return dict(pos=pos, nrm=nrm, src=src, wt=wt, on=tri_ >= 0)


def shade(ob, N=1024):
    """How open to the sky each texel is."""
    sc = bpy.context.scene
    sc.render.engine = "CYCLES"
    sc.cycles.samples = 24
    sc.world = bpy.data.worlds.new("sky")
    sc.world.light_settings.distance = .25
    img = bpy.data.images.new("ao", N, N, float_buffer=True)
    m = bpy.data.materials.new("ao")
    m.use_nodes = True
    t = m.node_tree.nodes.new("ShaderNodeTexImage")
    t.image = img
    m.node_tree.nodes.active = t
    old = list(ob.data.materials)
    for i in range(len(old)):
        ob.data.materials[i] = m
    ob.data.uv_layers.active = ob.data.uv_layers["Coat"]
    ob.data.uv_layers["Coat"].active_render = True
    for o in bpy.data.objects:
        o.select_set(o is ob)
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.bake(type="AO", margin=4)
    return pixels(img)[..., 0]


def make_body(folder, name, work):
    S = SOURCES[name]
    ob = load(folder, name)
    trim(ob, S["tris"])
    if S.get("sitting"):
        yorkie_stands(ob)
    v = coords(ob.data)
    rig = Rig(S, v)
    ao = armature(rig)
    W = weigh(ob, ao, rig, S)
    bpy.data.objects.remove(ao)
    if "stride" in S:                                                      # paws modeled touching each other come apart
        import bmesh
        side = [sum(W[:, rig.names.index(n)] * k for leg, k in ((e + "L", 1), (e + "R", -1)) for n in rig.chain(leg)[1:]) for e in "FH"]
        bm = bmesh.new()
        bm.from_mesh(ob.data)
        low = v[:, 2] < .22
        def joins(q, f):
            a = [q[x.index] for x in f.verts]
            if min(v[x.index, 2] for x in f.verts) > .27:                    # chest and belly skin stays whole
                return False
            cut = .0 if all(low[x.index] for x in f.verts) else .05
            return max(a) > cut and min(a) < -cut
        bad = [f for f in bm.faces if any(joins(q, f) for q in side)]
        print("%d faces joined two legs" % len(bad))
        bmesh.ops.delete(bm, geom=bad, context="FACES_ONLY")
        bm.to_mesh(ob.data)
        bm.free()
        assert len(ob.data.vertices) == len(W)
    lay_out(ob, W, rig.names, S.get("smooth", 5))
    m = maps(ob, W)
    m["ao"] = shade(ob)
    np.savez(os.path.join(work, name + "_maps.npz"), names=np.array(rig.names), mid=rig.mid, **m)
    np.savez(os.path.join(work, name + "_weights.npz"), W=W)
    ob.data.uv_layers.remove(ob.data.uv_layers["UV"])
    ob.data.materials.clear()
    ob.data.materials.append(bpy.data.materials.new("PetCoat"))
    ob.name = "Pet"
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(work, name + "_body.blend"))
    print("BODY", name, len(ob.data.polygons), "tris, texture used %.0f%%" % (100 * m["on"].mean()))


def make(folder, breed, age):
    B = BREEDS[breed]
    young = age == "young"
    src = B["puppy"] if young and "puppy" in B else B["body"]
    S = SOURCES[src]
    bpy.ops.wm.open_mainfile(filepath=os.path.join(folder, src + "_body.blend"))
    ob = bpy.data.objects["Pet"]
    v = coords(ob.data)
    rig = Rig(S, v)
    W = np.load(os.path.join(folder, src + "_weights.npz"))["W"]
    cat = bool(S.get("cat"))
    if src == "puppy":
        v = reshape(v, W, rig, B.get("shape_young"))
    else:
        v = reshape(v, W, rig, B.get("shape"), (KIT if cat else PUP) if young else None)
    top = np.percentile(v[np.abs(v[:, 1] - rig.head["Chest"][1]) < .05, 2], 97) if not S.get("sitting") else rig.head["Chest"][2] + .10
    v = rescale(v, rig, B["young" if young else "tall"] / top)
    put(ob.data, v)
    ao = armature(rig)
    ob.vertex_groups.clear()
    for k, n in enumerate(rig.names):
        i = np.nonzero(W[:, k] > .004)[0]
        g = ob.vertex_groups.new(name=n)
        for j in i:
            g.add([int(j)], float(W[j, k]), "REPLACE")
    ob.parent = ao
    ob.modifiers.new("rig", "ARMATURE").object = ao
    ob.name = ob.data.name = "Pet"
    M = Mover(rig, S, cat)
    M.v, M.W = v, W
    C, speeds = clips(M)
    bake(ao, M, C)
    return ob, ao, M, C, speeds


def main():
    a = sys.argv[sys.argv.index("--") + 1:]
    folder, out, breed = a[:3]
    if breed.startswith("body:"):
        os.makedirs(out, exist_ok=True)
        return make_body(folder, breed[5:], out)
    age = a[3]
    ob, ao, M, C, speeds = make(folder, breed, age)
    os.makedirs(out, exist_ok=True)
    name = breed + "_" + age
    info = {"breed": breed, "age": age, "walk": round(float(speeds["walk"]), 4), "trot": round(float(speeds["trot"]), 4), "run": round(float(speeds["run"]), 4), "length": round(float(np.ptp(M.v[:, 1])), 3),
            "height": round(float(M.v[:, 2].max()), 3), "width": round(float(np.ptp(M.v[:, 0])), 3), "tris": len(ob.data.polygons)}
    json.dump(info, open(os.path.join(out, name + ".json"), "w"))
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(out, name + ".blend"))
    if len(a) > 4:
        if "moves" not in a[5:]:                                             # "moves": the body is unchanged, only its movements are written
            export(ob, ao, os.path.join(a[4], name + ".fbx"))
        movements(M, C, info, os.path.join(a[4], name + "_moves.bytes"))
    print("PET", info)


if __name__ == "__main__":
    main()
    sys.stdout.flush()
    os._exit(0)                                                             # Blender as a module can crash on the way out
