"""What shows through the city bus's windows: the real inside (Bus_Inside.fbx) with its riders in their seats, and the route sign.

    python3 -I unity/Tools/city/build_bus_windows.py        (Blender's bpy module; about 2 minutes)

Writes unity/Assets/CityLife/Art/Bus_Windows.jpg (the lit inside, for the night) and Bus_Windows_Day.jpg (the same glass by day,
tinted and mirroring the street). Run build_bus_inside.py first; the panes are laid out by build_bus_outside.py, whose side_uv and
end_uv use the same rows. The riders are the game's own people in the poses they ride in (bus_riders.py, B2184).
"""
import json
import math
import os
import sys
import bpy
import numpy as np
from mathutils import Vector
from PIL import Image, ImageDraw, ImageFilter, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.environ.get('BUS_OUT') or os.path.normpath(HERE + '/../../Assets/CityLife')
ASSETS = os.path.normpath(HERE + '/../../Assets')
# Two rows for the sides (seen from the curb side, then from the street side), then the windshield, the back window and the
# route sign. Each side row shows y 0.4 to 3.0 over the whole length.
ATW, ATH, ROW, LOW = 2048, 1024, 384, 256
SIGN = (1024, 768, 1024, 128)
# The windshield and the back window (B2345): place on the sheet, and the glass itself (middle height, width, height). Seen from
# 9 m off with real depth, so the riders get smaller toward the far end and the lit ceiling shows over them. They were flat views,
# at night a row of cut-out people on black. end_uv in build_bus_outside.py has the same numbers.
ENDS = {'front': ((0, 2 * ROW, 460, 250), (2.08, 2.1, 1.14)), 'back': ((468, 2 * ROW, 548, 231), (2.3, 1.9, 0.8))}
MARGIN, AWAY = 4, 9.0                                                   # pixels round the glass, and the eye's distance
U = lambda x, y, z: Vector((-x, -z, y))                                 # Unity's axes to Blender's

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
bpy.ops.import_scene.fbx(filepath=f'{OUT}/Art/Bus_Inside.fbx', use_custom_normals=False)
for name, f in (('Bus_Inside', 'Bus_Inside_col.jpg'), ('Bus_Signs', 'bus_signs.png')):
    m = bpy.data.materials[name]; m.use_nodes = True; t = m.node_tree; t.nodes.clear()
    e, i, o = t.nodes.new('ShaderNodeEmission'), t.nodes.new('ShaderNodeTexImage'), t.nodes.new('ShaderNodeOutputMaterial')
    i.image = bpy.data.images.load(f'{OUT}/Art/{f}')
    t.links.new(i.outputs[0], e.inputs[0]); t.links.new(e.outputs[0], o.inputs[0])
w = bpy.data.worlds.new('night'); sc.world = w; w.use_nodes = True
w.node_tree.nodes['Background'].inputs[0].default_value = (0.012, 0.014, 0.02, 1)
for z in (4.6, 2.2, -0.2, -2.6, -5.0):                                  # the ceiling lamps light the riders; the bus itself keeps its baked light
    l = bpy.data.objects.new('lamp', bpy.data.lights.new('lamp', 'AREA')); l.data.energy = 30; l.data.size = 1.0; l.location = U(0, 2.85, z); sc.collection.objects.link(l)
for x in (-6, 6):                                                       # and the street, through the windows
    l = bpy.data.objects.new('street', bpy.data.lights.new('street', 'SUN')); l.data.energy = 1.0; l.data.angle = 1.0; l.rotation_euler = U(-x, -2.5, 0).to_track_quat('-Z', 'Y').to_euler(); l.data.use_shadow = False; sc.collection.objects.link(l)
sc.render.engine = 'CYCLES'; sc.cycles.samples = 24; sc.cycles.max_bounces = 1; sc.cycles.use_denoising = False
sc.view_settings.view_transform = 'Standard'
cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
cam.data.type = 'ORTHO'


def look(name, at, toward, wide, high, px, py, near):
    """A flat view from at (Unity axes) looking along toward, wide by high meters; near is how far in front of it the view starts."""
    d = U(*toward).normalized()
    cam.location = U(*at); cam.rotation_euler = d.to_track_quat('-Z', 'Y').to_euler()
    cam.data.ortho_scale = max(wide, high); cam.data.clip_start = near; cam.data.clip_end = near + 14
    sc.render.resolution_x, sc.render.resolution_y = px, py
    sc.render.filepath = f'/tmp/bo/{name}.png'; bpy.ops.render.render(write_still=True)
    return Image.open(sc.render.filepath).convert('RGB')


def through(name, sd):
    """What an eye AWAY meters off sees through an end window; the picture's edges are the glass's."""
    (_, _, px, py), (mid, wide, high) = ENDS[name]
    wide *= px / (px - 2 * MARGIN); high *= py / (py - 2 * MARGIN)
    c = cam.data; c.type = 'PERSP'; c.sensor_fit = 'HORIZONTAL'; c.sensor_width = wide; c.lens = AWAY
    eye = 1.7
    c.shift_x = 0; c.shift_y = (mid - eye) / wide
    cam.location = U(0, eye, sd * (6 + AWAY)); cam.rotation_euler = U(0, 0, -sd).to_track_quat('-Z', 'Y').to_euler()
    c.clip_start = AWAY + 0.14; c.clip_end = AWAY + 14
    sc.render.resolution_x, sc.render.resolution_y = 3 * px, 3 * py        # and made smaller, which takes the grain out of the cloth
    sc.render.pixel_aspect_x, sc.render.pixel_aspect_y = aspect(wide / px, high / py)
    sc.render.filepath = f'/tmp/bo/{name}.png'; bpy.ops.render.render(write_still=True)
    return Image.open(sc.render.filepath).convert('RGB').resize((px, py), Image.LANCZOS)


def aspect(x, y):
    return (1.0, y / x) if y >= x else (x / y, 1.0)


os.makedirs('/tmp/bo', exist_ok=True)
sys.path.insert(0, HERE)
import bus_riders                                                       # noqa: E402
bus_riders.board(ASSETS, json.load(open(OUT + '/Data/bus_seats.json')))
MID = 1.7                                                               # the middle of y 0.4 to 3.0
curb = look('curb', (3, MID, 0), (-1, 0, 0), 12, 2.6, ATW, ROW, 3 - 1.17)
far = look('far', (-3, MID, 0), (1, 0, 0), 12, 2.6, ATW, ROW, 3 - 1.17).transpose(Image.FLIP_LEFT_RIGHT)
front, back = through('front', 1), through('back', -1)

at = Image.new('RGB', (ATW, ATH), (10, 10, 12))
at.paste(curb, (0, 0)); at.paste(far, (0, ROW)); at.paste(front, ENDS['front'][0][:2]); at.paste(back, ENDS['back'][0][:2])
d = ImageDraw.Draw(at)
# The route sign: amber dots on black.
sx, sy, sw, sh = SIGN
d.rectangle((sx, sy, sx + sw, sy + sh), fill=(10, 9, 8))
led = Image.new('L', (256, 32), 0)
ImageDraw.Draw(led).text((128, 16), '12  City Loop', font=ImageFont.truetype(f'{ASSETS}/Fonts/Resources/GameFont/Signika-Bold.ttf', 27), fill=255, anchor='mm')
for j in range(32):
    for i in range(256):
        on = led.getpixel((i, j)) > 110
        d.ellipse((sx + i * 4, sy + j * 4, sx + i * 4 + 2.6, sy + j * 4 + 2.6), fill=(255, 170, 44) if on else (40, 28, 14))
at.save(OUT + '/Art/Bus_Windows.jpg', quality=92, subsampling=0)
# By day the glass is tinted and mirrors the street: the sky high in each pane, the dark fronts of buildings lower down, and
# the inside only faintly behind them.
rng = np.random.default_rng(12)
day = np.asarray(at, np.float32) * 0.3
rows = [(0, ROW), (ROW, ROW), (2 * ROW, LOW)]
for y0, hh in rows:
    t = np.clip((np.arange(hh) / hh - 0.05) / 0.5, 0, 1)[:, None, None]
    sky = np.array((112, 134, 160), np.float32) * (1 - t) + np.array((34, 38, 46), np.float32) * t
    blocks = np.zeros((hh, ATW), np.float32)
    x = 0
    while x < ATW:
        wide, tall = int(rng.integers(60, 220)), float(rng.uniform(0.18, 0.5))
        blocks[int(hh * tall):, x:x + wide] = float(rng.uniform(0.25, 0.6))
        x += wide
    blocks = np.asarray(Image.fromarray((blocks * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(5)), np.float32) / 255
    day[y0:y0 + hh] += sky * (1 - 0.55 * blocks[..., None]) * 0.8
sx, sy, sw, sh = SIGN
day[sy:sy + sh, sx:sx + sw] = np.asarray(at, np.float32)[sy:sy + sh, sx:sx + sw]
Image.fromarray(np.clip(day, 0, 255).astype(np.uint8)).save(OUT + '/Art/Bus_Windows_Day.jpg', quality=92, subsampling=0)
print('RESULT windows', at.size)
