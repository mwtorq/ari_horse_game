"""Seated theatergoers for the Grand Theater's audience, made from the game's own Rocketbox townsfolk (B739).

Run from unity/ (Blender's bpy module, as build_theater_hall.py):
  python -I Tools/theater/make_crowd_busts.py -- <out_dir>
For each of the 16 people in PEOPLE it imports Assets/People/Art/Models/<name>.fbx, poses the skeleton sitting
(thighs forward, shins down, hands in the lap, fingers drawn in), bakes the pose, drops the alpha-cut lashes and decimates the head and the body apart (HEAD_TRIS, BODY_TRIS). Writes <out_dir>/crowd_busts.json
(per person: its atlas cells and its triangles as [is_head, positions relative to the pelvis in meters,
Blender axes, facing -y, texture UVs of its own head or body map]) and Assets/Theater/Art/Textures/theater_crowd_atlas.jpg: 2048 x 2048, a 256 px square
for each person's head (top two rows) and for each of their three body colorways, so one material draws the whole house.
The Rocketbox models and textures are MIT licensed (Assets/People/Art/ROCKETBOX_LICENSE.md).
"""
import json, os, sys
import bpy, bmesh
from mathutils import Vector, Matrix
from PIL import Image

OUT = sys.argv[sys.argv.index("--") + 1] if __name__ == "__main__" else None
PEOPLE = ["RB_Business_Female_01", "RB_Business_Female_02", "RB_Business_Male_01", "RB_Business_Male_02",
          "RB_Business_Male_03", "RB_Female_Adult_01", "RB_Female_Adult_03", "RB_Female_Adult_05",
          "RB_Female_Adult_09", "RB_Female_Adult_13", "RB_Male_Adult_03", "RB_Male_Adult_05", "RB_Male_Adult_08",
          "RB_Male_Adult_10", "RB_Male_Adult_13", "RB_Male_Adult_17"]
SUITS = 5                     # the first five wear dark suits: the orchestra and the private boxes use them
HEAD_TRIS, BODY_TRIS = 200, 240     # triangles per person: the face is what people look at
CELL = 256                     # an 8 x 8 grid: the 16 heads in the top two rows, then the 48 clothes colorways
ATLAS_W, ATLAS_H = 2048, 2048
FACE_GAMMA = 0.8
MODELS = os.path.join("Assets", "People", "Art", "Models")
PTEX = os.path.join("Assets", "People", "Art", "Textures")
ATLAS = os.path.join("Assets", "Theater", "Art", "Textures", "theater_crowd_atlas.jpg")


def rect(x, y, size):
    """The UV rectangle [u0, v0, u1, v1] of the atlas square of size px whose top left pixel is (x, y)."""
    return [x / ATLAS_W, 1 - (y + size) / ATLAS_H, (x + size) / ATLAS_W, 1 - y / ATLAS_H]


def seated(name, arms=None, head_tris=HEAD_TRIS, body_tris=BODY_TRIS):
    """Imports, poses, bakes and thins one person. arms: where the left and the right arm go, each (upper arm, forearm)
    as directions with x outward; the hands lie in the lap without it. Returns the head and body pieces, the material
    names and the bottom of the neck (the head turns about it), relative to the pelvis."""
    lap = ((0.1, -0.25, -1), (-0.12, -1, -0.35))
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"))
    arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
    ob = [o for o in bpy.data.objects if o.type == 'MESH'][0]
    rig = arm.data.bones[0].name.split(" ")[0]               # Bip01, or Bip02 for the children
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode='POSE')
    W = arm.matrix_world.to_3x3()

    def aim(bone, child, d):
        """Turns bone about its head so that it points from its head toward its child's head along world d."""
        pb, ch = arm.pose.bones[bone], arm.pose.bones[child]
        q = (W @ (ch.head - pb.head)).normalized().rotation_difference(d.normalized())
        Mw = arm.matrix_world @ pb.matrix
        R = Matrix.Translation(Mw.translation) @ q.to_matrix().to_4x4() @ Matrix.Translation(-Mw.translation)
        pb.matrix = arm.matrix_world.inverted() @ R @ Mw
        bpy.context.view_layer.update()

    for side, sx in (("L", 1), ("R", -1)):                 # the model faces -y
        upper, fore = (arms or (lap, lap))[0 if side == "L" else 1]
        aim(rig + " %s UpperArm" % side, rig + " %s Forearm" % side, Vector((upper[0] * sx, upper[1], upper[2])))
        aim(rig + " %s Forearm" % side, rig + " %s Hand" % side, Vector((fore[0] * sx, fore[1], fore[2])))
        aim(rig + " %s Thigh" % side, rig + " %s Calf" % side, Vector((0.08 * sx, -1, 0.03)))
        aim(rig + " %s Calf" % side, rig + " %s Foot" % side, Vector((0, -0.1, -1)))
    # Fingers drawn in to a loose fist: at a few hundred triangles, spread fingers decimate into spikes.
    for pb in arm.pose.bones:
        if pb.name.endswith(("Finger0", "Finger1", "Finger2", "Finger3", "Finger4")):
            pb.scale = (0.45, 0.45, 0.45)
    bpy.context.view_layer.update()
    bpy.ops.object.mode_set(mode='OBJECT')
    pel = arm.matrix_world @ arm.data.bones[rig + " Pelvis"].head_local
    neck = arm.matrix_world @ arm.pose.bones[rig + " Neck"].head - pel
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg), depsgraph=dg)
    me.transform(ob.matrix_world)
    me.transform(Matrix.Translation(-pel))
    mats = [m.name for m in ob.data.materials]
    pieces = []
    for head in (True, False):                          # the face gets its own, larger share of the triangles
        bm = bmesh.new()
        bm.from_mesh(me)
        kill = [f for f in bm.faces if mats[f.material_index].endswith("opacity")
                or mats[f.material_index].endswith("head") != head]
        bmesh.ops.delete(bm, geom=kill, context='FACES')
        bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context='VERTS')
        part = bpy.data.meshes.new(name + ("_head" if head else "_body"))
        bm.to_mesh(part)
        bm.free()
        cut = bpy.data.objects.new(part.name, part)
        bpy.context.scene.collection.objects.link(cut)
        dm = cut.modifiers.new("decimate", 'DECIMATE')
        dm.ratio = min(1.0, (head_tris if head else body_tris) / max(1, sum(len(q.vertices) - 2 for q in part.polygons)))
        dm.use_collapse_triangulate = True
        dg = bpy.context.evaluated_depsgraph_get()
        low = bpy.data.meshes.new_from_object(cut.evaluated_get(dg), depsgraph=dg)
        low.calc_loop_triangles()
        pieces.append((low, head))
    return pieces, mats, neck


def main():
    os.makedirs(OUT, exist_ok=True)
    atlas = Image.new("RGB", (ATLAS_W, ATLAS_H), (40, 36, 34))
    people = []
    for i, name in enumerate(PEOPLE):
        pieces, mats, _ = seated(name)
        rb = mats[0].split("_")[0]                         # the Rocketbox id, e.g. f001
        spots = [((i % 8) * CELL, (i // 8) * CELL, CELL)]
        spots += [(((16 + 3 * i + k) % 8) * CELL, ((16 + 3 * i + k) // 8) * CELL, CELL) for k in range(3)]
        cells = {"head": rect(*spots[0]), "body": [rect(*sp) for sp in spots[1:]]}
        files = ["RB_%s_head_col.jpg" % rb, "RB_%s_body_col.jpg" % rb, "RB_%s_body_v1_col.jpg" % rb,
                 "RB_%s_body_v2_col.jpg" % rb]
        for (x, y, size), f in zip(spots, files):
            im = Image.open(os.path.join(PTEX, f)).convert("RGB").resize((size, size), Image.LANCZOS)
            if f.endswith("_head_col.jpg"):
                # The house lights come from the stage side and leave faces in hard shade, so the faces are lifted
                # here (a gentle gamma), which keeps the one plain lit material.
                im = im.point(lambda c: int(255 * (c / 255.0) ** FACE_GAMMA + 0.5))
            atlas.paste(im, (x, y))
        tris = []
        for low, head in pieces:
            uvl = low.uv_layers.active.data
            for t in low.loop_triangles:
                pos = [round(c, 4) for v in t.vertices for c in low.vertices[v].co]
                uv = [round(c, 5) for l in t.loops for c in uvl[l].uv]
                tris.append([1 if head else 0, pos, uv])
        people.append({"name": name, "cells": cells, "tris": tris})
        print("RESULT bust", name, rb, "tris", len(tris))
    atlas.save(ATLAS, quality=88)
    json.dump({"suits": SUITS, "people": people}, open(os.path.join(OUT, "crowd_busts.json"), "w"),
              separators=(",", ":"))


if __name__ == "__main__":
    main()
