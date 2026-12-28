"""Builds the two wings you can add to the home barn (B1852; user, Dec 28, 2026: "how do you expand your barn (# of stalls)?"):
BarnWingA leans against the barn's west wall, BarnWingB stands on its own behind it. Each is a row of four stalls under one
roof, with a covered walk in front, in the barn's own boards, trim, metal roof and stall fittings.

    python3 -I Tools/blender/build_barn_wing.py Assets/Ranch/Art [preview-dir]

Blender axes, meters: x along the row, the back wall at y = 0, the walk toward -y (Unity +z), the ground at z = 0. Writes
Models/BarnWingA.fbx, Models/BarnWingB.fbx and Ranch/Data/barn_wing.json (stall and gate places, read by RanchSceneBuilder.Wings.cs).
"""
import json, math, os, random, sys

ART = sys.argv[1]
PREVIEW = sys.argv[2] if len(sys.argv) > 2 else None
HERE = os.path.dirname(os.path.abspath(__file__))
# The mesh helper, export and window of the barn's own builder.
src = open(os.path.join(HERE, "build_env.py"), encoding="utf-8").read()
sys.argv = [sys.argv[0], "--", ART]
exec(compile(src.split("# ------------------------------------------------------------------ barn\n")[0], "build_env.py", "exec"))
exec("def window(" + src.split("\ndef window(")[1].split("\n\n\n")[0])

HALF, PITCH = 7.94, 3.9             # half the row's length, and one stall
D, WALK = 3.3, 2.5                  # depth of the stalls, and of the walk in front of them
T, FL, HI, LO = 0.14, 0.2, 4.2, 3.0  # wall, floor height, roof at the back and at the front posts
STARTS = [-7.8 + PITCH * i for i in range(4)]
FRONT = -(D + WALK)


def roof_z(y):
    return HI + (LO - HI) * (-y) / (D + WALK - 0.1)


def end_wall(m, mat, x, thick, y0, y1, bottom=0.0):
    """A wall across the row's end under the slope of the roof."""
    i = m.mi(mat)
    a = [m.bm.verts.new((x - thick / 2, y, z)) for y, z in ((y0, bottom), (y1, bottom), (y1, roof_z(y1)), (y0, roof_z(y0)))]
    b = [m.bm.verts.new((x + thick / 2, v.co.y, v.co.z)) for v in a]
    m.bm.faces.new(a).material_index = i
    m.bm.faces.new(b[::-1]).material_index = i
    for k in range(4):
        n = (k + 1) % 4
        m.bm.faces.new((a[k], b[k], b[n], a[n])).material_index = i


def tub(m, mat, c, r0, r1, depth, sides=12):
    r = bmesh.ops.create_cone(m.bm, cap_ends=True, segments=sides, radius1=r0, radius2=r1, depth=depth)
    bmesh.ops.translate(m.bm, verts=r["verts"], vec=Vector(c))
    for f in {f for v in r["verts"] for f in v.link_faces}:
        f.material_index = m.mi(mat)


def wing(name, own):
    """own: it stands by itself, with a battened back wall, windows and a roof that hangs over behind."""
    m = Mesh(name)
    rnd = random.Random(name)
    back = 0.0 if own else 0.1                                      # reaches the barn's wall
    # floor, a curb along the walk, and a ramp up to it at each end
    m.box("foundation", (0, (FRONT + back) / 2, FL / 2 - 0.2), (2 * HALF + 0.06, back - FRONT, FL + 0.4))
    for s in (-1, 1):
        m.beam("foundation", (s * (HALF + 1.7), -(D + WALK / 2), -0.06), (s * (HALF - 0.02), -(D + WALK / 2), FL - 0.045), WALK - 0.16, 0.09)
    # back wall, lined with raw boards
    if own:
        ys = [-HALF]
        for y0 in STARTS:
            ys += [y0 + PITCH / 2 - 0.45, y0 + PITCH / 2 + 0.45]
        ys.append(HALF)
        for i in range(0, len(ys), 2):
            m.box("barn_red", ((ys[i] + ys[i + 1]) / 2, -T / 2, HI / 2), (ys[i + 1] - ys[i], T, HI))
        for y0 in STARTS:
            c = y0 + PITCH / 2
            m.box("barn_red", (c, -T / 2, 1.95 / 2), (0.9, T, 1.95))
            m.box("barn_red", (c, -T / 2, (2.85 + HI) / 2), (0.9, T, HI - 2.85))
            window(m, (c, -0.02, 2.4), 0.9, 0.9, 'Y', 1)
            for dx in (-0.45, 0.45):
                m.box("porch_wood", (c + dx * 1.06, -T - 0.02, 2.4), (0.07, 0.06, 1.02))
            m.box("porch_wood", (c, -T - 0.03, 1.92), (1.02, 0.1, 0.06))
            m.box("porch_wood", (c, -T - 0.02, 2.88), (1.02, 0.06, 0.07))
    else:
        m.box("barn_red", (0, -T / 2, HI / 2), (2 * HALF, T, HI))
    lin = -T - 0.015
    for y0 in STARTS:
        c = y0 + PITCH / 2
        if own:
            for s in (-1, 1):
                m.box("porch_wood", (c + s * (PITCH / 2 + 0.45) / 2, lin, (FL + HI) / 2), (PITCH / 2 - 0.45, 0.03, HI - FL))
            m.box("porch_wood", (c, lin, (FL + 1.95) / 2), (0.9, 0.03, 1.95 - FL))
            m.box("porch_wood", (c, lin, (2.85 + HI) / 2), (0.9, 0.03, HI - 2.85))
        else:
            m.box("porch_wood", (c, lin, (FL + HI) / 2), (PITCH, 0.03, HI - FL))
    # end walls of the stalls, with battens and white corners
    for s in (-1, 1):
        end_wall(m, "barn_red", s * (HALF - T / 2), T, -D, back)
        end_wall(m, "porch_wood", s * (HALF - T - 0.015), 0.03, -D + 0.05, -T, FL)
        y = -0.25
        while y > -D + 0.2:
            z = roof_z(y) - 0.1
            m.box("barn_red", (s * (HALF + 0.02), y, z / 2), (0.05, 0.07, z))
            y -= 0.42
        for y in ((-D + 0.05, -0.05) if own else (-D + 0.05,)):
            m.box("trim_white", (s * (HALF - 0.05), y, (roof_z(y) - 0.05) / 2), (0.18, 0.18, roof_z(y) - 0.05))
    if own:
        x = -HALF + 0.21
        while x < HALF:
            if min(abs(x - (y0 + PITCH / 2)) for y0 in STARTS) > 0.55:
                m.box("barn_red", (x, 0.02, HI / 2), (0.07, 0.05, HI - 0.06))
            x += 0.42
        m.box("trim_white", (0, 0.03, HI - 0.12), (2 * HALF, 0.06, 0.2))
    # stalls: partitions, fronts and posts as in the barn; the gates are StallGate.fbx on hinges
    stalls, gates = [], []
    for i in range(5):
        x = -7.8 + PITCH * i
        if 0 < i < 4:
            m.box("porch_wood", (x, -(D + T) / 2, FL + 0.75), (0.08, D - T, 1.5))
            for z in (1.72, 1.96, 2.2):
                m.box("metal_dark", (x, -(D + T) / 2, FL + z), (0.03, D - T, 0.03))
        px = max(-7.74, min(7.74, x))
        if 0 < i < 4:
            m.box("porch_wood", (px, -D, (FL + roof_z(-D)) / 2), (0.16, 0.16, roof_z(-D) - FL))
    m.box("porch_wood", (0, -D, roof_z(-D) - 0.11), (2 * HALF - 0.3, 0.14, 0.22))                        # plate over the stall fronts
    for y0 in STARTS:
        gate = y0 + 1.5
        end = y0 + PITCH
        m.box("porch_wood", (gate, -D, FL + 1.15), (0.14, 0.14, 2.3))
        m.box("porch_wood", ((gate + end) / 2, -D, FL + 0.7), (end - gate, 0.08, 1.4))
        for z in (1.62, 1.86, 2.1):
            m.box("metal_dark", ((gate + end) / 2, -D, FL + z), (end - gate, 0.03, 0.03))
        gates.append({"x": round(gate - 0.07, 3), "y": -D})
        stalls.append({"x": round(y0 + 2.1, 3), "y": round(-D + 1.57, 3)})
        # straw, and a bucket on the back wall
        c = y0 + PITCH / 2
        m.box("hay", (c, -(D + T) / 2, FL + 0.03), (PITCH - 0.12, D - T - 0.14, 0.06))
        for _ in range(4):
            m.box("hay", (c + rnd.uniform(-1.0, 1.0), -(D + T) / 2 + rnd.uniform(-0.7, 0.7), FL + rnd.uniform(0.06, 0.1)),
                  (rnd.uniform(0.9, 1.5), rnd.uniform(0.8, 1.3), 0.08), rz=rnd.uniform(0, 3.1), ry=rnd.uniform(-0.03, 0.03))
        bx = y0 + 3.5
        tub(m, "trough_rim", (bx, -T - 0.24, FL + 0.95), 0.125, 0.155, 0.27)
        tub(m, "trough_water", (bx, -T - 0.24, FL + 1.082), 0.14, 0.14, 0.01)
        m.box("metal_dark", (bx, -T - 0.06, FL + 1.12), (0.05, 0.06, 0.04))
    # posts and beam along the open side of the walk, with braces
    py = FRONT + 0.12
    for i in range(5):
        x = max(-7.82, min(7.82, -7.8 + PITCH * i))
        m.box("trim_white", (x, py, (FL - 0.1 + roof_z(py) - 0.2) / 2), (0.16, 0.16, roof_z(py) - 0.2 - FL + 0.1))
        m.box("trim_white", (x, py, FL + 0.12), (0.24, 0.24, 0.24))
        for s in (-1, 1):
            if abs(x + s * 0.7) < HALF:
                m.beam("trim_white", (x, py, roof_z(py) - 0.95), (x + s * 0.62, py, roof_z(py) - 0.33), 0.09, 0.09)
    m.box("trim_white", (0, py, roof_z(py) - 0.13), (2 * HALF, 0.14, 0.24))
    # rafters, boards under the roof, and the roof
    y1, y2 = FRONT - 0.3, (0.35 if own else back)
    x = -HALF + 0.1
    while x < HALF:
        m.beam("porch_wood", (x, -T, roof_z(-T) - 0.07), (x, y1 + 0.08, roof_z(y1 + 0.08) - 0.07), 0.07, 0.14)
        x += (2 * HALF - 0.2) / 16
    over = 0.35 if own else 0.0
    i = m.mi("roof_metal")
    for mat, lift, thick, ins in (("porch_wood", 0.0, 0.03, 0.06), ("roof_metal", 0.03, 0.1, 0.0)):
        i = m.mi(mat)
        X = HALF + (over if own else 0.0) - ins
        ring = [(y1 + ins, roof_z(y1 + ins) + lift), (y2 - ins, roof_z(y2 - ins) + lift), (y2 - ins, roof_z(y2 - ins) + lift + thick), (y1 + ins, roof_z(y1 + ins) + lift + thick)]
        a = [m.bm.verts.new((-X, y, z)) for y, z in ring]
        b = [m.bm.verts.new((X, y, z)) for y, z in ring]
        m.bm.faces.new(a).material_index = i
        m.bm.faces.new(b[::-1]).material_index = i
        for k in range(4):
            n = (k + 1) % 4
            m.bm.faces.new((a[k], b[k], b[n], a[n])).material_index = i
    # standing seams on the metal
    x = -HALF + 0.3
    while x < HALF:
        m.beam("roof_metal", (x, y2, roof_z(y2) + 0.145), (x, y1, roof_z(y1) + 0.145), 0.035, 0.035)
        x += 0.61
    m.box("trim_white", (0, y1 - 0.01, roof_z(y1) + 0.04), (2 * (HALF + over), 0.03, 0.17))              # fascia
    # two halters and lead ropes on the front, between the stalls
    for x in (STARTS[1] + 2.7, STARTS[3] + 2.7):
        m.box("metal_dark", (x, -D - 0.07, FL + 1.3), (0.03, 0.06, 0.03))
        m.box("door_dark", (x, -D - 0.075, FL + 0.93), (0.035, 0.02, 0.72))
    return m.finish(), stalls, gates


objs = []
for name, own in (("BarnWingA", False), ("BarnWingB", True)):
    ob, stalls, gates = wing(name, own)
    export([ob], name)
    objs.append(ob)
with open(os.path.join(ART, "..", "Data", "barn_wing.json"), "w") as f:
    json.dump({"floor": FL, "half": HALF, "depth": D, "walk": WALK, "stalls": stalls, "gates": gates}, f, indent=1)

if PREVIEW:
    TEX = {"barn_red": "barn", "trim_white": None}
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, "Barn.fbx"))
    barn = bpy.context.selected_objects[0]
    print("barn", [tuple(round(c, 2) for c in (barn.matrix_world @ Vector(v))) for v in (barn.bound_box[0], barn.bound_box[6])])
    objs[0].matrix_world = Matrix.Translation((-5.6, 0, 0)) @ Matrix.Rotation(-math.pi / 2, 4, 'Z')
    objs[1].matrix_world = Matrix.Translation((-1.0, 19.0, 0))
    gate = None
    bpy.ops.import_scene.fbx(filepath=os.path.join(MODELS, "StallGate.fbx"))
    gate = bpy.context.selected_objects[0]
    base = gate.matrix_world.copy()
    for o in objs:
        for g in gates:
            c = gate.copy(); bpy.context.scene.collection.objects.link(c)
            c.matrix_world = o.matrix_world @ Matrix.Translation((g["x"], g["y"], FL)) @ Matrix.Rotation(-math.pi / 2, 4, 'Z') @ base
    bpy.data.objects.remove(gate)
    COL = {"barn_red": (.28, .035, .025), "trim_white": (.75, .73, .68), "roof_metal": (.22, .23, .24), "porch_wood": (.32, .20, .11), "foundation": (.42, .40, .37),
           "hay": (.62, .47, .17), "metal_dark": (.06, .06, .06), "glass": (.12, .17, .2), "trough_rim": (.25, .26, .27), "trough_water": (.1, .15, .18), "door_dark": (.12, .07, .04)}
    IMG = json.loads(os.environ.get("TEX", "{}"))
    for mt in bpy.data.materials:
        n = mt.name.split(".")[0]
        mt.use_nodes = True
        p = mt.node_tree.nodes.get("Principled BSDF")
        if p is None: continue
        p.inputs["Base Color"].default_value = (*COL.get(n, (.5, .5, .5)), 1); p.inputs["Roughness"].default_value = .8
        if n in IMG:
            t = mt.node_tree.nodes.new("ShaderNodeTexImage"); t.image = bpy.data.images.load(IMG[n]); mt.node_tree.links.new(t.outputs[0], p.inputs["Base Color"])
    bpy.ops.mesh.primitive_plane_add(size=200); g = bpy.context.object
    gm = bpy.data.materials.new("ground"); gm.use_nodes = True; gm.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (.16, .19, .06, 1); g.data.materials.append(gm)
    sun = bpy.data.objects.new("s", bpy.data.lights.new("s", "SUN")); sun.data.energy = 3.5; sun.data.angle = .02; sun.rotation_euler = (math.radians(50), 0, math.radians(-35)); bpy.context.scene.collection.objects.link(sun)
    w = bpy.data.worlds.new("w"); w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (.55, .68, .85, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .9; bpy.context.scene.world = w
    cam = bpy.data.objects.new("c", bpy.data.cameras.new("c")); bpy.context.scene.collection.objects.link(cam); bpy.context.scene.camera = cam
    sc = bpy.context.scene; sc.render.engine = "CYCLES"; sc.cycles.samples = 24; sc.cycles.use_denoising = False; sc.view_settings.view_transform = "Standard"
    sc.render.resolution_x, sc.render.resolution_y = 1100, 700
    for i, (eye, at, lens) in enumerate([((-24, -20, 5), (-5, 0, 2.5), 32), ((-10.1, -13, 2.1), (-9.6, 0, 1.6), 24), ((-15, 5, 4), (0, 17, 1.6), 30), ((-1, 11.8, 2.0), (3, 18, 1.4), 22)]):
        cam.location = eye; cam.data.lens = lens; cam.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat("-Z", "Y").to_euler()
        sc.render.filepath = os.path.join(PREVIEW, f"wing{i}.png"); bpy.ops.render.render(write_still=True)
