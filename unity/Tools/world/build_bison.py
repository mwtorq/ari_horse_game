"""Builds Assets/World/Art/Models/Town/Bison.fbx, the grazing bison of Bison Ranch (B1117).

There is no free bison we can ship with a clean licence, so the bison is the game's own paint horse
("Horse" by henrysteve973, CC BY 4.0, credited in THIRD_PARTY_NOTICES.md) posed mid-graze from its Eat clip and
reshaped: a high hump over the shoulders, a deep wide chest, slim hindquarters, a short neck and a big low head,
a shaggy cape of long fur over the front half with a beard under the chin, short curved horns and a short tufted tail.

Run from unity/:  python3 -I Tools/world/build_bison.py
It is exported skinned to the horse's skeleton with a grazing loop from the same clip (WorldGraze plays it).
Materials (WorldTown specs): b_bison (the whole body, with its own fur picture painted by bison_fur.py), b_bisonfur (the
woolly tufts of its cape, cards on bisonfur_atlas.png), b_horn (horns, hooves and eyes).
"""
import bpy, bmesh, math, os, sys
import numpy as np
from mathutils import Vector, Matrix

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bison_fur

TEX = "Assets/World/Art/Textures/Town/"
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
        still = any(k in pb.name for k in ("UpperArm", "orearm", "Hand", "Toe", "Calf", "HorseLink", "Foot"))   # all four feet stay planted: the horse steps in this clip, and a bison that lifts a leg on the spot looks broken
        pb.matrix = POSE[FRAME if still else f][pb.name]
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
    # It falls away steeply toward the neck and in a long slope to the loins: as one even bell it read as a haystack on a
    # horse's back (B1984, seen in place at the ranch).
    hump = 0.235 * np.exp(-((f - 0.34) / np.where(f > 0.34, 0.38, 0.66)) ** 2) * smooth(0.8, 1.15, z)
    z = z + hump
    # Deep, wide front: chest and shoulders broaden and drop a little; the belly hangs lower at the front.
    front = smooth(-0.25, 0.35, f) * body
    x = x * (1 + 0.3 * front)
    z = z - 0.06 * front * (1 - smooth(0.8, 1.0, z))
    # Slim hindquarters, a lower rump.
    rear = smooth(-0.1, -0.6, f) * body
    x = x * (1 + 0.06 * rear)                                # fuller than the horse's: a bison's quarters are slim only beside its front (B1984)
    z = z - 0.035 * rear * smooth(0.9, 1.2, z)
    # A deep barrel: the belly hangs level from the chest to the flank, not tucked up like a horse's.
    z = z - 0.085 * np.exp(-((f + 0.2) / 0.36) ** 2) * body * (1 - smooth(0.78, 1.05, z))
    x = x * (1 + 0.10 * np.exp(-((f + 0.15) / 0.4) ** 2) * body)
    # Shorter, stockier legs: squeeze everything below the belly line, and lower the body and head to match.
    L, k = 0.8, 0.80                                         # 0.72 to build 3770: knee deep in the grass it stood on stumps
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


# The head (B1984): the ears and the face are found by the horse's own head bones, so the whole head can be grown about the
# poll to a bison's size, with its ears shrunk to small ones lost in the wool and the horns set beside them.
HEADB = ("Head", "Jaw", "Lip", "Eye", "Ear")


def bone_w(name, keys):
    src = bpy.data.objects[name]
    idx = {g.index for g in src.vertex_groups if any(k in g.name for k in keys)}
    return np.array([min(1.0, sum(g.weight for g in vv.groups if g.group in idx)) for vv in src.data.vertices])


def big_head(v, wh, we, side):
    poll = np.array([HEAD0[0], -0.93, 0.53])
    v = v.copy()
    for sx in (-1, 1):                                       # the ears, each about its own root
        q = (we > 0.3) & (side == sx)
        if q.any():
            root = v[q][v[q][:, 1] > np.percentile(v[q][:, 1], 85)].mean(0)
            v[q] = root + (v[q] - root) * (1 - 0.95 * np.clip(we[q] * 1.6, 0, 1))[:, None]
    k = (smooth(0.15, 0.85, wh) * smooth(0.95, 0.5, v[:, 2]))[:, None]
    grown = poll + (v - poll) * np.array([1.42, 1.34, 1.22])
    return v * (1 - k) + grown * k


coat = baked("Object_121")
eye = baked("Object_117")
from mathutils.kdtree import KDTree


def head_w(c):
    """How much of the head a point near the skin belongs to, 0..1."""
    return float(HEADW[HEADAT.find(c)[1]])


def ear_w(c):
    return float(EARW[HEADAT.find(c)[1]])


for me in (coat, eye):
    co = np.array([vv.co[:] for vv in me.vertices])
    new = reshape(co)
    nm_ = "Object_121" if me is coat else "Object_117"
    wh_ = bone_w(nm_, HEADB) if me is coat else np.ones(len(co))
    we_ = bone_w(nm_, ("Ear",)) if me is coat else np.zeros(len(co))
    new = big_head(new, wh_, we_, np.sign(new[:, 0] - HEAD0[0]))
    if me is coat:
        # The horse grazes with its hind feet well under it, and squeezed to a bison's short legs that read as a crouch with the
        # hocks thrown out behind (B1984, builds 3765 and 3770). Each hind leg is drawn straight: the middle of the leg, height
        # by height, is brought onto a gentle line from the stifle to a foot just behind it, keeping a third of its bend.
        for sd in ("_L_", "_R_"):
            leg_w = bone_w(nm_, tuple("BN" + sd + k for k in ("Calf", "HorseLink", "Foot", "Toe_2")))
            leg = leg_w > 0.6
            zs, ys = new[leg, 2], new[leg, 1]
            top, sole = float(np.percentile(zs, 97)), float(zs.min())
            hs = np.linspace(sole + 0.02, top, 14)
            mid = np.array([np.median(ys[np.abs(zs - h) < 0.05]) for h in hs])
            mid = np.convolve(np.pad(mid, 1, mode="edge"), [0.25, 0.5, 0.25], "valid")
            line = mid[-1] + 0.10 * (hs[-1] - hs) / (hs[-1] - hs[0])
            shift = (line - mid) * 0.68
            shift *= np.clip((hs[-1] - hs) / 0.12, 0, 1)
            new[:, 1] += leg_w * np.interp(new[:, 2], hs, shift)
            # The forelegs carry the hump: thick from the knee down, each about its own middle, height by height.
            arm_w = bone_w(nm_, ("BN_l_Forearm" if sd == "_L_" else "BN_R_Forearm", "BN" + sd + "Hand"))
            fore = arm_w > 0.5
            hs2 = np.linspace(new[fore, 2].min(), new[fore, 2].max(), 12)
            for c_ in (0, 1):
                mid2 = np.array([np.median(new[fore, c_][np.abs(new[fore, 2] - h) < 0.05]) for h in hs2])
                new[:, c_] += (new[:, c_] - np.interp(new[:, 2], hs2, mid2)) * (0.6 if c_ == 0 else 0.95) * arm_w * (1 - smooth(0.42, 0.62, new[:, 2]))
            # A horse spreads its forefeet to reach the grass; a bison, short in the leg and low in the head, stands square on
            # them under the hump, its head ahead of its knees. Each foreleg is brought onto a line straight down from the elbow,
            # and its hoof down onto the ground (B1984).
            limb = ("UpperArm", "Forearm", "orearm", "Hand", "Toe_04")
            own = [g.name for g in bpy.data.objects[nm_].vertex_groups if g.name.upper().startswith("BN" + sd.upper()) and any(k in g.name for k in limb)]
            foot_w = bone_w(nm_, tuple(own))
            hoof = (foot_w > 0.5) & (new[:, 2] < 0.1)
            fx, fy = float(np.median(new[hoof, 0])), float(np.median(new[hoof, 1]))
            to_x, to_y = HEAD0[0] + 0.01 + (0.27 if sd == "_L_" else -0.27), -0.42
            hs2 = (0.0, 0.08, 0.34, 0.50, 0.62)                              # sole, fetlock, knee, forearm, elbow
            new[:, 0] += foot_w * np.interp(new[:, 2], hs2, [(to_x - fx) * q for q in (1, 1, 0.55, 0.2, 0)])
            new[:, 1] += foot_w * np.interp(new[:, 2], hs2, [(to_y - fy) * q for q in (1, 1, 1.05, 0.5, 0)])
            new[:, 2] += foot_w * (float(new[bone_w(nm_, ("Foot", "Toe_2")) > 0.5, 2].min()) - float(new[hoof, 2].min())) * np.clip(1 - new[:, 2] / 0.4, 0, 1)
            print("foreleg", sd, own, "hoof from", round(fx, 2), round(fy, 2), "to", round(to_x, 2), to_y)
            print("hind leg", sd, "shift", [round(float(q), 2) for q in shift])
    if me is coat:
        HEADPTS = new[reshape.head]
        HEADAT = KDTree(len(new))
        for _i, _p in enumerate(new):
            HEADAT.insert(Vector(_p.tolist()), _i)
        HEADAT.balance()
        HEADW = wh_
        EARW = we_
    for vv, p in zip(me.vertices, new):
        vv.co = p
    me.update()

# The skin weights come from the horse's own, by vertex, on a full-detail copy of the reshaped coat.
_src = bpy.data.objects["Object_121"]
wsrc = bpy.data.objects.new("WeightSrc", coat.copy())
bpy.context.scene.collection.objects.link(wsrc)
for g in _src.vertex_groups:
    wsrc.vertex_groups.new(name=g.name)
# The small ears ride with the head: on the horse's own ear bones they swung out as two long spikes (B1984, build 3765).
_ears = {g.index for g in _src.vertex_groups if "_Ear_" in g.name}
_skull = wsrc.vertex_groups["BN_Head_00_016_015"]
for vv in _src.data.vertices:
    _on = sum(ge.weight for ge in vv.groups if ge.group in _ears)
    for ge in vv.groups:
        if ge.group in _ears:
            continue
        wsrc.vertex_groups[ge.group].add([vv.index], ge.weight, "REPLACE")
    if _on > 0:
        _skull.add([vv.index], _on, "ADD")
_t = bpy.data.objects.new("CoatTmp", coat)                    # thin the horse's skin first (the hair cards stay whole)
bpy.context.scene.collection.objects.link(_t)
bpy.context.view_layer.objects.active = _t
_b = bmesh.new(); _b.from_mesh(coat); bmesh.ops.remove_doubles(_b, verts=_b.verts, dist=0.0008); _b.to_mesh(coat); _b.free()   # one skin first, or thinning tears it along its picture's seams
_d = _t.modifiers.new("d", "DECIMATE"); _d.ratio = 0.55
bpy.ops.object.modifier_apply(modifier="d")
coat = _t.data
bm = bmesh.new()
bm.from_mesh(coat)
bpy.data.objects.remove(_t)
bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.002)
# A bison's coat hides its muscles: smooth the horse's own away (not on the head or below the knees), so no facet shows.
_open = [e for e in bm.edges if e.is_boundary]
_fill = bmesh.ops.holes_fill(bm, edges=_open, sides=12)["faces"]   # the horse's chestnuts were their own pieces: close their holes
_fill = set(_fill)
for fc in _fill:                                             # one spot of the neighboring fur for the whole patch
    other = next((q for vv in fc.verts for q in vv.link_loops if q.face not in _fill), None)
    for lp in fc.loops:
        if other:
            for uvl in bm.loops.layers.uv.values():
                lp[uvl].uv = other[uvl].uv
print("holes closed", len(_fill))
_soft = [vv for vv in bm.verts if vv.co.z > 0.34 and head_w(vv.co) < 0.1]
_hocks = [vv for vv in bm.verts if vv.co.y > 0.2 and 0.13 < vv.co.z <= 0.6 and head_w(vv.co) < 0.1]      # the chestnuts and the point of the hock stood out as spikes
for _ in range(5):
    bmesh.ops.smooth_vert(bm, verts=_soft, factor=0.5, use_axis_x=True, use_axis_y=True, use_axis_z=True)
for _ in range(6):
    bmesh.ops.smooth_vert(bm, verts=_hocks, factor=0.5, use_axis_x=True, use_axis_y=True, use_axis_z=True)
bm.normal_update()
# The shaggy cape: the front half's skin is pushed out into a thick coat of long fur (neck, hump, shoulders, upper
# front legs, head), with a beard hanging under the chin. Its faces take the darker shag material, the hem ragged.
rng = np.random.default_rng(1117)
chin = Vector(((HEAD0 + HEAD1) / 2).tolist())


def cape_w(p):
    fwd = -p.y
    return float(smooth(-0.42, 0.24, fwd) * smooth(0.3, 0.55, p.z))


moves = []
for vv in bm.verts:
    p, n = vv.co, vv.normal
    w = cape_w(p) * (1 - 0.8 * head_w(p))                    # the face keeps its bones, only the cape is thick
    d = 0.085 * w * (1.0 + 0.16 * math.sin(p.z * 13 + p.y * 9) + 0.1 * math.sin(p.x * 21 - p.y * 17))   # lumps, never spikes
    if p.z < 0.85 and -p.y < 0.7 and -p.y > -0.1:            # long hair at the forearms ("chaps")
        d += 0.035 * float(smooth(0.35, 0.6, p.z))
    off = n * d
    if False:              # the beard under the jaw
        off += Vector((0, 0, -0.1 * float(smooth(0.55, 0.25, p.z)) ))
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
    c = fc.calc_center_median()
    if c.z < 0.025 and head_w(c) < 0.5:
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
# The coat's picture (B1984): warm tan-brown wool over the hump and shoulders, near-black brown on the head, beard and lower
# legs, short plain brown hair behind, as on a bison in summer. Painted by the body's own points into its own UVs.
def zones(p):
    fwd, z, ax = -p[:, 1], p[:, 2], p[:, 0]
    wool = smooth(-0.40, 0.22, fwd) * smooth(0.28, 0.5, z)
    base = np.array([0.345, 0.248, 0.178])
    cape = np.array([0.50, 0.372, 0.26])
    dark = np.array([0.25, 0.17, 0.118])
    c = base[None] * (1 - wool[:, None]) + cape[None] * wool[:, None]
    ridge = smooth(0.95, 1.35, z) * (1 - wool)
    c = c * (1 - 0.18 * ridge[:, None])                       # a darker line along the back
    low = 1 - smooth(0.66, 1.16, z + 0.05 * np.sin(fwd * 11))  # the wool darkens toward the chest and the forelegs
    c = c * (1 - (0.88 * low * wool)[:, None]) + dark[None] * (0.88 * low * wool)[:, None]
    leg = 1 - smooth(0.3, 0.55, z)
    hd = smooth(0.66, 0.9, fwd + 0.05 * np.sin(z * 9))
    k = np.maximum(leg * 0.85, hd * 0.9)[:, None]
    c = c * (1 - k) + dark[None] * k
    mud = (1 - smooth(0.12, 0.26, z + 0.03 * np.sin(p[:, 0] * 31 + p[:, 1] * 23))) * (1 - hd)
    c = c * (1 - 0.45 * mud[:, None]) + np.array([0.36, 0.28, 0.19])[None] * 0.45 * mud[:, None]
    if NOSE is not None:
        near = np.sqrt((ax / 0.105) ** 2 + ((p[:, 1] - NOSE.y) / 0.115) ** 2 + ((z - NOSE.z) / 0.105) ** 2)
        pad = np.clip((1.12 - near - 0.05 * np.sin(p[:, 0] * 140)) * 7, 0, 1)[:, None]      # bare black skin, its edge a little uneven
        c = c * (1 - pad) + np.array([0.115, 0.10, 0.095])[None] * pad
        for e_ in EYES:
            d_ = np.sqrt((ax - abs(e_.x - float(HEAD0[0]))) ** 2 + (p[:, 1] - e_.y) ** 2 + (z - e_.z) ** 2)
            lid = np.clip((0.046 - d_) / 0.018, 0, 1)[:, None]
            c = c * (1 - 0.5 * lid)                          # the dark bare lids
        wool = wool * (1 - pad[:, 0])
    return c, wool


NOSE, EYES = None, []


# The wool (B1984): soft tufts on cards, laid like shingles down the cape from the hump to the beard and the "pantaloons"
# on the forelegs. Each card is two quads that curve with the body, wide enough for the locks painted on it, with the
# body's own normals so it takes the light as one coat.
uvls = list(bm.loops.layers.uv.values())
bm.normal_update()
SKIN = KDTree(len(bm.verts)); SKINN = []
for _i, vv in enumerate(bm.verts):
    SKIN.insert(vv.co, _i); SKINN.append(vv.normal.copy())
SKIN.balance()
ncoat = len(bm.verts)
cards = []
taken = KDTree(1)
spots = [fc for fc in bm.faces if fc.material_index == 1 and fc.calc_area() > 1e-5]
rng.shuffle(spots)
placed = []


def crowded(p, gap):
    return any((p - q).length_squared < gap * gap for q in placed)


from mathutils.bvhtree import BVHTree
_hull = BVHTree.FromBMesh(bm)
for fc in spots:
    c = fc.calc_center_median(); n = fc.normal.copy()
    if _hull.ray_cast(c + n * 0.015, n, 0.22)[0] is not None:
        continue                                             # in the fold behind the elbow: a lock there stuck out through the flank as a black spike
    w = cape_w(c)
    hw_ = head_w(c)
    mop = hw_ > 0.5 and n.y < 0.2 and c.z > 0.36               # dark curls over the forehead, from the horns to the eyes
    beard = not mop and (hw_ > 0.5 and n.y > 0.1 and c.z > 0.12 or hw_ <= 0.5 and -c.y > 0.66 and c.z < 0.62)
    if hw_ > 0.5 and (not mop and not beard or ear_w(c) > 0.05):
        continue                                             # cheeks, eyes and muzzle stay bare
    chaps = c.z < 0.80 + 0.11 * math.sin(c.y * 23 + 2 * math.sin(c.y * 9)) and -0.1 < -c.y < 0.72 and not beard and hw_ < 0.5
    hem = w < 0.8 and c.z < 0.90 and not beard and not chaps   # higher up, tufts standing off the back read as scraps
    if not (beard or chaps or mop or hem):
        continue                                             # on the open flank the painted curls do the work: cards there read as feathers or chips
    if w < 0.4 or crowded(c, 0.036 if beard else 0.030 if chaps else 0.04 if mop else 0.05):
        continue
    placed.append(c)
    ln = (0.24 if beard else 0.27 if chaps else 0.15 if mop else 0.2) * float(rng.uniform(0.8, 1.2)) * (0.3 + 0.7 * w)
    fall = Vector((0.0, 0.45 if not beard else 0.1, -1.0))     # down, and back along the body
    if n.z > 0.5:
        fall = Vector(((0.9 if c.x >= 0 else -0.9), 0.55, -0.3))    # on top of the hump it parts to each side
    d = (fall - n * fall.dot(n))
    if n.z < -0.25:                                          # under the chest the wool hangs straight down: laid along the skin it stood out sideways in black spikes
        d = Vector((n.x * 0.25, n.y * 0.25 + 0.1, -1.0))
    if d.length < 1e-3:
        continue
    d = (d.normalized() + Vector(rng.normal(0, 0.12, 3).tolist())).normalized()
    side = d.cross(n).normalized() * ((0.045 if hem or mop else 0.055) * float(rng.uniform(0.8, 1.3)))
    lift = (0.012 if beard or chaps else 0.004) * (1 + float(rng.random()))
    p0 = c - n * 0.014 - d * 0.03
    p1 = c + d * ln * 0.45 + n * lift
    mid_ = SKIN.find(p1)                                       # the middle lies on the body too, or a lock on the hump's crown stands off it like a feather
    if mid_[2] < 0.07:
        p1 = Vector(mid_[0]) + SKINN[mid_[1]] * (0.004 + lift)
    near = SKIN.find(c + d * ln)                               # the tip lies on the body where there is body under it
    p2 = c + d * ln + n * lift * 0.6
    if near[2] < 0.12:
        p2 = Vector(near[0]) + SKINN[near[1]] * (0.003 + lift)
    else:
        p2 += Vector((0, 0, -0.03))
    col_ = zones(np.array([[abs(c.x - HEAD0[0]), c.y, c.z]]))[0][0]
    tile = int(np.argmin(((bison_fur.SHADES * 1.0 - col_) ** 2).sum(1) + rng.uniform(0, 0.006, 4))); tile = max(tile, 2) if (chaps or hem) and c.z < 0.92 else tile; flip = rng.random() < 0.5
    u0, u1 = (tile + 0.02) / bison_fur.TILES, (tile + 0.98) / bison_fur.TILES
    if flip:
        u0, u1 = u1, u0
    rows = [[bm.verts.new(p - side * k), bm.verts.new(p + side * k)] for p, k in ((p0, 0.85), (p1, 1.0), (p2, 0.95))]
    for q in range(2):
        v0, v1 = 1 - q * 0.5, 0.5 - q * 0.5
        cf_ = bm.faces.new((rows[q][0], rows[q][1], rows[q + 1][1], rows[q + 1][0]))
        cf_.material_index = 3
        for lp, uv in zip(cf_.loops, ((u0, v0), (u1, v0), (u1, v1), (u0, v1))):
            for uvl in uvls:
                lp[uvl].uv = uv
        cards.append(cf_)
print("wool cards", len(cards) // 2)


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
        a = d.cross(Vector((0, 1, 0.01))).normalized()           # the same way round on every ring, so the horn never twists
        b = d.cross(a)
        vs.append([bm.verts.new(c + (a * math.cos(2 * math.pi * q / seg) + b * math.sin(2 * math.pi * q / seg)) * r) for q in range(seg)])
    for k in range(steps):
        for q in range(seg):
            f = bm.faces.new((vs[k][q], vs[k][(q + 1) % seg], vs[k + 1][(q + 1) % seg], vs[k + 1][q]))
            f.material_index = 2


# Horns (B1984): out of the sides of the poll just above the small ears, then curving up, black and thick at the root.
_side = [vv.co for vv in bm.verts if 0.50 < vv.co.z < 0.60 and -1.08 < vv.co.y < -0.9 and head_w(vv.co) > 0.3 and ear_w(vv.co) < 0.05 and vv.link_faces and vv.link_faces[0].material_index != 3]
cx = float(HEAD0[0])
half = max(0.15, float(np.percentile([abs(q.x - cx) for q in _side], 92)))
print("horn roots", round(half, 3), len(_side))
for sx in (-1, 1):
    b0 = (cx + sx * (half - 0.05), -0.99, 0.55)
    cone(b0, (b0[0] + sx * 0.11, -1.0, 0.75), 0.052, seg=10, bend=(sx * 0.17, 0, -0.07), steps=8)      # short: at a foot long they read as a bull's
# A short tail (B1984: a strap that stuck out behind with a black diamond on its end): it leaves the rump as a thick dock, bends
# over and hangs close down the buttocks, and its last third is a switch of long dark hair, its locks starting one below another.
rump = max((vv.co for vv in bm.verts if -vv.co.y < -0.55 and vv.co.z > 0.9), key=lambda p: p.y).copy()
_stub = [vv for vv in bm.verts if vv.co.y > 0.4 and abs(vv.co.x - HEAD0[0]) < 0.14 and -0.2 < vv.co.z - rump.z < 0.16]
_flat = sorted(vv.co.y for vv in bm.verts if 0.14 <= abs(vv.co.x - HEAD0[0]) < 0.2 and -0.2 < vv.co.z - rump.z < 0.05)
_flat = _flat[int(len(_flat) * 0.9)] + 0.025
print("tail stub", round(rump.y, 3), "pulled in to", round(_flat, 3), len(_stub))
for vv in _stub:                                              # the horse's own dock stood out behind like a fin
    if vv.co.y > _flat:
        far = vv.co.y - _flat
        vv.co.y = _flat + 0.12 * far
        vv.co.z -= 0.35 * far
rump = max((vv.co for vv in _stub), key=lambda p: p.y).copy()
_back = lambda z: max((vv.co.y for vv in bm.verts if abs(vv.co.z - z) < 0.05 and abs(vv.co.x - HEAD0[0]) < 0.07 and vv.co.y > 0.3), default=rump.y - 0.1)
_hide = [f for f in bm.faces if f.material_index in (0, 1)]
_path = [(-0.10, -0.012, 0.022), (-0.035, -0.012, 0.032), (-0.008, -0.030, 0.035), (0.006, -0.064, 0.034)]      # y from the rump, z, radius
_path = [Vector((HEAD0[0], rump.y + y_, rump.z + z_)) for y_, z_, _ in _path]
_rad = [0.022, 0.032, 0.035, 0.034]
for k in range(1, 8):
    z_ = rump.z - 0.062 - 0.055 * k
    _path.append(Vector((HEAD0[0] + 0.012 * math.sin(k * 0.9), min(_path[-1].y + 0.004, max(_back(z_) + 0.035, _path[-1].y - 0.026)), z_)))
    _rad.append(0.033 - 0.0025 * k)
_rings = []
for k, (c, r) in enumerate(zip(_path, _rad)):
    d = (_path[min(k + 1, len(_path) - 1)] - _path[max(k - 1, 0)]).normalized()
    a = Vector((1, 0, 0)); b = d.cross(a).normalized()
    _rings.append([bm.verts.new(c + (a * math.cos(q / 10 * math.tau) + b * math.sin(q / 10 * math.tau)) * r) for q in range(10)])
_tailf = [bm.faces.new((A_[q], A_[(q + 1) % 10], B_[(q + 1) % 10], B_[q])) for A_, B_ in zip(_rings, _rings[1:]) for q in range(10)]
_tailf.append(bm.faces.new(_rings[-1]))
bmesh.ops.recalc_face_normals(bm, faces=_tailf)
_from = min(_hide, key=lambda f: (f.calc_center_median() - Vector((HEAD0[0] + 0.05, rump.y - 0.03, rump.z - 0.1))).length)
for f in _tailf:                                              # the rump's own coat
    f.material_index = _from.material_index
    for uvl in uvls:
        t_ = [lp[uvl].uv.copy() for lp in _from.loops]
        mid_ = sum(t_, Vector((0, 0))) / len(t_)
        for lp in f.loops:
            lp[uvl].uv = mid_ + Vector((lp.vert.co.x - HEAD0[0], lp.vert.co.z - rump.z)) * 0.02
_switch = []
for q in range(22):
    t_ = 5.2 + 4.6 * (q / 22) ** 0.8                          # where on the tail this lock starts
    k = min(int(t_), len(_path) - 2)
    c = _path[k].lerp(_path[k + 1], t_ - k)
    a_ = q * 2.4
    o_ = Vector((math.cos(a_), math.sin(a_), 0))
    s_ = Vector((-math.sin(a_), math.cos(a_), 0)) * float(rng.uniform(0.017, 0.027))
    ln = float(rng.uniform(0.2, 0.3)) * (1.0 if q > 8 else 0.8)
    wave = Vector((float(rng.normal(0, 0.012)), float(rng.normal(0, 0.012)), 0))
    pts = [(c + o_ * 0.012 + Vector((0, 0, 0.02)), 0.7), (c + o_ * 0.030 + wave - Vector((0, 0, ln * 0.5)), 1.0), (c + o_ * 0.016 + wave * 2 - Vector((0, 0, ln)), 0.8)]
    rows = [[bm.verts.new(p - s_ * w_), bm.verts.new(p + s_ * w_)] for p, w_ in pts]
    tile = 3 if q % 4 else 2
    u0 = (tile + 0.04 + 0.5 * float(rng.random())) / bison_fur.TILES
    u1 = u0 + 0.42 / bison_fur.TILES
    for k in range(2):
        v0, v1 = 1 - k * 0.5, 0.5 - k * 0.5
        cf_ = bm.faces.new((rows[k][0], rows[k][1], rows[k + 1][1], rows[k + 1][0])); cf_.material_index = 3; _switch.append(cf_)
        for lp, uv in zip(cf_.loops, ((u0, v0), (u1, v0), (u1, v1), (u0, v1))):
            for uvl in uvls:
                lp[uvl].uv = uv

_tailmark = bm.verts.layers.int.new("tail")
for f in _tailf + _switch:
    for vv in f.verts:
        vv[_tailmark] = 1

# The face (B1984): the horse's eye stayed shut behind its lid and the muzzle had no nose. A dark round eye stands in each
# socket, and the muzzle ends in a bare black nose pad (painted, see zones) with two comma-shaped nostrils.
from mathutils.bvhtree import BVHTree
bm.normal_update()
_skinf = [fc for fc in bm.faces if fc.material_index in (0, 1, 4)]
_vi = {}
_tree = BVHTree.FromPolygons([_vi.setdefault(vv, vv.co.copy()) for fc in _skinf for vv in fc.verts],
                             [list(range(n0, n0 + len(fc.verts))) for n0, fc in zip(np.cumsum([0] + [len(fc.verts) for fc in _skinf]).tolist(), _skinf)])


def button(at, out, along, r, tall, deep, seg=10, rings=5):
    """A flattened ball on the skin: r wide, r * tall long toward `along`, standing r * deep out of it."""
    out = out.normalized(); along = (along - out * along.dot(out)).normalized(); side = out.cross(along)
    rows = []
    for i in range(1, rings):
        ph = math.pi * i / rings
        rows.append([bm.verts.new(at + (side * math.cos(j / seg * math.tau) + along * math.sin(j / seg * math.tau) * tall) * r * math.sin(ph) + out * r * deep * math.cos(ph)) for j in range(seg)])
    top, low = bm.verts.new(at + out * r * deep), bm.verts.new(at - out * r * deep)
    made = []
    for j in range(seg):
        k = (j + 1) % seg
        made.append(bm.faces.new((top, rows[0][j], rows[0][k])))
        made.append(bm.faces.new((low, rows[-1][k], rows[-1][j])))
        for i in range(len(rows) - 1):
            made.append(bm.faces.new((rows[i][j], rows[i + 1][j], rows[i + 1][k], rows[i][k])))
    for fc in made:
        fc.material_index = 2


_ec = np.array([vv.co[:] for vv in eye.vertices])
face_dir = Vector((HEAD1 - HEAD0).tolist()).normalized()
EYES, NOSE = [], None
for sx in (-1, 1):
    c_ = _ec[np.sign(_ec[:, 0] - cx) == sx].mean(0)
    at, n_, _, _ = _tree.ray_cast(Vector((c_[0] + sx * 0.5, c_[1], c_[2])), Vector((-sx, 0, 0)))
    n_ = n_ if n_.x * sx > 0 else -n_
    n_ = (n_ + Vector((sx, -0.15, 0.1))).normalized()
    button(at - n_ * 0.009, n_, face_dir, 0.025, 1.0, 0.8, seg=12, rings=7)
    EYES.append(at.copy())
_tip = max((vv.co.dot(face_dir) for vv in bm.verts if vv.link_faces and vv.link_faces[0].material_index in (0, 1, 4) and head_w(vv.co) > 0.8))
_end_ = [vv.co for vv in bm.verts if vv.link_faces and vv.link_faces[0].material_index in (0, 1, 4) and head_w(vv.co) > 0.8 and vv.co.dot(face_dir) > _tip - 0.07]
_front = min(q.y for q in _end_)
NOSE = Vector((cx, _front, sum(q.z for q in _end_) / len(_end_)))
print("eyes", [tuple(round(float(q), 3) for q in e_) for e_ in EYES], "nose", tuple(round(float(q), 3) for q in NOSE), "half width", round(max(abs(q.x - cx) for q in _end_), 3))
for sx in (-1, 1):
    at, n_, _, _ = _tree.ray_cast(Vector((cx + sx * 0.052, _front - 0.5, NOSE.z + 0.03)), Vector((0, 1, 0)))
    if at is None:
        print("no skin under the nostril", sx)
        continue
    n_ = n_ if n_.y < 0 else -n_
    button(at - n_ * 0.001, n_, Vector((sx * 0.75, 0, 0.65)), 0.0155, 1.7, 0.3, seg=8)

uv0 = bm.loops.layers.uv[0]
_mid = Vector((float(HEAD0[0]), 0, 0))
_t, _u = [], []
for fc in bm.faces:
    if fc.material_index in (0, 1, 4):
        ls = list(fc.loops)
        for q in range(1, len(ls) - 1):
            _t.append([list(l_.vert.co - _mid) for l_ in (ls[0], ls[q], ls[q + 1])])
            _u.append([list(l_[uv0].uv) for l_ in (ls[0], ls[q], ls[q + 1])])
if "--keep-textures" not in sys.argv:
    bison_fur.paint(np.array(_t), np.array(_u), zones, TEX + "town_bison_diff.jpg", TEX + "town_bison_nor.jpg")
    bison_fur.sheet(TEX + "bisonfur_atlas.png")
mats = ["b_bison", "b_horn", "b_bisonfur"]
for fc in bm.faces:
    fc.material_index = {0: 0, 1: 0, 4: 0, 2: 1, 3: 2}[fc.material_index]
me = bpy.data.meshes.new("Bison")
bm.to_mesh(me)
bm.free()
eb = bmesh.new(); eb.from_mesh(eye)
for fc in eb.faces:
    fc.material_index = 1                                     # eyes: dark and glossy like the horns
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
# The tail hangs from the hips: its hair is nearest the hind legs, whose every step would stretch it.
_tv = [i for i, a_ in enumerate(ob.data.attributes["tail"].data) if a_.value]
print("tail vertices", len(_tv))
for g in ob.vertex_groups:
    g.remove(_tv)
ob.vertex_groups["BN_Pelvis_060_066"].add(_tv, 1.0, "REPLACE")
ob.data.attributes.remove(ob.data.attributes["tail"])
bpy.data.objects.remove(wsrc); bpy.data.objects.remove(arm)
# Feet on the ground at z = 0, centered on its body (the rig moves with it).
co = np.array([vv.co[:] for vv in ob.data.vertices])
# It stands on its four hooves, not on the lowest tip of its wool.
_hm = [i for i, mm in enumerate(ob.data.materials) if mm.name == "b_horn"][0]
_hv = np.array(sorted({v_ for pl in ob.data.polygons if pl.material_index == _hm for v_ in pl.vertices}))
_hv = co[_hv][co[_hv][:, 2] < 0.1]
_feet = [_hv[(np.sign(_hv[:, 0] - co[:, 0].mean()) == a_) & (np.sign(_hv[:, 1] - co[:, 1].mean()) == b_)][:, 2].min() for a_ in (-1, 1) for b_ in (-1, 1)]
print("feet", [round(float(q), 3) for q in _feet])
off = Vector((-(co[:, 0].min() + co[:, 0].max()) / 2, -(co[:, 1].min() + co[:, 1].max()) / 2, 0))
off.z = -float(np.mean(_feet))
ob.data.transform(Matrix.Translation(off))
rig.matrix_world = Matrix.Translation(off) @ rig.matrix_world
bpy.context.view_layer.update()
ob.data.transform(rig.matrix_world.inverted())               # the mesh in the rig's own space, as its child
ob.parent = rig
ob.matrix_parent_inverse = Matrix.Identity(4)
bpy.context.view_layer.update()
ob.modifiers.new("rig", "ARMATURE").object = rig
bpy.ops.object.shade_smooth()
# The tufts take the light as the body under them does, so they never show as pale or black chips.
_m = ob.data
_cardv = {v_ for pl in _m.polygons if _m.materials[pl.material_index].name == "b_bisonfur" for v_ in pl.vertices}
_body = [v_.index for v_ in _m.vertices if v_.index not in _cardv]
_kn = KDTree(len(_body))
for _i in _body:
    _kn.insert(_m.vertices[_i].co, _i)
_kn.balance()
_nor = [v_.normal.copy() for v_ in _m.vertices]
for _i in _cardv:
    _nor[_i] = (_nor[_kn.find(_m.vertices[_i].co)[1]] + 0.0 * _nor[_i]).normalized()
_m.normals_split_custom_set_from_vertices(_nor)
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
    def lin(t):
        return tuple(x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in t)   # Unity reads tints as sRGB
    img("b_bison", TEX + "town_bison_diff.jpg", (1.0, 1.0, 1.0))
    _bt = bpy.data.materials["b_bison"].node_tree
    _nt = _bt.nodes.new("ShaderNodeTexImage"); _nt.image = bpy.data.images.load(os.path.abspath(TEX + "town_bison_nor.jpg")); _nt.image.colorspace_settings.name = "Non-Color"
    _nm = _bt.nodes.new("ShaderNodeNormalMap"); _nm.inputs["Strength"].default_value = 1.2
    _bt.links.new(_nt.outputs[0], _nm.inputs["Color"]); _bt.links.new(_nm.outputs[0], _bt.nodes["Principled BSDF"].inputs["Normal"])
    img("b_horn", None, lin((0.085, 0.078, 0.07)))
    hm = bpy.data.materials["b_bisonfur"]; hm.use_nodes = True; hb = hm.node_tree.nodes["Principled BSDF"]; hb.inputs["Roughness"].default_value = 0.95
    ht = hm.node_tree.nodes.new("ShaderNodeTexImage"); ht.image = bpy.data.images.load(os.path.abspath(TEX + "bisonfur_atlas.png"))
    hc_ = hm.node_tree.nodes.new("ShaderNodeMath"); hc_.operation = "GREATER_THAN"; hc_.inputs[1].default_value = 0.45
    hx = hm.node_tree.nodes.new("ShaderNodeMix"); hx.data_type = "RGBA"; hx.blend_type = "MULTIPLY"; hx.inputs["Factor"].default_value = 1; hx.inputs[7].default_value = lin((1.0, 1.0, 1.0)) + (1,)
    hm.node_tree.links.new(ht.outputs[0], hx.inputs[6]); hm.node_tree.links.new(hx.outputs[2], hb.inputs["Base Color"])
    hm.node_tree.links.new(ht.outputs[1], hc_.inputs[0]); hm.node_tree.links.new(hc_.outputs[0], hb.inputs["Alpha"])
    s = bpy.context.scene
    for yaw, nm in ((80, "side"), (35, "front"), (10, "hoof"), (130, "back"), (165, "rump")):
        cam = bpy.data.objects.get("cam") or bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
        if cam.name not in s.collection.objects: s.collection.objects.link(cam)
        r = 4.2; a = math.radians(yaw)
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
