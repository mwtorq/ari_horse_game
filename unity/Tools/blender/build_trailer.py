"""Builds the two-horse trailer (backlog B313, design point 15) and exports Trailer/Art/HorseTrailer.fbx.

Run: python3 -I build_trailer.py -- <unity_assets_dir> [--preview out.png]     (bpy wheel, or blender -b --python)
A straight-load, bumper-pull two-horse trailer modeled from scratch at real size: a painted steel body with a
rounded nose and roof, aluminum skirt and roof cap, a tack-room door in the nose, barred drop-down windows at the
horses' heads, a center divider, rubber mats, two upper rear doors and a rear ramp, tandem axles on rubber tires
under fenders, an A-frame tongue with a ball coupler, safety chains and a crank jack.

Coordinates: origin on the ground under the coupler, the trailer runs back along +Y (Blender), which is -Z in Unity:
the hitch is the front. The rear ramp is its own object ("Ramp", pivot on its bottom hinge) so the game can lower it.
Materials carry their own colors; the FBX importer makes URP materials from them.
"""
import bpy, math, os, sys
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:]
PREVIEW = argv[argv.index("--preview") + 1] if "--preview" in argv else None
OUT = os.path.join(argv[0], "Trailer", "Resources", "Trailer")     # loaded from Resources only when the rig is owned
os.makedirs(OUT, exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)

# name: (color, roughness, metallic)
COLORS = {
    "trl_paint": ((0.78, 0.78, 0.76), 0.38, 0.0),     # off-white enamel, a little dusty
    "trl_stripe": ((0.28, 0.06, 0.06), 0.4, 0.0),     # maroon pinstripe
    "trl_alu": ((0.62, 0.63, 0.64), 0.35, 0.85),       # brushed aluminum skirt and cap
    "trl_steel": ((0.09, 0.09, 0.09), 0.55, 0.6),      # black frame, tongue, axles
    "trl_rubber": ((0.016, 0.016, 0.016), 0.9, 0.0),   # tires, mats, seals
    "trl_dark": ((0.006, 0.006, 0.006), 1.0, 0.0),     # the unlit stall interior behind the ramp
    "trl_rim": ((0.55, 0.56, 0.57), 0.3, 0.9),         # galvanized wheels
    "trl_glass": ((0.03, 0.035, 0.04), 0.08, 0.0),     # tinted windows
    "trl_red": ((0.55, 0.03, 0.02), 0.2, 0.0),         # tail lights
    "trl_amber": ((0.8, 0.42, 0.05), 0.2, 0.0),        # marker lights
    "trl_wood": ((0.32, 0.22, 0.13), 0.75, 0.0),       # ramp boards
}


def mat(name):
    m = bpy.data.materials.get(name)
    if m is None:
        m = bpy.data.materials.new(name)
        m.use_nodes = True
        b = m.node_tree.nodes["Principled BSDF"]
        c, rough, metal = COLORS[name]
        b.inputs["Base Color"].default_value = (*c, 1)
        b.inputs["Roughness"].default_value = rough
        b.inputs["Metallic"].default_value = metal
        m.diffuse_color = (*c, 1)
    return m


parts, ramp_parts = [], []
axles = {}


def add(ob, material, smooth=False, bevel=0.0, into=None):
    ob.data.materials.clear()
    ob.data.materials.append(mat(material))
    if bevel > 0:
        md = ob.modifiers.new("bevel", 'BEVEL')
        md.width = bevel
        md.segments = 2
        md.limit_method = 'ANGLE'
        bpy.context.view_layer.objects.active = ob
        bpy.ops.object.modifier_apply(modifier="bevel")
    for p in ob.data.polygons:
        p.use_smooth = smooth
    (into if into is not None else parts).append(ob)
    return ob


def box(material, c, size, bevel=0.0, rot=(0, 0, 0), into=None, smooth=False):
    bpy.ops.mesh.primitive_cube_add(size=1, location=c, rotation=rot)
    ob = bpy.context.active_object
    ob.scale = size
    bpy.ops.object.transform_apply(scale=True)
    return add(ob, material, smooth or bevel > 0.02, bevel, into)


def cyl(material, a, b, r, verts=16, smooth=True, into=None):
    a, b = Vector(a), Vector(b)
    d = b - a
    bpy.ops.mesh.primitive_cylinder_add(vertices=verts, radius=r, depth=d.length, location=(a + b) / 2)
    ob = bpy.context.active_object
    ob.rotation_euler = d.to_track_quat('Z', 'Y').to_euler()
    return add(ob, material, smooth, into=into)


# ---------------------------------------------------------------- body
W, FRONT, BACK = 1.86, 1.55, 5.45          # outer width; body runs from FRONT to BACK along +Y
FLOOR, ROOF = 0.50, 2.62                   # floor top and roof top above the ground
mid = (FRONT + BACK) / 2
L = BACK - FRONT
box("trl_paint", (0, mid + 0.1, (FLOOR + ROOF) / 2 + 0.02), (W, L - 0.2, ROOF - FLOOR - 0.04), bevel=0.09)
# Rounded nose: a half cylinder standing on end, the width of the body.
bpy.ops.mesh.primitive_cylinder_add(vertices=40, radius=W / 2, depth=ROOF - FLOOR - 0.04, location=(0, FRONT + W / 2 * 0.55, (FLOOR + ROOF) / 2 + 0.02))
nose = bpy.context.active_object
nose.scale = (1, 0.55, 1)
bpy.ops.object.transform_apply(scale=True)
add(nose, "trl_paint", smooth=True, bevel=0.06)
# Aluminum skirt along the bottom and the roof cap.
box("trl_alu", (0, mid + 0.1, FLOOR + 0.17), (W + 0.012, L - 0.2, 0.34), bevel=0.02)
bpy.ops.mesh.primitive_cylinder_add(vertices=40, radius=W / 2 + 0.006, depth=0.34, location=(0, FRONT + W / 2 * 0.55, FLOOR + 0.17))
sk = bpy.context.active_object
sk.scale = (1, 0.55, 1)
bpy.ops.object.transform_apply(scale=True)
add(sk, "trl_alu", smooth=True)
box("trl_alu", (0, mid + 0.05, ROOF + 0.015), (W - 0.16, L - 0.3, 0.05), bevel=0.02)
# Pinstripes along both sides.
for s in (-1, 1):
    box("trl_stripe", (s * (W / 2 + 0.004), mid + 0.2, FLOOR + 0.42), (0.01, L - 0.5, 0.045))
    box("trl_stripe", (s * (W / 2 + 0.004), mid + 0.2, FLOOR + 0.5), (0.01, L - 0.5, 0.015))
# Riveted seams where the side sheets meet, every 0.9 m, and a drip rail under the roof edge.
for s in (-1, 1):
    for k in range(1, 5):
        y = FRONT + 0.2 + k * 0.9
        if abs(y - (FRONT + 0.15)) < 0.4:
            continue
        box("trl_alu", (s * (W / 2 + 0.003), y, (FLOOR + ROOF) / 2 + 0.2), (0.008, 0.035, ROOF - FLOOR - 0.75))
    box("trl_alu", (s * (W / 2 + 0.01), mid + 0.1, ROOF - 0.05), (0.025, L - 0.3, 0.03))
# Roof vents.
for y in (FRONT + 1.2, FRONT + 2.6):
    box("trl_alu", (0, y, ROOF + 0.07), (0.5, 0.45, 0.07), bevel=0.02)
# Barred drop-down head windows, two a side, and a small window in the tack door.
for s in (-1, 1):
    for y in (FRONT + 0.75, FRONT + 1.55):
        box("trl_glass", (s * (W / 2 + 0.003), y, 1.86), (0.012, 0.62, 0.42), bevel=0.01)
        box("trl_alu", (s * (W / 2 + 0.006), y, 1.86), (0.014, 0.68, 0.48), bevel=0.01).scale = (1, 1, 1)
        for k in range(5):
            cyl("trl_steel", (s * (W / 2 + 0.03), y - 0.26 + k * 0.13, 1.66), (s * (W / 2 + 0.03), y - 0.26 + k * 0.13, 2.06), 0.008, verts=6)
        cyl("trl_steel", (s * (W / 2 + 0.03), y - 0.3, 2.07), (s * (W / 2 + 0.03), y + 0.3, 2.07), 0.01, verts=6)
# Glass in front of the frame boxes: push the glass a hair outward of the aluminum frame.
for ob in [o for o in parts if o.data.materials[0].name == "trl_glass"]:
    ob.location.x += 0.008 if ob.location.x > 0 else -0.008
# Tack-room door on the left (driver's side; facing the hitch, -Y, left is +X) of the nose, with a handle and a little window.
box("trl_alu", ((W / 2 + 0.006), FRONT + 0.15, 1.35), (0.012, 0.66, 1.5), bevel=0.012)
box("trl_paint", ((W / 2 + 0.012), FRONT + 0.15, 1.35), (0.012, 0.6, 1.44), bevel=0.012)
box("trl_glass", ((W / 2 + 0.02), FRONT + 0.15, 1.82), (0.01, 0.34, 0.24), bevel=0.01)
box("trl_steel", ((W / 2 + 0.03), FRONT + 0.4, 1.3), (0.03, 0.04, 0.14), bevel=0.008)
# Running lights: amber markers at the front corners and down the sides, red at the back.
for s in (-1, 1):
    for y in (FRONT + 0.25, mid, BACK - 0.15):
        box("trl_amber" if y < BACK - 0.5 else "trl_red", (s * (W / 2 + 0.01), y, ROOF - 0.12), (0.02, 0.08, 0.04), bevel=0.008)

# ---------------------------------------------------------------- rear: upper doors, divider, mats, ramp
box("trl_steel", (0, BACK + 0.01, (FLOOR + ROOF) / 2), (0.06, 0.03, ROOF - FLOOR - 0.06))   # center post
for s in (-1, 1):
    box("trl_paint", (s * W / 4, BACK + 0.02, 2.08), (W / 2 - 0.07, 0.035, 0.98), bevel=0.02)
    box("trl_glass", (s * W / 4, BACK + 0.04, 2.18), (W / 2 - 0.3, 0.01, 0.46), bevel=0.01)
    for z in (1.72, 2.44):
        box("trl_steel", (s * (W / 2 - 0.08), BACK + 0.045, z), (0.05, 0.03, 0.09))             # hinges
    box("trl_red", (s * (W / 2 - 0.12), BACK + 0.03, FLOOR + 0.15), (0.16, 0.03, 0.08), bevel=0.01)  # tail light
# Inside: rubber mats on the floor, a padded center divider and hay racks at the front.
box("trl_rubber", (0, mid + 0.2, FLOOR - 0.01), (W - 0.12, L - 0.5, 0.03))
box("trl_alu", (0, mid + 0.7, 1.35), (0.04, L - 1.8, 1.1), bevel=0.01)
box("trl_rubber", (0, mid + 0.7, 1.05), (0.07, L - 1.85, 0.42), bevel=0.02)
for s in (-1, 1):
    box("trl_steel", (s * W / 4, FRONT + 0.25, 1.65), (W / 2 - 0.25, 0.05, 0.03))
# The ramp: boards and rubber on a steel frame, hinged at the bottom of the rear opening. Its pivot is the hinge.
RAMP_H = 1.08
# The rear opening behind the ramp: a dark stall interior with the divider's end, seen when the ramp is down.
box("trl_dark", (0, BACK + 0.012, FLOOR + RAMP_H / 2 + 0.02), (W - 0.1, 0.01, RAMP_H - 0.02))
box("trl_paint", (0, BACK + 0.04, FLOOR + RAMP_H / 2), (W - 0.06, 0.05, RAMP_H), bevel=0.02, into=ramp_parts)
box("trl_rubber", (0, BACK + 0.012, FLOOR + RAMP_H / 2), (W - 0.2, 0.012, RAMP_H - 0.1), into=ramp_parts)
for k in range(6):
    box("trl_steel", (0, BACK + 0.07, FLOOR + 0.1 + k * 0.18), (W - 0.12, 0.012, 0.02), into=ramp_parts)
for s in (-1, 1):
    cyl("trl_steel", (s * (W / 2 - 0.2), BACK + 0.08, FLOOR + 0.05), (s * (W / 2 - 0.2), BACK + 0.08, FLOOR + RAMP_H - 0.1), 0.012, verts=6, into=ramp_parts)

# ---------------------------------------------------------------- running gear
frame_y0, frame_y1 = 0.15, BACK
for s in (-1, 1):
    box("trl_steel", (s * 0.62, (FRONT + frame_y1) / 2, FLOOR - 0.09), (0.08, frame_y1 - FRONT, 0.14))
# A-frame tongue: two rails meeting at the coupler.
for s in (-1, 1):
    cyl("trl_steel", (0, 0.05, 0.5), (s * 0.62, FRONT + 0.4, FLOOR - 0.09), 0.045, verts=8, smooth=False)
box("trl_steel", (0, 0.06, 0.5), (0.11, 0.32, 0.1), bevel=0.015)          # coupler housing
cyl("trl_steel", (0, -0.12, 0.48), (0, 0.02, 0.48), 0.035, verts=12)       # ball socket
cyl("trl_steel", (0, 0.32, 0.55), (0, 0.32, 0.15), 0.035, verts=10)         # crank jack
cyl("trl_steel", (0, 0.32, 0.15), (0, 0.32, 0.03), 0.02, verts=8)
box("trl_steel", (0, 0.32, 0.02), (0.12, 0.12, 0.03))                       # jack foot
cyl("trl_steel", (0, 0.32, 0.6), (0.14, 0.32, 0.64), 0.01, verts=6)         # crank handle
for s in (-1, 1):                                                           # safety chains, a few links each
    for k in range(5):
        cyl("trl_rim", (s * (0.06 + k * 0.012), 0.0 + k * 0.04, 0.42 - k * 0.04 + (k % 2) * 0.02),
            (s * (0.07 + k * 0.012), 0.04 + k * 0.04, 0.40 - k * 0.04), 0.006, verts=6)
box("trl_steel", (0, FRONT - 0.15, 0.62), (0.9, 0.35, 0.12), bevel=0.02)  # stone guard box
AX = (BACK + FRONT) / 2 + 0.25
R = 0.355
for ai, ay in enumerate((AX - 0.42, AX + 0.42)):
    cyl("trl_steel", (-W / 2 + 0.05, ay, R), (W / 2 - 0.05, ay, R), 0.035, verts=10)
    n0 = len(parts)
    for s in (-1, 1):
        x0, x1 = s * (W / 2 - 0.02), s * (W / 2 + 0.2)
        bpy.ops.mesh.primitive_torus_add(major_radius=R - 0.08, minor_radius=0.08, major_segments=36, minor_segments=12,
                                         location=(s * (W / 2 + 0.09), ay, R), rotation=(0, math.pi / 2, 0))
        tire = bpy.context.active_object
        tire.scale = (1, 1, 1.4)
        bpy.ops.object.transform_apply(scale=True, rotation=False)
        add(tire, "trl_rubber", smooth=True)
        cyl("trl_rim", (x0 + s * 0.03, ay, R), (x1 - s * 0.03, ay, R), R - 0.13, verts=24)
        cyl("trl_steel", (x1 - s * 0.02, ay, R), (x1 + s * 0.005, ay, R), 0.05, verts=10)      # hub cap
        for k in range(5):                                                                     # lug nuts, so the wheels read as turning
            a = k * 2 * math.pi / 5
            cyl("trl_steel", (x1 - s * 0.01, ay + math.cos(a) * 0.09, R + math.sin(a) * 0.09), (x1 + s * 0.012, ay + math.cos(a) * 0.09, R + math.sin(a) * 0.09), 0.012, verts=6)
    axles["Axle%d" % ai] = (parts[n0:], ay)
    del parts[n0:]
for s in (-1, 1):                                                           # fenders over the pair of wheels
    box("trl_alu", (s * (W / 2 + 0.1), AX, 2 * R + 0.06), (0.26, 1.75, 0.02), bevel=0.008)
    for ey in (AX - 0.9, AX + 0.9):
        box("trl_alu", (s * (W / 2 + 0.1), ey, 2 * R - 0.08), (0.26, 0.02, 0.3), bevel=0.006)

# ---------------------------------------------------------------- join and export


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.object.join()
    ob = bpy.context.view_layer.objects.active
    ob.name = name
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    return ob


body = join(parts, "HorseTrailer")
ramp = join(ramp_parts, "Ramp")
# Ramp pivot on its hinge, then parent it to the body.
bpy.context.scene.cursor.location = (0, BACK + 0.04, FLOOR)
bpy.ops.object.select_all(action='DESELECT')
ramp.select_set(True)
bpy.context.view_layer.objects.active = ramp
bpy.ops.object.origin_set(type='ORIGIN_CURSOR')
ramp.parent = body
# Each axle's wheels are their own object, pivot on the axle, so the game can turn them as the trailer rolls.
axle_obs = []
for name, (objs, ay) in axles.items():
    a = join(objs, name)
    bpy.context.scene.cursor.location = (0, ay, R)
    bpy.ops.object.select_all(action='DESELECT')
    a.select_set(True)
    bpy.context.view_layer.objects.active = a
    bpy.ops.object.origin_set(type='ORIGIN_CURSOR')
    a.parent = body
    axle_obs.append(a)
tris = sum(len(p.vertices) - 2 for o in [body, ramp] + axle_obs for p in o.data.polygons)
print("RESULT HorseTrailer tris", tris)

if PREVIEW is None:
    bpy.ops.object.select_all(action='DESELECT')
    for o in [body, ramp] + axle_obs:
        o.select_set(True)
    bpy.ops.export_scene.fbx(filepath=os.path.join(OUT, "HorseTrailer.fbx"), use_selection=True,
                             apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True, object_types={'MESH'},
                             mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
else:
    # Blender preview: matte dry ground, sun and sky, three-quarter view from the rear left, ramp down.
    ramp.rotation_euler = (-(math.pi / 2 + math.asin(FLOOR / RAMP_H)), 0, 0)   # tip on the ground
    bpy.ops.mesh.primitive_plane_add(size=60, location=(0, 3, 0))
    g = bpy.context.active_object
    gm = bpy.data.materials.new("ground"); gm.use_nodes = True
    gb = gm.node_tree.nodes["Principled BSDF"]
    gb.inputs["Base Color"].default_value = (0.25, 0.22, 0.15, 1); gb.inputs["Roughness"].default_value = 0.95
    g.data.materials.append(gm)
    world = bpy.data.worlds.new("w"); bpy.context.scene.world = world
    world.use_nodes = True
    sky = world.node_tree.nodes.new("ShaderNodeTexSky")
    world.node_tree.links.new(sky.outputs[0], world.node_tree.nodes["Background"].inputs[0])
    world.node_tree.nodes["Background"].inputs[1].default_value = 0.35
    bpy.ops.object.light_add(type='SUN', rotation=(math.radians(50), math.radians(10), math.radians(-35)))
    bpy.context.active_object.data.energy = 3.2
    bpy.context.active_object.data.angle = math.radians(2)
    bpy.ops.object.camera_add(location=(-6.2, 10.8, 2.1))
    cam = bpy.context.active_object
    d = Vector((0, 2.9, 1.1)) - cam.location
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    cam.data.lens = 32
    sc = bpy.context.scene
    sc.camera = cam
    sc.render.engine = 'CYCLES'
    sc.cycles.samples = 64
    sc.cycles.device = 'CPU'
    sc.render.resolution_x, sc.render.resolution_y = 1600, 900
    sc.view_settings.view_transform = 'AgX' if 'AgX' in [i.identifier for i in sc.view_settings.bl_rna.properties['view_transform'].enum_items] else 'Filmic'
    sc.render.filepath = PREVIEW
    bpy.ops.render.render(write_still=True)
    # Second view: front three-quarter from the right, showing the tongue, nose and tack door side.
    cam.location = (5.8, -4.6, 1.9)
    d = Vector((0, 2.4, 1.0)) - cam.location
    cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    sc.render.filepath = PREVIEW.replace(".png", "-front.png")
    bpy.ops.render.render(write_still=True)
