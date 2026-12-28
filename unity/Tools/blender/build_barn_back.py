"""Builds the back door of the home barn, which comes with the second wing (B1854; user, Dec 28, 2026: "back door out of barn to
access the second wing?"). Run it again after build_env.py or build_rundown.py rebuilds the barn.

    python3 -I Tools/blender/build_barn_back.py Assets/Ranch/Art [preview-dir]

BarnOpen.fbx and BarnRundownOpen.fbx are the two barns with an opening in the back wall at the end of the aisle, in front of it the
fork and broom moved over; the game swaps their meshes in (RanchWing). BarnBackDoor.fbx is the frame, the sliding door standing
open outside and the concrete walk to the wing. Barn frame: x right, y back, z up, meters.
"""
import json, math, os, sys

ART = sys.argv[1]
PREVIEW = sys.argv[2] if len(sys.argv) > 2 else None
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "build_env.py"), encoding="utf-8").read()
sys.argv = [sys.argv[0], "--", ART]
exec(compile(src.split("# ------------------------------------------------------------------ barn\n")[0], "build_env.py", "exec"))

X0, X1, FL, TOP = 0.75, 2.05, 0.2, 3.4         # the opening: right of the water trough, left of the hose reel, high enough for a rider
BACK, T = 8.0, 0.16                            # outside of the back wall, and its thickness
WING = 13.2                                    # the edge of the second wing's covered walk
CX = (X0 + X1) / 2


def cut(name, out):
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"))
    ob = [o for o in bpy.context.selected_objects if o.type == 'MESH'][0]
    bpy.context.view_layer.objects.active = ob
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    if ob.data.has_custom_normals:
        bpy.ops.mesh.customdata_custom_splitnormals_clear()
    bm = bmesh.new()
    bm.from_mesh(ob.data)

    # the fork and the broom that lean on the wall there go to the other side of the bay, against the last stall
    seen, moved = set(), 0
    for v in bm.verts:
        if v in seen:
            continue
        part, todo = [], [v]
        seen.add(v)
        while todo:
            a = todo.pop()
            part.append(a)
            for e in a.link_edges:
                b = e.other_vert(a)
                if b not in seen:
                    seen.add(b)
                    todo.append(b)
        if all(0.85 < p.co.x < 1.95 and 7.2 < p.co.y < 7.9 and p.co.z < 2.0 for p in part):
            for p in part:
                p.co.x, p.co.y = 4.0 - p.co.x, 6.06 + (7.84 - p.co.y)
            moved += 1

    def wall():
        r = []
        for f in bm.faces:
            xs, ys, zs = zip(*(v.co for v in f.verts))
            if min(ys) > 7.75 and max(ys) < 8.12 and max(xs) > X0 + 1e-4 and min(xs) < X1 - 1e-4 and max(zs) > FL + 1e-4 and min(zs) < TOP - 1e-4:
                r.append(f)
        return r
    for co, no in (((X0, 0, 0), (1, 0, 0)), ((X1, 0, 0), (1, 0, 0)), ((0, 0, FL), (0, 0, 1)), ((0, 0, TOP), (0, 0, 1))):
        fs = wall()
        geom = list({e for f in fs for e in f.edges} | {v for f in fs for v in f.verts} | set(fs))
        bmesh.ops.bisect_plane(bm, geom=geom, plane_co=co, plane_no=no, dist=1e-5)
    gone = [f for f in wall() if X0 < f.calc_center_median().x < X1 and FL < f.calc_center_median().z < TOP]
    bmesh.ops.delete(bm, geom=gone, context='FACES')
    left = len(wall())
    bm.to_mesh(ob.data)
    bm.free()
    ob.name = ob.data.name = out
    print("RESULT cut", name, "faces out", len(gone), "still in the way", left, "tools moved", moved, [s.material.name for s in ob.material_slots])
    export([ob], out)
    return ob


def door():
    m = Mesh("BarnBackDoor")
    mid = BACK - T / 2 - 0.015
    deep = T + 0.17                                                     # through the wall, its lining and its battens
    for x in (X0, X1):                                                  # the frame stands 2 cm into the opening, over the cut ends
        s = -1 if x == X0 else 1
        m.box("trim_white", (x + s * 0.05, mid, (FL + TOP - 0.02) / 2), (0.14, deep, TOP - 0.02 - FL))
    m.box("trim_white", (CX, mid, TOP + 0.05), (X1 - X0 + 0.24, deep, 0.14))
    m.box("foundation", (CX, BACK - 0.03, FL - 0.045), (X1 - X0 - 0.04, 0.24, 0.1))
    # the door, slid open along its track
    w, h, y = X1 - X0 + 0.12, TOP - FL + 0.05, BACK + 0.13
    dx = X1 + 0.16 + w / 2
    m.box("barn_red", (dx, y, FL + h / 2), (w, 0.06, h))
    for z in (0.08, h / 2, h - 0.08):
        m.box("trim_white", (dx, y + 0.045, FL + z), (w - 0.32, 0.04, 0.16))          # between the stiles, not in their plane
    for s in (-1, 1):
        m.box("trim_white", (dx + s * (w / 2 - 0.08), y + 0.045, FL + h / 2), (0.16, 0.04, h))
    for z0 in (0.16, h / 2 + 0.08):
        m.beam("trim_white", (dx - w / 2 + 0.16, y + 0.04, FL + z0), (dx + w / 2 - 0.16, y + 0.04, FL + z0 + h / 2 - 0.24), 0.03, 0.13)
    m.box("metal_dark", (X1 + 0.12, y - 0.01, TOP + 0.17), (2 * w + 0.4, 0.05, 0.06))
    for x in (dx - w / 2 + 0.2, dx + w / 2 - 0.2):
        m.box("metal_dark", (x, y + 0.03, TOP + 0.1), (0.06, 0.03, 0.2))
    m.box("metal_dark", (dx - w / 2 + 0.08, y + 0.09, FL + 1.05), (0.03, 0.05, 0.24))
    # the walk to the wing: level with both floors, its sides sloped to the ground
    half, slope, top = 0.95, 0.3, FL - 0.005
    ring = [(-half - slope, -0.12), (half + slope, -0.12), (half, top), (-half, top)]
    i = m.mi("foundation")
    a = [m.bm.verts.new((CX + x, BACK + 0.05, z)) for x, z in ring]
    b = [m.bm.verts.new((CX + x, WING + 0.02, z)) for x, z in ring]
    m.bm.faces.new(a).material_index = i
    m.bm.faces.new(b[::-1]).material_index = i
    for k in range(4):
        n = (k + 1) % 4
        m.bm.faces.new((a[k], b[k], b[n], a[n])).material_index = i
    ob = m.finish()
    export([ob], "BarnBackDoor")
    return ob


worn = cut("BarnRundown", "BarnRundownOpen")
clear()
for mt in list(bpy.data.materials):          # or the next barn's are called "porch_wood.001"
    bpy.data.materials.remove(mt)
barn, back = cut("Barn", "BarnOpen"), door()

if PREVIEW:
    def bring(name, mat):
        bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, name + ".fbx"))
        got = [o for o in bpy.context.selected_objects if o.type == 'MESH']
        for o in got:
            o.matrix_world = mat @ o.matrix_world
        return got
    I = Matrix.Identity(4)
    bring("BarnWingB", Matrix.Translation((-1.0, 19.0, 0)))
    bring("BarnWingA", Matrix.Translation((-5.6, 0, 0)) @ Matrix.Rotation(-math.pi / 2, 4, 'Z'))
    bring("WaterTrough", Matrix.Translation((-0.3, 7.35, FL)))
    bring("WaterPump", Matrix.Translation((-1.9, 7.45, FL)) @ Matrix.Rotation(-math.pi / 2, 4, 'Z'))
    bring("BarnRooms", I)
    bring("WashRack", Matrix.Translation((-2.4, 9.9, 0.15)) @ Matrix.Rotation(math.pi / 2, 4, 'Z'))
    d = json.load(open(os.path.join(ART, "..", "Data", "barn_wing.json")))
    for g in d["gates"]:
        bring("StallGate", Matrix.Translation((g["x"] - 1.0, g["y"] + 19.0, FL)) @ Matrix.Rotation(-math.pi / 2, 4, 'Z'))
    COL = {"barn_red": (.28, .035, .025), "trim_white": (.75, .73, .68), "roof_metal": (.22, .23, .24), "porch_wood": (.32, .20, .11), "foundation": (.42, .40, .37),
           "hay": (.62, .47, .17), "metal_dark": (.06, .06, .06), "glass": (.12, .17, .2), "trough_rim": (.25, .26, .27), "trough_metal": (.25, .26, .27), "trough_water": (.1, .15, .18),
           "door_dark": (.12, .07, .04), "wash_concrete": (.4, .39, .36), "wash_hose": (.05, .2, .08), "wash_hose_reel": (.1, .2, .1), "pump_iron": (.08, .14, .1), "pump_pad": (.4, .39, .36)}
    for mt in bpy.data.materials:
        mt.use_nodes = True
        p = mt.node_tree.nodes.get("Principled BSDF")
        if p:
            p.inputs["Base Color"].default_value = (*COL.get(mt.name.split(".")[0], (.35, .3, .25)), 1)
            p.inputs["Roughness"].default_value = .8
    bpy.ops.mesh.primitive_plane_add(size=200)
    gm = bpy.data.materials.new("ground"); gm.use_nodes = True
    gm.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (.16, .19, .06, 1)
    bpy.context.object.data.materials.append(gm)
    sc = bpy.context.scene
    sun = bpy.data.objects.new("s", bpy.data.lights.new("s", "SUN")); sun.data.energy = 3.5; sun.rotation_euler = (math.radians(-45), 0, math.radians(35)); sc.collection.objects.link(sun)
    for y in (-5, 0, 5.2):
        lamp = bpy.data.objects.new("l", bpy.data.lights.new("l", "POINT")); lamp.data.energy = 120; lamp.location = (0, y, 3.5); sc.collection.objects.link(lamp)
    w = bpy.data.worlds.new("w"); w.use_nodes = True; bg = w.node_tree.nodes["Background"]; bg.inputs[0].default_value = (.55, .68, .85, 1); bg.inputs[1].default_value = .9; sc.world = w
    cam = bpy.data.objects.new("c", bpy.data.cameras.new("c")); sc.collection.objects.link(cam); sc.camera = cam
    sc.render.engine = "CYCLES"; sc.cycles.samples = 24; sc.cycles.use_denoising = False; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 1000, 640
    for i, (eye, at, lens) in enumerate([((-0.6, -0.5, 2.1), (1.0, 8, 1.6), 24), ((6.5, 12.6, 3.2), (0.8, 9.2, 1.4), 22), ((1.4, 6.2, 1.9), (1.2, 16, 1.3), 24), ((-9, 12.2, 4.2), (1, 10.5, 1.0), 24)]):
        cam.location = eye; cam.data.lens = lens; cam.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat("-Z", "Y").to_euler()
        sc.render.filepath = os.path.join(PREVIEW, f"back{i}.png"); bpy.ops.render.render(write_still=True)
