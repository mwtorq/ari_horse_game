"""City view outside the apartment window: a perspective crop of a CC0 Poly Haven HDRI (sunset_jhbcentral).
Run: python3 -I make_backplate.py -- <hdri_tonemapped.jpg> <out.jpg>
Blender renders a camera inside the panorama looking at the skyline, slightly down (we're on a high floor)."""
import bpy, sys, math
a = sys.argv[sys.argv.index('--') + 1:]
src, out = a[0], a[1]
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
nt = w.node_tree
env = nt.nodes.new('ShaderNodeTexEnvironment'); env.image = bpy.data.images.load(src)
env.image.colorspace_settings.name = 'sRGB'
mapping = nt.nodes.new('ShaderNodeMapping'); coord = nt.nodes.new('ShaderNodeTexCoord')
nt.links.new(coord.outputs['Generated'], mapping.inputs['Vector'])
nt.links.new(mapping.outputs['Vector'], env.inputs['Vector'])
nt.links.new(env.outputs['Color'], nt.nodes['Background'].inputs['Color'])
cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
cam.data.lens_unit = 'FOV'; cam.data.angle = math.radians(74)
# Panorama centre column (u=0.5) is -Y in Blender's equirect mapping; the skyline tower sits near u=0.33.
yaw = float(a[2]) if len(a) > 2 else 36.0
cam.rotation_euler = (math.radians(float(a[3]) if len(a) > 3 else 94), 0, math.radians(yaw))
sc.render.engine = 'CYCLES'; sc.cycles.samples = 4
sc.view_settings.view_transform = 'Standard'
sc.render.resolution_x = 3072; sc.render.resolution_y = 1536
sc.render.image_settings.file_format = 'JPEG'; sc.render.image_settings.quality = 92
sc.render.filepath = out
bpy.ops.render.render(write_still=True)
