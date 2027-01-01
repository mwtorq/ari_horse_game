"""Bakes a horse model's own shape into its coat's layout (B1984: form for black coats, see black_coat_form.py).
Needs Blender's Python with Cycles (pip bpy works).

    python3 Tools/blender/bake_coat_shape.py Assets/Ranch/Art/Models/PaintHorse.fbx Tools/blender/data/paint_coat 512

Writes, for the standing pose with the ground under the hooves:
  <out>_up.png      how far each texel faces the sky (0 the ground, 128 sideways, 255 the sky), from smooth normals
  <out>_height.png  how high on the horse it is (0 where the coat has no texel, 1 at the hooves to 255 at the ears)
  <out>_ao.png      the hollows where little sky reaches (255 open, 0 closed in): belly, between the legs, elbow, jaw
  <out>_curve.png   the rounding of the muscles (128 flat, lighter on bulges, darker in creases)
All four come from the same bake, so they agree across every seam of the layout.
"""
import sys
import bpy
from mathutils import Vector

fbx, out, N = sys.argv[-3], sys.argv[-2], int(sys.argv[-1])


def load():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=fbx)
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    s.cycles.use_denoising = False
    coat = None
    for o in s.objects:
        if o.type != "MESH":
            continue
        names = [sl.material.name.lower() if sl.material else "" for sl in o.material_slots]
        if any("coat" in n for n in names):
            coat = o
        else:                                   # tack, shoes, mane and tail cast no shade on the bare coat
            o.hide_render = True
            o.hide_set(True)
    return s, coat


def bake(coat, kind, img, path):
    bpy.ops.object.select_all(action="DESELECT")
    coat.select_set(True)
    bpy.context.view_layer.objects.active = coat
    bpy.ops.object.bake(type=kind, margin=8)
    img.filepath_raw = path
    img.file_format = "PNG"
    img.save()
    print("RESULT", path)


def emit(name, build, samples=4):
    """Bakes a value computed from the surface itself (build wires it into an emission shader)."""
    s, coat = load()
    s.cycles.samples = samples
    img = bpy.data.images.new(name, N, N, alpha=False)
    img.colorspace_settings.name = "Non-Color"
    for sl in coat.material_slots:
        sl.material.use_nodes = True
        nt = sl.material.node_tree
        nt.nodes.clear()
        e = nt.nodes.new("ShaderNodeEmission")
        o_ = nt.nodes.new("ShaderNodeOutputMaterial")
        nt.links.new(build(nt, coat), e.inputs["Color"])
        nt.links.new(e.outputs[0], o_.inputs[0])
        t = nt.nodes.new("ShaderNodeTexImage")
        t.image = img
        nt.nodes.active = t
    bake(coat, "EMIT", img, out + "_" + name + ".png")


def axis_z(nt, socket, scale, offset):
    """z of a vector socket, times scale plus offset, clamped to 0..1."""
    sep = nt.nodes.new("ShaderNodeSeparateXYZ")
    nt.links.new(socket, sep.inputs[0])
    m = nt.nodes.new("ShaderNodeMath")
    m.operation = "MULTIPLY_ADD"
    m.inputs[1].default_value = scale
    m.inputs[2].default_value = offset
    m.use_clamp = True
    nt.links.new(sep.outputs["Z"], m.inputs[0])
    return m.outputs[0]


def up(nt, coat):
    g = nt.nodes.new("ShaderNodeNewGeometry")
    return axis_z(nt, g.outputs["Normal"], 0.5, 0.5)


def height(nt, coat):
    zs = [(coat.matrix_world @ v.co).z for v in coat.data.vertices]
    z0, z1 = min(zs), max(zs)
    g = nt.nodes.new("ShaderNodeNewGeometry")
    k = (254.0 / 255.0) / (z1 - z0)
    return axis_z(nt, g.outputs["Position"], k, 1.0 / 255.0 - z0 * k)


def curve(nt, coat):
    g = nt.nodes.new("ShaderNodeNewGeometry")
    m = nt.nodes.new("ShaderNodeMath")
    m.operation = "MULTIPLY_ADD"                 # (pointiness - 0.5) * 8 + 0.5
    m.inputs[1].default_value = 8.0
    m.inputs[2].default_value = -3.5
    m.use_clamp = True
    nt.links.new(g.outputs["Pointiness"], m.inputs[0])
    return m.outputs[0]


emit("up", up)
emit("height", height)
emit("curve", curve)

# hollows
s, coat = load()
s.cycles.samples = 48
img = bpy.data.images.new("ao", N, N, alpha=False)
for sl in coat.material_slots:
    sl.material.use_nodes = True
    nt = sl.material.node_tree
    t = nt.nodes.new("ShaderNodeTexImage")
    t.image = img
    nt.nodes.active = t
z0 = min((coat.matrix_world @ Vector(c)).z for c in coat.bound_box)
bpy.ops.mesh.primitive_plane_add(size=30, location=(0, 0, z0))
bake(coat, "AO", img, out + "_ao.png")
