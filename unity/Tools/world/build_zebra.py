"""Builds the City Zoo's grazing zebra (B1545): Assets/World/Art/Models/Town/Zebra.fbx and its painted coat,
Assets/World/Art/Textures/Town/zebra_coat_diff.jpg.

There is no free zebra we can ship with a clean licence, so, like the bison (build_bison.py), it is the game's own paint
horse ("Horse" by henrysteve973, CC BY 4.0, credited in THIRD_PARTY_NOTICES.md): posed mid-graze from its Eat clip,
smaller, a little stockier, with a short standing mane and a thin tail. The stripes are worked out from where each point
is on the standing horse (upright round the barrel, bending over the haunches, rings down the legs, neck and face) and
painted into the horse's own texture layout.

Run from unity/:  python -I Tools/world/build_zebra.py [--preview OUT.png]
It is exported skinned with a grazing loop, which World.WorldGraze plays.
Materials (WorldTown specs): b_zebra (coat and mane), b_bisonhair (tail), b_horn (eyes)."""
import math
import os
import sys
import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

SRC = "Assets/Ranch/Art/Models/PaintHorse.fbx"
OUT = "Assets/World/Art/Models/Town/Zebra.fbx"
TEX = "Assets/World/Art/Textures/Town/zebra_coat_diff.jpg"
COAT, HAIR, EYES = "Object_121", "Object_119", "Object_117"
FRAME, LOOP, SCALE, TRIS = 80, (61, 106), 0.84, 5200

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=SRC)
arm = bpy.data.objects["PaintHorse"]
scene = bpy.context.scene


def points(name):
    """The named mesh as the current frame poses it, in world space."""
    dg = bpy.context.evaluated_depsgraph_get()
    ev = bpy.data.objects[name].evaluated_get(dg)
    me = bpy.data.meshes.new_from_object(ev)
    me.transform(ev.matrix_world)
    return me


# the standing horse, where the stripes are laid out
arm.animation_data.action = bpy.data.actions["PaintHorse|PaintHorse|Idle"]
scene.frame_set(1)
stand = np.array([v.co[:] for v in points(COAT).vertices])
hair_stand = np.array([v.co[:] for v in points(HAIR).vertices])
stand_z = stand[:, 2].min()
stand[:, 2] -= stand_z
hair_stand[:, 2] -= stand_z


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0.0, 1.0)
    return t * t * (3 - 2 * t)


top = stand[:, 2].max()
nose = stand[np.argmin(stand[:, 1])]
poll = stand[np.argmax(stand[:, 2])]
withers_y = np.percentile(stand[:, 1], 40)
print("STAND lo", stand.min(0).round(2), "hi", stand.max(0).round(2), "nose", nose.round(2), "poll", poll.round(2))


def coat(p):
    """Zebra color (0 to 1 RGB) at points p of the standing horse."""
    x, f, z = p[:, 0], -p[:, 1], p[:, 2]
    fn, fp, zp = -nose[1], -poll[1], poll[2]
    wob = 0.10 * np.sin(5.1 * z + 3.0 * f) + 0.07 * np.sin(11.0 * z + 7.0 * x + 1.3)
    rear = smooth(-0.15, -0.65, f)
    neck = smooth(0.42, 0.72, f) * smooth(0.95, 1.25, z)
    # along the face: from the poll to the nose
    axis = np.array([nose[1] - poll[1], nose[2] - poll[2]])
    ln = np.hypot(*axis)
    t = ((p[:, 1] - poll[1]) * axis[0] + (z - zp) * axis[1]) / ln ** 2
    head = smooth(-0.02, 0.18, t) * smooth(0.5, 0.75, f) * smooth(1.3, 1.5, z)      # the head only, not the front legs
    leg = 1 - smooth(0.62, 0.86, z)
    ph = 7.6 * (f * (1 - 0.62 * rear) + z * 0.85 * rear)              # the barrel, tipping over on the haunches
    ph = ph * (1 - neck) + (5.6 * f + 5.4 * (z - 1.0)) * neck
    ph = ph * (1 - leg) + (11.5 * z) * leg
    ph = ph * (1 - head) + (ln * t * 19.0 + 0.6 * np.abs(x) * 20) * head
    s = np.sin(2 * math.pi * (ph + wob))
    dark = smooth(-0.18, 0.18, s - 0.06)
    belly = smooth(0.95, 0.80, z) * smooth(0.5, 0.25, np.abs(f)) * smooth(0.62, 0.72, z)
    dark *= 1 - 0.9 * belly
    muzzle = smooth(0.80, 0.90, t) * head
    hoof = 1 - smooth(0.05, 0.075, z)
    dark = np.maximum(dark, np.maximum(muzzle, hoof))
    cream = np.array([0.80, 0.76, 0.69])
    black = np.array([0.085, 0.07, 0.062])
    return cream * (1 - dark[:, None]) + black * dark[:, None]


# paint the horse's texture layout: every triangle of the coat, filled with the color of its standing points
N = 1024
src = bpy.data.objects[COAT].data
src.calc_loop_triangles()
uv = np.array([d.uv[:] for d in src.uv_layers[0].data])
img = np.zeros((N, N, 3), np.float32)
have = np.zeros((N, N), bool)
for tri in src.loop_triangles:
    a, b, c = uv[list(tri.loops)] % 1.0 * N if (uv[list(tri.loops)] > 1).any() else uv[list(tri.loops)] * N
    p = stand[list(tri.vertices)]
    x0, y0 = np.floor(np.minimum(np.minimum(a, b), c)).astype(int) - 1
    x1, y1 = np.ceil(np.maximum(np.maximum(a, b), c)).astype(int) + 1
    x0, y0, x1, y1 = max(x0, 0), max(y0, 0), min(x1, N - 1), min(y1, N - 1)
    if x1 <= x0 or y1 <= y0 or x1 - x0 > N // 2:
        continue
    gx, gy = np.meshgrid(np.arange(x0, x1 + 1), np.arange(y0, y1 + 1))
    d = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1])
    if abs(d) < 1e-9:
        continue
    u = ((b[1] - c[1]) * (gx - c[0]) + (c[0] - b[0]) * (gy - c[1])) / d
    v = ((c[1] - a[1]) * (gx - c[0]) + (a[0] - c[0]) * (gy - c[1])) / d
    w = 1 - u - v
    pad = -1.5 / max(1.0, math.sqrt(abs(d)))                          # a little past the edge, so no seams show
    m = (u >= pad) & (v >= pad) & (w >= pad)
    if not m.any():
        continue
    pt = u[m][:, None] * p[0] + v[m][:, None] * p[1] + w[m][:, None] * p[2]
    img[gy[m], gx[m]] = coat(pt)
    have[gy[m], gx[m]] = True
rng = np.random.default_rng(3)
img[~have] = (0.45, 0.42, 0.38)
img *= (0.94 + 0.12 * rng.random((N, N, 1)))                          # short hair, not paint
Image.fromarray((np.clip(img[::-1], 0, 1) * 255).astype(np.uint8)).save(TEX, quality=88)

# the grazing loop, on a copy of the skeleton rested in the pose the mesh is taken in (as build_bison.py does)
arm.animation_data.action = bpy.data.actions["PaintHorse|PaintHorse|Eat"]
POSE = {}
for f in range(LOOP[0], LOOP[1] + 1):
    scene.frame_set(f)
    POSE[f] = {pb.name: pb.matrix.copy() for pb in arm.pose.bones}
scene.frame_set(FRAME)
bpy.context.view_layer.update()
coat_me, hair_me, eye_me = points(COAT), points(HAIR), points(EYES)
rig = arm.copy()
rig.data = arm.data.copy()
rig.name = rig.data.name = "ZebraRig"
rig.animation_data_clear()
scene.collection.objects.link(rig)
world = rig.matrix_world.copy()
rig.parent = None
rig.matrix_world = world
for pb in rig.pose.bones:
    pb.matrix_basis = arm.pose.bones[pb.name].matrix_basis.copy()
bpy.context.view_layer.objects.active = rig
bpy.ops.object.mode_set(mode="POSE")
bpy.ops.pose.select_all(action="SELECT")
bpy.ops.pose.armature_apply(selected=False)
rig.animation_data_create()
rig.animation_data.action = bpy.data.actions.new("ZebraGraze")
for f in range(LOOP[0], LOOP[1] + 1, 3):
    for pb in rig.pose.bones:
        pb.rotation_mode = "QUATERNION"
        pb.matrix = POSE[f][pb.name]
        bpy.context.view_layer.update()
        for path in ("location", "rotation_quaternion", "scale"):
            pb.keyframe_insert(path, frame=f - LOOP[0] + 1)
bpy.ops.object.mode_set(mode="OBJECT")
scene.frame_start, scene.frame_end = 1, LOOP[1] - LOOP[0] + 1


def skinned(me, source, mat, keep=None):
    """A mesh object with the source's bone weights, cut to the points in keep."""
    s = bpy.data.objects[source]
    ob = bpy.data.objects.new(mat, me)
    scene.collection.objects.link(ob)
    me.materials.clear()
    me.materials.append(bpy.data.materials.get(mat) or bpy.data.materials.new(mat))
    for p in me.polygons:
        p.material_index = 0
    ob.vertex_groups.clear()
    groups = [ob.vertex_groups.new(name=g.name) for g in s.vertex_groups]
    for i, v in enumerate(s.data.vertices):
        for g in v.groups:
            groups[g.group].add([i], g.weight, "REPLACE")
    if keep is not None:
        bm = bmesh.new()
        bm.from_mesh(me)
        bm.verts.ensure_lookup_table()
        bmesh.ops.delete(bm, geom=[bm.verts[i] for i in np.nonzero(~keep)[0]], context="VERTS")
        bm.to_mesh(me)
        bm.free()
    return ob


# the mane: a short upright brush along the crest, colored like the coat under it, so the stripes run up into it
x, f, z = stand[:, 0], -stand[:, 1], stand[:, 2]
crest = []
for k in range(19):
    fk = 0.50 + (-poll[1] + 0.02 - 0.50) * k / 18
    near = np.nonzero((np.abs(f - fk) < 0.035) & (np.abs(x - np.median(x)) < 0.05))[0]
    if len(near):
        crest.append(int(near[np.argmax(z[near])]))
crest = list(dict.fromkeys(crest))
body = skinned(coat_me, COAT, "b_zebra")
uvl = coat_me.uv_layers[0].data
vert_uv = {}
for lp in coat_me.loops:
    vert_uv.setdefault(lp.vertex_index, uvl[lp.index].uv[:])
mv, mf, muv, mw = [], [], [], []
side = Vector((1, 0, 0))
pts = [coat_me.vertices[i].co.copy() for i in crest]
for k, i in enumerate(crest):
    along = (pts[min(k + 1, len(pts) - 1)] - pts[max(k - 1, 0)]).normalized()
    up = side.cross(along)
    if up.dot(coat_me.vertices[i].normal) < 0:
        up = -up
    h = 0.105 * math.sin(math.pi * min(1.0, (k + 0.6) / 5) / 2) * (1.0 if k < len(crest) - 2 else 0.75)
    for sx, uh in ((-0.022, -0.02), (-0.010, h), (0.010, h), (0.022, -0.02)):
        mv.append(pts[k] + side * sx + up * uh)
        muv.append(vert_uv[i])
        mw.append(i)
    if k:
        b0, b1 = 4 * (k - 1), 4 * k
        mf += [(b0 + q, b0 + q + 1, b1 + q + 1, b1 + q) for q in range(3)]
mf += [(0, 1, 2, 3), tuple(range(4 * len(crest) - 1, 4 * len(crest) - 5, -1))]
mane_me = bpy.data.meshes.new("mane")
mane_me.from_pydata([v[:] for v in mv], [], mf)
lay = mane_me.uv_layers.new(name=coat_me.uv_layers[0].name)
for lp in mane_me.loops:
    lay.data[lp.index].uv = muv[lp.vertex_index]
mane_me.materials.append(bpy.data.materials["b_zebra"])
mane = bpy.data.objects.new("mane", mane_me)
scene.collection.objects.link(mane)
s = bpy.data.objects[COAT]
groups = [mane.vertex_groups.new(name=g.name) for g in s.vertex_groups]
for j, i in enumerate(mw):
    for g in s.data.vertices[i].groups:
        groups[g.group].add([j], g.weight, "REPLACE")

tail = skinned(hair_me, HAIR, "b_bisonhair", keep=hair_stand[:, 1] > 0.6)
tx = np.array([v.co[:] for v in tail.data.vertices])
mid = tx.mean(0)
for v in tail.data.vertices:                                          # a thin tail
    v.co.x = mid[0] + (v.co.x - mid[0]) * 0.55
eyes = skinned(eye_me, EYES, "b_horn")


def thin(ob, tris):
    n = sum(len(p.vertices) - 2 for p in ob.data.polygons)
    if n <= tris:
        return
    bpy.context.view_layer.objects.active = ob
    mod = ob.modifiers.new("thin", "DECIMATE")
    mod.ratio = tris / n
    bpy.ops.object.modifier_apply(modifier=mod.name)


thin(body, TRIS)
thin(tail, 900)
thin(eyes, 160)
bpy.ops.object.select_all(action="DESELECT")
for ob in (body, mane, tail, eyes):
    ob.select_set(True)
bpy.context.view_layer.objects.active = body
bpy.ops.object.join()
body.name = body.data.name = "Zebra"
for o in list(bpy.data.objects):
    if o not in (body, rig):
        bpy.data.objects.remove(o)
co = np.array([v.co[:] for v in body.data.vertices])
off = Vector((-(co[:, 0].min() + co[:, 0].max()) / 2, -(co[:, 1].min() + co[:, 1].max()) / 2, -co[:, 2].min()))
M = Matrix.Scale(SCALE, 4) @ Matrix.Translation(off)
body.data.transform(M)
rig.matrix_world = M @ rig.matrix_world
bpy.context.view_layer.update()
body.data.transform(rig.matrix_world.inverted())
body.parent = rig
body.matrix_parent_inverse = Matrix.Identity(4)
body.modifiers.new("rig", "ARMATURE").object = rig
bpy.context.view_layer.update()
bpy.ops.object.select_all(action="DESELECT")
body.select_set(True)
bpy.context.view_layer.objects.active = body
bpy.ops.object.shade_smooth()
print("RESULT model Zebra tris", sum(len(p.vertices) - 2 for p in body.data.polygons), "size", ((co.max(0) - co.min(0)) * SCALE).round(2))
rig.select_set(True)
bpy.ops.export_scene.fbx(filepath=OUT, use_selection=True, apply_scale_options="FBX_SCALE_ALL", bake_space_transform=False,
                         object_types={"MESH", "ARMATURE"}, mesh_smooth_type="EDGE", path_mode="STRIP", embed_textures=False,
                         add_leaf_bones=False, bake_anim=True, bake_anim_use_all_actions=False, bake_anim_use_nla_strips=False,
                         bake_anim_force_startend_keying=True, bake_anim_simplify_factor=0.5)
if "--preview" in sys.argv:
    def paint(name, path, tint, alpha=False):
        mt = bpy.data.materials[name]
        mt.use_nodes = True
        bs = mt.node_tree.nodes["Principled BSDF"]
        bs.inputs["Roughness"].default_value = 0.9
        bs.inputs["Base Color"].default_value = tint + (1,)
        if path:
            tx = mt.node_tree.nodes.new("ShaderNodeTexImage")
            tx.image = bpy.data.images.load(os.path.abspath(path))
            if alpha:
                mt.node_tree.links.new(tx.outputs[1], bs.inputs["Alpha"])
            else:
                mt.node_tree.links.new(tx.outputs[0], bs.inputs["Base Color"])
    paint("b_zebra", TEX, (1, 1, 1))
    paint("b_bisonhair", "Assets/Ranch/Art/Textures/horse_hair_cut.png", (0.04, 0.03, 0.025), True)
    paint("b_horn", None, (0.02, 0.018, 0.015))
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    scene.collection.objects.link(cam)
    scene.camera = cam
    sun = bpy.data.objects.new("sun", bpy.data.lights.new("sun", "SUN"))
    sun.data.energy, sun.rotation_euler = 3, (0.8, 0.2, 0.9)
    scene.collection.objects.link(sun)
    w = bpy.data.worlds.new("w")
    scene.world = w
    w.use_nodes = True
    w.node_tree.nodes["Background"].inputs[0].default_value = (0.55, 0.65, 0.8, 1)
    scene.render.engine, scene.cycles.samples = "CYCLES", 10
    scene.render.resolution_x, scene.render.resolution_y = 800, 520
    scene.frame_set(20)
    for k, a in enumerate((85, 35, 150)):
        a = math.radians(a)
        cam.location = (4.6 * math.sin(a), -4.6 * math.cos(a), 1.4)
        cam.rotation_euler = (Vector((0, 0, 0.65)) - cam.location).to_track_quat("-Z", "Y").to_euler()
        scene.render.filepath = sys.argv[sys.argv.index("--preview") + 1].replace(".png", f"-{k}.png")
        bpy.ops.render.render(write_still=True)
