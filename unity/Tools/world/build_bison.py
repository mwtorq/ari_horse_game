"""Builds Assets/World/Art/Models/Town/Bison.fbx, the grazing bison of Bison Ranch (B1117).

There is no free bison we can ship with a clean licence, so the bison is the game's own paint horse
("Horse" by henrysteve973, CC BY 4.0, credited in THIRD_PARTY_NOTICES.md) posed mid-graze from its Eat clip and
reshaped: a high hump over the shoulders, a deep wide chest, slim hindquarters, a short neck and a big low head,
a shaggy cape of long fur over the front half with a beard under the chin, short curved horns and a short tufted tail.

Run from unity/:  python3 -I Tools/world/build_bison.py
It is exported skinned to the horse's skeleton with a grazing loop from the same clip (WorldGraze plays it).
Materials (WorldTown specs): b_bison (body, the buckskin coat texture darkened), b_bisonshag (the cape), b_horn (horns and eyes).
"""
import bpy, bmesh, math, os, sys
import numpy as np
from mathutils import Vector, Matrix

SRC = "Assets/Ranch/Art/Models/PaintHorse.fbx"
OUT = "Assets/World/Art/Models/Town/Bison.fbx"
FRAME = 80                                                   # head down, mid-graze

for o in list(bpy.data.objects):
    bpy.data.objects.remove(o)
bpy.ops.import_scene.fbx(filepath=SRC)
arm = bpy.data.objects["PaintHorse"]
arm.animation_data.action = bpy.data.actions["PaintHorse|PaintHorse|Eat"]
# Grazing loop: the Eat clip's head-down part, frames 61-106 (played back and forth in the game, so it never jumps), with the
# skeleton's rest pose moved to the frame the mesh is posed in, so the reshaped bison deforms only by how far each
# bone moves away from that frame.
LOOP = (61, 106)
POSE = {}
for f in range(LOOP[0], LOOP[1] + 1):
    bpy.context.scene.frame_set(f)
    POSE[f] = {pb.name: pb.matrix.copy() for pb in arm.pose.bones}
bpy.context.scene.frame_set(FRAME)
rig = arm.copy(); rig.data = arm.data.copy(); rig.name = "BisonRig"; rig.data.name = "BisonRig"
rig.animation_data_clear()
bpy.context.scene.collection.objects.link(rig)
_mw = rig.matrix_world.copy(); rig.parent = None; rig.matrix_world = _mw   # off the import's root empty, which goes
for pb in rig.pose.bones:
    pb.matrix_basis = arm.pose.bones[pb.name].matrix_basis.copy()
bpy.context.view_layer.objects.active = rig
bpy.ops.object.mode_set(mode="POSE")
bpy.ops.pose.select_all(action="SELECT")
bpy.ops.pose.armature_apply(selected=False)
rig.animation_data_create()
rig.animation_data.action = bpy.data.actions.new("BisonGraze")
for f in range(LOOP[0], LOOP[1] + 1):
    for pb in rig.pose.bones:                                 # parents come before children in this list
        pb.rotation_mode = "QUATERNION"
        pb.matrix = POSE[f][pb.name]
        bpy.context.view_layer.update()
        for path in ("location", "rotation_quaternion", "scale"):
            pb.keyframe_insert(path, frame=f - LOOP[0] + 1)
bpy.ops.object.mode_set(mode="OBJECT")
bpy.context.scene.frame_start, bpy.context.scene.frame_end = 1, LOOP[1] - LOOP[0] + 1
bpy.context.scene.frame_set(FRAME)
dg = bpy.context.evaluated_depsgraph_get()


def baked(name):
    o = bpy.data.objects[name].evaluated_get(dg)
    me = bpy.data.meshes.new_from_object(o)
    me.transform(o.matrix_world)
    return me


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0.0, 1.0)
    return t * t * (3 - 2 * t)


HEAD0 = np.array((arm.matrix_world @ arm.pose.bones["BN_Head_00_016_015"].head)[:])
HEAD1 = np.array((arm.matrix_world @ arm.pose.bones["BN_Head_01_029_028"].head)[:])


def reshape(v):
    """v: (n, 3) posed horse points, x across, -y forward, z up. Returns the bison's points."""
    x, y, z = v[:, 0].copy(), v[:, 1].copy(), v[:, 2].copy()
    f = -y                                                   # forward
    body = smooth(0.55, 0.8, z)                              # above the legs
    # Head: grow it by a third about its middle, before the neck moves it.
    hc = (HEAD0 + HEAD1) / 2
    seg = HEAD1 - HEAD0
    t = np.clip(((v - HEAD0) @ seg) / (seg @ seg), 0, 1)
    dh = np.linalg.norm(v - (HEAD0 + t[:, None] * seg), axis=1)
    hw = 1 - smooth(0.22, 0.42, dh)
    # A bison's face: a short muzzle, a broad flat forehead with the eyes far out on the sides.
    tm = 0.45
    pull = np.clip((t - tm) / (1 - tm), 0, 1) * hw                     # how far toward the muzzle end
    anchor = HEAD0 + tm * seg
    for k in range(3):
        c = (x, y, z)[k]
        along = ((v - anchor) @ seg) / np.linalg.norm(seg)
        c -= pull * 0.42 * along * seg[k] / np.linalg.norm(seg)
    wide = hw * (1.0 + 0.62 * (1 - 0.6 * np.clip(t, 0, 1)))           # widest at the forehead
    x += (x - hc[0]) * (wide - hw)
    for k, s_ in ((1, 1.25), (2, 1.25)):
        c = (x, y, z)[k]
        c += (c - hc[k]) * (s_ - 1) * hw
    f = -y
    # A short neck: everything ahead of the shoulders slides back toward them.
    ahead = np.clip(f - 0.55, 0, None)
    f = np.where(f > 0.55, 0.55 + ahead * 0.62, f)
    # Hump: high over the shoulders, tapering back along the spine and forward over the neck.
    hump = 0.27 * np.exp(-((f - 0.36) / 0.42) ** 2) * smooth(0.8, 1.15, z)
    z = z + hump
    # Deep, wide front: chest and shoulders broaden and drop a little; the belly hangs lower at the front.
    front = smooth(-0.25, 0.35, f) * body
    x = x * (1 + 0.3 * front)
    z = z - 0.06 * front * (1 - smooth(0.8, 1.0, z))
    # Slim hindquarters, a lower rump.
    rear = smooth(-0.1, -0.6, f) * body
    x = x * (1 - 0.07 * rear)                                # fuller than the horse's: a bison's quarters are slim only beside its front (B1984)
    z = z - 0.07 * rear * smooth(0.9, 1.2, z)
    # Shorter, stockier legs: squeeze everything below the belly line, and lower the body and head to match.
    L, k = 0.8, 0.72
    headw = np.maximum(hw, smooth(0.75, 0.95, f))
    zl = np.where(z < L, z * k, z - L * (1 - k))
    z = headw * np.maximum(z - L * (1 - k), 0.05) + (1 - headw) * zl
    # Thick lower legs: each leg's shank swells out about its own middle.
    lw = smooth(0.5, 0.12, z) * (1 - headw)
    cx0, fmid = np.median(x), np.median(f)
    for qx in (-1, 1):
        for qf in (-1, 1):
            q = (np.sign(x - cx0) == qx) & (np.sign(f - fmid) == qf) & (headw < 0.05)
            foot = q & (z < 0.3)
            if foot.sum() < 10:
                continue
            mx, mf = np.median(x[foot]), np.median(f[foot])
            near = q & (np.hypot(x - mx, f - mf) < 0.22)
            x = np.where(near, x + (x - mx) * 0.4 * lw, x)
            f = np.where(near, f + (f - mf) * 0.3 * lw, f)
            if qf < 0:                                       # hind legs: a heavy thigh and gaskin above the hock, not a horse's lean one
                tw = smooth(0.2, 0.42, z) * (1 - smooth(0.62, 0.82, z))
                wide_ = q & (np.hypot(x - mx, f - mf) < 0.4)
                x = np.where(wide_, x + (x - mx) * 0.32 * tw, x)
                f = np.where(wide_, f + (f - mf) * 0.38 * tw, f)
    reshape.head = hw > 0.6
    return np.stack([x, -f, z], 1)


coat = baked("Object_121")
eye = baked("Object_117")
for me in (coat, eye):
    co = np.array([vv.co[:] for vv in me.vertices])
    new = reshape(co)
    if me is coat:
        HEADPTS = new[reshape.head]
    for vv, p in zip(me.vertices, new):
        vv.co = p
    me.update()

# The skin weights come from the horse's own, by vertex, on a full-detail copy of the reshaped coat.
_src = bpy.data.objects["Object_121"]
wsrc = bpy.data.objects.new("WeightSrc", coat.copy())
bpy.context.scene.collection.objects.link(wsrc)
for g in _src.vertex_groups:
    wsrc.vertex_groups.new(name=g.name)
for vv in _src.data.vertices:
    for ge in vv.groups:
        wsrc.vertex_groups[ge.group].add([vv.index], ge.weight, "REPLACE")
_t = bpy.data.objects.new("CoatTmp", coat)                    # thin the horse's skin first (the hair cards stay whole)
bpy.context.scene.collection.objects.link(_t)
bpy.context.view_layer.objects.active = _t
_d = _t.modifiers.new("d", "DECIMATE"); _d.ratio = 0.55
bpy.ops.object.modifier_apply(modifier="d")
coat = _t.data
bm = bmesh.new()
bm.from_mesh(coat)
bpy.data.objects.remove(_t)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.002)
bm.normal_update()
# The shaggy cape: the front half's skin is pushed out into a thick coat of long fur (neck, hump, shoulders, upper
# front legs, head), with a beard hanging under the chin. Its faces take the darker shag material, the hem ragged.
rng = np.random.default_rng(1117)
chin = Vector(((HEAD0 + HEAD1) / 2).tolist())


def cape_w(p):
    fwd = -p.y
    return float(smooth(-0.1, 0.25, fwd) * smooth(0.3, 0.55, p.z))


moves = []
for vv in bm.verts:
    p, n = vv.co, vv.normal
    w = cape_w(p)
    d = 0.085 * w * (0.8 + 0.4 * float(rng.random()))
    if p.z < 0.85 and -p.y < 0.7 and -p.y > -0.1:            # long hair at the forearms ("chaps")
        d += 0.035 * float(smooth(0.35, 0.6, p.z))
    off = n * d
    if -p.y > 0.75 and p.z < 0.55 and n.z < 0.3:              # the beard under the jaw
        off += Vector((0, 0, -0.1 * float(smooth(0.55, 0.25, p.z)) - 0.03 * float(rng.random())))
    moves.append(off)
for vv, off in zip(bm.verts, moves):
    vv.co = vv.co + off
mats = ["b_bison", "b_bisonshag", "b_horn", "b_bisonhair", "b_bisonmud"]
for fc in bm.faces:
    c = fc.calc_center_median()
    hem = 0.5 + 0.18 * math.sin(c.z * 11.0 + c.x * 7.0)
    fc.material_index = 1 if cape_w(c) > hem else 0




# Dried mud on the lower legs (B1984): a dark crust from the hoof up past the fetlock, its top edge ragged.
for fc in bm.faces:
    c = fc.calc_center_median()
    if c.z < 0.27 + 0.05 * math.sin(c.x * 31.0 + c.y * 23.0) and fc.material_index == 0:
        fc.material_index = 4
# Hooves dark like the horns (split by a dark line down the front into two toes).
for fc in bm.faces:
    if fc.calc_center_median().z < 0.075:
        fc.material_index = 2
# Cloven hooves: each hoof a little broader, its two toes splayed at the bottom with a cleft pressed in down the
# front and between them, so it reads as two toes and not a horse's single round hoof.
from mathutils.kdtree import KDTree
_kd = KDTree(len(HEADPTS))
for _i, _p in enumerate(HEADPTS):
    _kd.insert(Vector(_p.tolist()), _i)
_kd.balance()
_hv = [vv for vv in bm.verts if vv.co.z < 0.1 and _kd.find(vv.co)[2] > 0.08]   # the four feet, not the grazing muzzle
HOOVES = []
_bx = float(np.mean([vv.co.x for vv in bm.verts])); _by = float(np.mean([vv.co.y for vv in bm.verts]))
for _sx in (-1, 1):
    for _sy in (-1, 1):
        g = [vv for vv in _hv if (vv.co.x - _bx) * _sx > 0 and (vv.co.y - _by) * _sy > 0]
        if len(g) < 6:
            continue
        _lo = sorted(g, key=lambda vv: vv.co.z)[:15]                  # the hoof is what stands on the ground
        _fx = float(np.mean([vv.co.x for vv in _lo])); _fy = float(np.mean([vv.co.y for vv in _lo]))
        g = [vv for vv in g if math.hypot(vv.co.x - _fx, vv.co.y - _fy) < 0.11]
        cx = float(np.mean([vv.co.x for vv in g])); cy = float(np.mean([vv.co.y for vv in g]))
        hw = max(abs(vv.co.x - cx) for vv in g) + 1e-4
        ymin = min(vv.co.y for vv in g); yd = max(cy - ymin, 1e-4)
        HOOVES.append((cx, cy, hw, len(g)))
        for vv in g:
            low = 1.0 - vv.co.z / 0.1                                 # 1 at the ground, 0 at the hoof's top
            dx = vv.co.x - cx
            vv.co.x = cx + dx * (1.12 + 0.12 * low)                    # broader, toes splayed toward the ground
            near = max(0.0, 1.0 - abs(dx) / (0.3 * hw))                # the middle line of the hoof
            front = max(0.0, (cy - vv.co.y) / yd)                     # 1 at the toe tip, 0 mid-hoof and behind
            vv.co.y += 0.03 * near * (0.35 + front) * (0.4 + 0.6 * low)   # the cleft, deepest at the toe and the ground
# Hair cards: tufts of long hair (the horse's mane hair cards, cut out on their alpha) hang from the cape,
# longest at the beard, the forearms and along the hump.
uvls = list(bm.loops.layers.uv.values())
cards = []
for fc in list(bm.faces):
    if fc.material_index != 1 or fc.calc_area() < 1e-5:
        continue
    c = fc.calc_center_median()
    w = cape_w(c)
    top = fc.normal.z > 0.45                                 # B1984: on top of the hump a mane lies over to each side
    if rng.random() > 0.95 * w or -c.y > 0.95 or (top and (w < 0.6 or rng.random() > 0.55)):
        continue
    n = fc.normal.copy()
    beard = -c.y > 0.75 and c.z < 0.55
    chaps = c.z < 0.85 and -0.1 < -c.y < 0.7
    ln = (0.36 if beard else 0.27 if chaps else 0.13 if top else 0.18) * (0.8 + 0.4 * float(rng.random()))
    d = (n * 0.35 + Vector((0, 0, -1.0))).normalized()
    if top:
        d = (n * 0.3 + Vector(((1.0 if c.x >= 0 else -1.0) * 0.8, 0.35, -0.45))).normalized()
    side = d.cross(n)
    if side.length < 1e-3:
        side = Vector((1, 0, 0))
    side = side.normalized() * (0.018 * (0.8 + 0.5 * float(rng.random())))
    root = c - n * 0.01
    tip = root + d * ln
    vs = [bm.verts.new(p) for p in (root - side, root + side, tip + side, tip - side)]
    cf_ = bm.faces.new(vs)
    cf_.material_index = 3
    u0, u1, v0, v1 = 0.0, 0.62, 0.45, 0.58                      # the long wispy strip, roots at u = 0
    for lp, uv in zip(cf_.loops, ((u0, v0), (u0, v1), (u1, v1), (u1, v0))):
        for uvl in uvls:
            lp[uvl].uv = uv
    cards.append(cf_)
print("hair cards", len(cards))


def cone(base, tip, r0, seg=8, bend=None, steps=5):
    """A tapering horn from base to tip, bent toward `bend`."""
    base, tip = Vector(base), Vector(tip)
    rings = []
    for s in range(steps + 1):
        t = s / steps
        c = base.lerp(tip, t)
        if bend is not None:
            c = c + Vector(bend) * math.sin(t * math.pi) * 0.5
        rings.append((c, r0 * (1 - t) + 0.004))
    vs = []
    for k, (c, r) in enumerate(rings):
        d = (rings[min(k + 1, steps)][0] - rings[max(k - 1, 0)][0]).normalized()
        a = d.orthogonal().normalized()
        b = d.cross(a)
        vs.append([bm.verts.new(c + (a * math.cos(2 * math.pi * q / seg) + b * math.sin(2 * math.pi * q / seg)) * r) for q in range(seg)])
    for k in range(steps):
        for q in range(seg):
            f = bm.faces.new((vs[k][q], vs[k][(q + 1) % seg], vs[k + 1][(q + 1) % seg], vs[k + 1][q]))
            f.material_index = 2


# Horns: short, out sideways from the top of the head, then curving up and in.
hz = HEADPTS[:, 2].max()
crown = HEADPTS[HEADPTS[:, 2] > hz - 0.1]
cx, ty, tz = float(crown[:, 0].mean()), float(crown[:, 1].mean()), float(hz)
half = float(np.abs(HEADPTS[:, 0] - cx).max()) * 0.8
for sx in (-1, 1):
    b0 = (cx + sx * (half - 0.03), ty, tz - 0.06)
    cone(b0, (b0[0] + sx * 0.15, ty + 0.03, tz + 0.27), 0.07, bend=(sx * 0.16, 0, -0.12))   # B1984: long enough to show against the dark head
# A short tail with a tuft.
rump = max((vv.co for vv in bm.verts if -vv.co.y < -0.55 and vv.co.z > 0.9), key=lambda p: p.y)
cone((HEAD0[0], rump.y - 0.03, rump.z - 0.04), (HEAD0[0], rump.y + 0.04, rump.z - 0.42), 0.03)
for f in bm.faces[-8 * 5:]:
    f.material_index = 1

me = bpy.data.meshes.new("Bison")
bm.to_mesh(me)
bm.free()
eb = bmesh.new(); eb.from_mesh(eye)
for fc in eb.faces:
    fc.material_index = 2                                     # eyes: dark and glossy like the horns
em = bpy.data.meshes.new("BisonEye"); eb.to_mesh(em); eb.free()
for m in mats:
    mt = bpy.data.materials.get(m) or bpy.data.materials.new(m)
    me.materials.append(mt); em.materials.append(mt)
# keep the coat's UVs (the bay coat texture lays out the same way)
ob = bpy.data.objects.new("Bison", me)
oe = bpy.data.objects.new("BisonEye", em)
for o in list(bpy.data.objects):
    if o not in (ob, oe, wsrc, rig, arm):
        bpy.data.objects.remove(o)
bpy.context.scene.collection.objects.link(ob)
bpy.context.scene.collection.objects.link(oe)
bpy.ops.object.select_all(action="DESELECT")
oe.select_set(True); ob.select_set(True); bpy.context.view_layer.objects.active = ob
bpy.ops.object.join()
# Weights onto every vertex of the bison (cape, hair cards, horns and tail take the nearest skin's).
for g in wsrc.vertex_groups:
    ob.vertex_groups.new(name=g.name)
dt = ob.modifiers.new("w", "DATA_TRANSFER")
dt.object = wsrc; dt.use_vert_data = True; dt.data_types_verts = {"VGROUP_WEIGHTS"}
dt.vert_mapping = "POLYINTERP_NEAREST"; dt.layers_vgroup_select_src = "ALL"; dt.layers_vgroup_select_dst = "NAME"
bpy.context.view_layer.objects.active = ob
bpy.ops.object.modifier_apply(modifier="w")
bpy.data.objects.remove(wsrc); bpy.data.objects.remove(arm)
# Feet on the ground at z = 0, centered on its body (the rig moves with it).
co = np.array([vv.co[:] for vv in ob.data.vertices])
off = Vector((-(co[:, 0].min() + co[:, 0].max()) / 2, -(co[:, 1].min() + co[:, 1].max()) / 2, -co[:, 2].min()))
ob.data.transform(Matrix.Translation(off))
rig.matrix_world = Matrix.Translation(off) @ rig.matrix_world
bpy.context.view_layer.update()
ob.data.transform(rig.matrix_world.inverted())               # the mesh in the rig's own space, as its child
ob.parent = rig
ob.matrix_parent_inverse = Matrix.Identity(4)
bpy.context.view_layer.update()
ob.modifiers.new("rig", "ARMATURE").object = rig
bpy.ops.object.shade_smooth()
print("HOOVES", [tuple(round(float(q), 3) for q in h) for h in HOOVES])
print("RESULT model Bison tris", sum(len(p.vertices) - 2 for p in ob.data.polygons),
      "size", [round(float(a), 2) for a in (co.max(0) - co.min(0))])
if "--preview" in sys.argv:
    PREV = sys.argv[sys.argv.index("--preview") + 1]
    from PIL import Image
    def img(m, path, tint):
        mt = bpy.data.materials[m]; mt.use_nodes = True
        bs = mt.node_tree.nodes["Principled BSDF"]; bs.inputs["Roughness"].default_value = 0.95
        if path:
            tx = mt.node_tree.nodes.new("ShaderNodeTexImage"); tx.image = bpy.data.images.load(os.path.abspath(path))
            mx = mt.node_tree.nodes.new("ShaderNodeMixRGB"); mx.blend_type = "MULTIPLY"; mx.inputs[0].default_value = 1
            mx.inputs[2].default_value = tint + (1,)
            mt.node_tree.links.new(tx.outputs[0], mx.inputs[1]); mt.node_tree.links.new(mx.outputs[0], bs.inputs["Base Color"])
        else:
            bs.inputs["Base Color"].default_value = tint + (1,)
    img("b_bison", "Assets/Ranch/Art/Textures/horse_coat_buckskin.jpg", (0.30, 0.25, 0.23))
    img("b_bisonshag", "Assets/Ranch/Art/Textures/horse_coat_buckskin.jpg", (0.21, 0.17, 0.15))
    img("b_bisonmud", "Assets/Ranch/Art/Textures/horse_coat_buckskin.jpg", (0.17, 0.145, 0.125))
    img("b_horn", None, (0.085, 0.078, 0.07))
    hm = bpy.data.materials["b_bisonhair"]; hm.use_nodes = True; hb = hm.node_tree.nodes["Principled BSDF"]
    ht = hm.node_tree.nodes.new("ShaderNodeTexImage"); ht.image = bpy.data.images.load(os.path.abspath("Assets/Ranch/Art/Textures/horse_hair_cut.png"))
    hx = hm.node_tree.nodes.new("ShaderNodeMix"); hx.data_type = "RGBA"; hx.blend_type = "MULTIPLY"; hx.inputs["Factor"].default_value = 1; hx.inputs[7].default_value = (0.34, 0.26, 0.19, 1)
    hm.node_tree.links.new(ht.outputs[0], hx.inputs[6]); hm.node_tree.links.new(hx.outputs[2], hb.inputs["Base Color"]); hm.node_tree.links.new(ht.outputs[1], hb.inputs["Alpha"])
    s = bpy.context.scene
    for yaw, nm in ((80, "side"), (35, "front"), (10, "hoof")):
        cam = bpy.data.objects.get("cam") or bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
        if cam.name not in s.collection.objects: s.collection.objects.link(cam)
        r = 6.0; a = math.radians(yaw)
        cam.location = (r * math.sin(a), -r * math.cos(a), 1.3)
        dvec = Vector((0, 0, 0.9)) - cam.location
        if nm == "hoof":                                      # close on the front hoof that is farther out
            hx, hy = min(((h[0] + off.x, h[1] + off.y) for h in HOOVES), key=lambda q: q[1] - abs(q[0]))
            cam.location = (hx + 0.55, hy - 0.75, 0.22)
            dvec = Vector((hx, hy, 0.05)) - cam.location
        cam.rotation_euler = dvec.to_track_quat("-Z", "Y").to_euler()
        s.camera = cam
        if "sun" not in bpy.data.objects:
            l = bpy.data.objects.new("sun", bpy.data.lights.new("sun", "SUN")); l.data.energy = 4; l.rotation_euler = (0.8, 0.2, 0.9); s.collection.objects.link(l)
            w = bpy.data.worlds.new("w"); s.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (0.55, 0.65, 0.8, 1)
            bpy.ops.mesh.primitive_plane_add(size=40); g = bpy.context.object; gm = bpy.data.materials.new("g"); gm.use_nodes = True
            gm.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.25, 0.33, 0.12, 1); g.data.materials.append(gm)
        s.render.engine = "CYCLES"; s.cycles.samples = 24; s.cycles.device = "CPU"
        s.render.resolution_x, s.render.resolution_y = 800, 500
        s.render.filepath = PREV.replace(".png", "-" + nm + ".png")
        bpy.ops.render.render(write_still=True)
    bpy.data.objects.remove(bpy.data.objects["Plane"]) if "Plane" in bpy.data.objects else None
if "--motion" in sys.argv:                                   # side views through the grazing loop
    MOT = sys.argv[sys.argv.index("--motion") + 1]
    s = bpy.context.scene
    for k, f in enumerate((1, 12, 24, 36, 46)):
        s.frame_set(f)
        s.render.filepath = MOT.replace(".png", "-%d.png" % k)
        bpy.ops.render.render(write_still=True)
bpy.ops.object.select_all(action="DESELECT")
ob.select_set(True); rig.select_set(True)
# Exported skinned with its grazing loop (a Legacy clip in Unity, WorldImportRules; WorldGraze plays it).
bpy.ops.export_scene.fbx(filepath=OUT, use_selection=True, apply_scale_options="FBX_SCALE_ALL", bake_space_transform=False,
                         object_types={"MESH", "ARMATURE"}, mesh_smooth_type="EDGE", path_mode="STRIP", embed_textures=False,
                         add_leaf_bones=False, bake_anim=True, bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False,
                         bake_anim_force_startend_keying=True, bake_anim_simplify_factor=0.5)
print("RESULT wrote", OUT)
