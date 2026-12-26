"""The horses on the riders' tee and sweater (backlog B1640), taken from the game's own paint horse
("Horse" by henrysteve973, CC BY 4.0, credited in unity/THIRD_PARTY_NOTICES.md), so they have a real horse's build.

  python -I make_horse_prints.py <unity/Assets>        (needs the bpy module)

The tee gets a leaping horse as a two-ink screen print, the sweater a horse's head knitted into the cloth.
Writes People/Art/Textures/Print_RearingHorse_col.png and Print_HorseHead_col.png (alpha-clipped decals).
"""
import os, sys, tempfile
import bpy
import numpy as np
from PIL import Image, ImageFilter

ASSETS = sys.argv[1]
OUT = os.path.join(ASSETS, 'People', 'Art', 'Textures')
CLIP = 'PaintHorse|PaintHorse|'


def scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=os.path.join(ASSETS, 'Ranch', 'Art', 'Models', 'PaintHorse.fbx'))
    sc = bpy.context.scene
    for o in [o for o in bpy.data.objects if o.type == 'MESH']:
        name = o.material_slots[0].name
        o.hide_render = 'tack' in name
        m = bpy.data.materials.new(name + '_clay'); m.use_nodes = True
        b = m.node_tree.nodes['Principled BSDF']
        b.inputs['Roughness'].default_value = 0.7
        b.inputs['Base Color'].default_value = (0.5, 0.5, 0.5, 1)
        if name == 'horse_hair':
            i = m.node_tree.nodes.new('ShaderNodeTexImage')
            i.image = bpy.data.images.load(os.path.join(ASSETS, 'Ranch', 'Art', 'Textures', 'horse_hair_cut.png'))
            m.node_tree.links.new(i.outputs[1], b.inputs['Alpha'])
            b.inputs['Base Color'].default_value = (0.02, 0.02, 0.02, 1)
        if name == 'horse_eye': b.inputs['Base Color'].default_value = (0, 0, 0, 1)
        o.material_slots[0].material = m
    sc.render.engine = 'CYCLES'; sc.cycles.samples = 24
    sc.render.film_transparent = True; sc.view_settings.view_transform = 'Standard'
    w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
    w.node_tree.nodes['Background'].inputs[1].default_value = 0.22
    sun = bpy.data.objects.new('sun', bpy.data.lights.new('sun', 'SUN')); sc.collection.objects.link(sun)
    sun.data.energy = 3; sun.rotation_euler = (0.55, 0, 1.2)
    cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam)
    cam.data.type = 'ORTHO'; cam.rotation_euler = (np.pi / 2, 0, np.pi / 2); sc.camera = cam
    return sc, cam


def shot(sc, cam, clip, frame, width, y, z, size):
    """The horse from its left side: brightness and coverage."""
    rig = bpy.data.objects['PaintHorse']
    rig.animation_data_create()
    act = bpy.data.actions[CLIP + clip]
    rig.animation_data.action = act
    if getattr(act, 'slots', None): rig.animation_data.action_slot = act.slots[0]
    sc.frame_set(frame)
    cam.data.ortho_scale = width; cam.location = (6, y, z)
    sc.render.resolution_x = sc.render.resolution_y = size
    sc.render.filepath = os.path.join(tempfile.mkdtemp(), 'horse.png')
    bpy.ops.render.render(write_still=True)
    return Image.open(sc.render.filepath).convert('RGBA')


sc, cam = scene()

# the tee: dark brown ink, with a lighter one where the light falls
im = shot(sc, cam, 'Gallop', 13, 3.0, 0.12, 1.12, 1024).rotate(-16, Image.BICUBIC)
box = im.getchannel('A').getbbox()
im = im.crop(box)
s = 980 / max(im.size)
im = im.resize((round(im.width * s), round(im.height * s)), Image.LANCZOS)
full = Image.new('RGBA', (1024, 1024)); full.paste(im, ((1024 - im.width) // 2, (1024 - im.height) // 2))
lum = np.asarray(full.convert('L').filter(ImageFilter.GaussianBlur(3)), np.float32) / 255
cover = np.asarray(full.getchannel('A').filter(ImageFilter.GaussianBlur(1.2)), np.float32) / 255
light = np.clip((lum - 0.58) / 0.03, 0, 1)[..., None]
ink = np.array([62, 38, 22]) * (1 - light) + np.array([150, 98, 58]) * light
out = np.dstack([ink, cover * 255]).astype(np.uint8)
Image.fromarray(out, 'RGBA').resize((512, 512), Image.LANCZOS).save(os.path.join(OUT, 'Print_RearingHorse_col.png'))

# the sweater: a cream head and neck, one knitted stitch at a time, with the deep shade left as the sweater's wool
STITCHES, ROWS, SIZE = 60, 74, 512
sc.world.node_tree.nodes['Background'].inputs[1].default_value = 0.8      # soft light: only the mane, eye and mouth stay dark
head = np.asarray(shot(sc, cam, 'Idle', 1, 0.98, -1.04, 1.68, 1024), np.float32) / 255
y, x = np.mgrid[0:1024, 0:1024] / 1023
bust = np.hypot(x - 0.42, y - 0.4) < 0.46          # the neck ends in a rounded edge, like a badge
head = head * bust[..., None]


def stitches(a):
    return np.asarray(Image.fromarray(a.astype(np.float32)).resize((STITCHES, ROWS), Image.BOX))


cover = stitches(head[..., 3])
lum = stitches(head[..., :3].mean(-1)) / np.maximum(cover, 0.01)
pale = (lum > 0.4) & (np.arange(STITCHES) < 0.5 * STITCHES)          # the face; mane and neck are dark
wool = np.where(pale[..., None], [232, 220, 192], [92, 60, 38])
iy = np.minimum((np.arange(SIZE) * ROWS / SIZE).astype(int), ROWS - 1); ix = np.minimum((np.arange(SIZE) * STITCHES / SIZE).astype(int), STITCHES - 1)
v, u = np.meshgrid(np.arange(SIZE) * ROWS / SIZE % 1, np.arange(SIZE) * STITCHES / SIZE % 1, indexing='ij')
leg = np.abs(u - 0.5) * 2                                        # each stitch is a V: two slanting legs of yarn
yarn = 0.74 + 0.26 * np.sin(np.pi * np.clip(leg, 0.04, 0.96)) * (0.6 + 0.4 * np.sin(np.pi * ((v + 0.55 * leg) % 1)))
out = np.dstack([wool[iy][:, ix] * yarn[..., None], (cover > 0.5)[iy][:, ix] * 255]).astype(np.uint8)
Image.fromarray(out, 'RGBA').save(os.path.join(OUT, 'Print_HorseHead_col.png'))
print('RESULT horse prints')
