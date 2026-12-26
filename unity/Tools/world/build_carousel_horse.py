"""Carved carousel horses (B1538) from the game's own paint horse: two gallop poses, thinned to about 1,700 triangles each.

The coat, the mane and tail, and the saddle and bridle are kept apart so build_landmarks.py can paint each one. The hair
is sheets of strands on the living horse, so it is turned into one solid shape, as a wood carver would cut it.
Source: "Horse" by henrysteve973 (CC BY 4.0, see THIRD_PARTY_NOTICES.md).

Run from unity/:  python -I Tools/world/build_carousel_horse.py
Writes Tools/world/carousel_horses.json: poses, each {part: {"v": [x, y, z, ...], "f": [[i, j, k], ...]}}, nose along +x,
standing about its own middle, 1 unit nose to croup."""
import json
import os
import bpy

SRC = "Assets/Ranch/Art/Models/PaintHorse.fbx"
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "carousel_horses.json")
POSES = (("Jump", 12), ("Canter", 4))
PARTS = {"coat": (("Object_121",), 900), "hair": (("Object_119",), 360), "tack": (("Object_115", "Object_12"), 520)}

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=SRC)
arm = next(o for o in bpy.data.objects if o.type == 'ARMATURE')
scene = bpy.context.scene
out = []
for act, frame in POSES:
    arm.animation_data.action = bpy.data.actions["PaintHorse|PaintHorse|" + act]
    scene.frame_set(frame)
    bpy.context.view_layer.update()
    dg = bpy.context.evaluated_depsgraph_get()
    pose = {}
    for part, (names, want) in PARTS.items():
        made = []
        for n in names:
            src = bpy.data.objects[n]
            me = bpy.data.meshes.new_from_object(src.evaluated_get(dg))
            me.transform(src.matrix_world)
            me.materials.clear()
            ob = bpy.data.objects.new(part, me)
            scene.collection.objects.link(ob)
            made.append(ob)
        bpy.ops.object.select_all(action='DESELECT')
        for ob in made:
            ob.select_set(True)
        ob = bpy.context.view_layer.objects.active = made[0]
        if len(made) > 1:
            bpy.ops.object.join()
        bpy.ops.object.mode_set(mode='EDIT')
        bpy.ops.mesh.select_all(action='SELECT')
        bpy.ops.mesh.remove_doubles(threshold=0.001)
        bpy.ops.object.mode_set(mode='OBJECT')
        if part == "hair":
            mod = ob.modifiers.new("thick", 'SOLIDIFY')
            mod.thickness, mod.offset = 0.045, 0.0
            bpy.ops.object.modifier_apply(modifier=mod.name)
            mod = ob.modifiers.new("solid", 'REMESH')
            mod.mode, mod.voxel_size = 'VOXEL', 0.022
            bpy.ops.object.modifier_apply(modifier=mod.name)
        tris = sum(len(p.vertices) - 2 for p in ob.data.polygons)
        mod = ob.modifiers.new("thin", 'DECIMATE')
        mod.ratio = min(1.0, want / tris)
        mod.use_collapse_triangulate = True
        bpy.ops.object.modifier_apply(modifier=mod.name)
        pose[part] = ob
    pts = [v.co for v in pose["coat"].data.vertices]
    lo, hi = [min(p[k] for p in pts) for k in range(3)], [max(p[k] for p in pts) for k in range(3)]
    mid, ln = [(a + b) / 2 for a, b in zip(lo, hi)], hi[1] - lo[1]
    rec = {}
    for part, ob in pose.items():                                      # nose from -y to +x
        rec[part] = {"v": [round(c, 4) for v in ob.data.vertices for c in (-(v.co.y - mid[1]) / ln, (v.co.x - mid[0]) / ln, (v.co.z - mid[2]) / ln)],
                     "f": list({tuple(sorted(p.vertices)): list(p.vertices) for p in ob.data.polygons}.values())}    # no face twice
        print("RESULT", act, part, len(rec[part]["f"]))
        bpy.data.objects.remove(ob)
    out.append(rec)
json.dump(out, open(OUT, "w"), separators=(",", ":"))
