"""A New York rooftop water tower (wooden stave tank on a steel stand), rendered on a transparent background
for compositing onto the roofs of the opening's city view (B589 follow-up; see composite_city.py).

  python3 -I render_water_tower.py -- <out.png> [yaw_deg=20] [seed=1]

Needs bpy (pip bpy 5.3). Built from primitives only (no outside assets).
"""
import sys, math, random
import bpy

argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
out = argv[0]
yaw = math.radians(float(argv[1]) if len(argv) > 1 else 20.0)
random.seed(int(argv[2]) if len(argv) > 2 else 1)

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene

def mat(name, col, rough=0.8, metal=0.0):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*col, 1)
    b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    return m

wood = [mat(f"wood{i}", (0.17 + 0.04 * i, 0.14 + 0.03 * i, 0.11 + 0.02 * i), 0.9) for i in range(4)]
steel = mat('steel', (0.08, 0.075, 0.07), 0.6, 0.6)
roofm = mat('roof', (0.12, 0.11, 0.10), 0.7, 0.3)

def add(obj, m):
    obj.data.materials.append(m)
    return obj

R, TH, LEG = 2.0, 3.6, 2.6            # tank radius, tank height, stand height (m)
# Tank staves.
n = 44
for i in range(n):
    a = 2 * math.pi * i / n
    bpy.ops.mesh.primitive_cube_add(size=1, location=(R * math.cos(a), R * math.sin(a), LEG + TH / 2))
    o = bpy.context.object
    o.scale = (0.07, 2 * math.pi * R / n * 1.03, TH)      # cube size 1: scale is the full size
    o.rotation_euler = (0, 0, a)
    add(o, random.choice(wood))
# Steel hoops.
for k in range(6):
    z = LEG + 0.25 + k * (TH - 0.5) / 5
    bpy.ops.mesh.primitive_torus_add(major_radius=R + 0.07, minor_radius=0.03, location=(0, 0, z))
    add(bpy.context.object, steel)
# Conical roof with a little finial.
bpy.ops.mesh.primitive_cone_add(vertices=48, radius1=R + 0.18, depth=1.3, location=(0, 0, LEG + TH + 0.65))
add(bpy.context.object, roofm)
bpy.ops.mesh.primitive_cylinder_add(radius=0.07, depth=0.5, location=(0, 0, LEG + TH + 1.45))
add(bpy.context.object, steel)
# Platform and legs with cross braces.
bpy.ops.mesh.primitive_cylinder_add(vertices=48, radius=R + 0.35, depth=0.14, location=(0, 0, LEG))
add(bpy.context.object, steel)
legs = [(R * 0.75 * math.cos(a), R * 0.75 * math.sin(a)) for a in [math.pi / 4 + k * math.pi / 2 for k in range(4)]]
for (x, y) in legs:
    bpy.ops.mesh.primitive_cube_add(size=1, location=(x, y, LEG / 2)); o = bpy.context.object
    o.scale = (0.16, 0.16, LEG); add(o, steel)
for i in range(4):
    (x0, y0), (x1, y1) = legs[i], legs[(i + 1) % 4]
    for z0, z1 in [(0.2, LEG - 0.2), (LEG - 0.2, 0.2)]:
        p0 = (x0, y0, z0); p1 = (x1, y1, z1)
        mid = [(p0[j] + p1[j]) / 2 for j in range(3)]
        d = [p1[j] - p0[j] for j in range(3)]
        L = math.sqrt(sum(c * c for c in d))
        bpy.ops.mesh.primitive_cylinder_add(radius=0.04, depth=L, location=mid); o = bpy.context.object
        o.rotation_euler = (0, math.acos(d[2] / L), math.atan2(d[1], d[0])); add(o, steel)
# Ladder up one side.
bpy.ops.mesh.primitive_cube_add(size=1, location=(R + 0.15, 0.25, LEG + TH / 2)); o = bpy.context.object
o.scale = (0.04, 0.04, TH + 0.6); add(o, steel)
bpy.ops.mesh.primitive_cube_add(size=1, location=(R + 0.15, -0.25, LEG + TH / 2)); o = bpy.context.object
o.scale = (0.04, 0.04, TH + 0.6); add(o, steel)

# Dusk light: warm low key from one side, cool sky.
bpy.ops.object.light_add(type='SUN', rotation=(math.radians(78), 0, math.radians(-60)))
bpy.context.object.data.energy = 2.2; bpy.context.object.data.color = (1.0, 0.62, 0.42)
bpy.context.object.data.angle = math.radians(8)
w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
w.node_tree.nodes['Background'].inputs['Color'].default_value = (0.36, 0.36, 0.46, 1)
w.node_tree.nodes['Background'].inputs['Strength'].default_value = 0.55

# Camera: a long lens from a little above, as the city view looks across at the roofs.
cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
cam.data.type = 'ORTHO'; cam.data.ortho_scale = 9.6
dist, pitch = 60.0, math.radians(6)
cam.location = (dist * math.cos(pitch) * math.sin(yaw), -dist * math.cos(pitch) * math.cos(yaw), 3.9 + dist * math.sin(pitch))
cam.rotation_euler = (math.radians(90) - pitch, 0, yaw)
sc.render.engine = 'CYCLES'; sc.cycles.samples = 48; sc.cycles.device = 'CPU'
sc.render.film_transparent = True
sc.render.resolution_x, sc.render.resolution_y = 400, 400
sc.view_settings.view_transform = 'Standard'
sc.render.filepath = out
bpy.ops.render.render(write_still=True)
print('rendered', out)
