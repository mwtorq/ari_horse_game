"""The city's walkers as seen from far off (B2196): each body in eight steps of a walk, from five sides.

    python3 -I unity/Tools/city/bake_far_walkers.py [first last]        (Blender's bpy module; some minutes)

Run it from unity/ when a body changes. With two numbers it only renders those rows (to run parts side by side); without any it
renders what is missing in /tmp/far_walkers and puts the sheet together. The bodies are the sidewalk crowd's own
(CityLifeBuild.Bodies), posed by bus_riders.Body. One row a body: for each side (front, half front, side, half back, back) the eight
steps. CityLifeBuild.FarWalkers lays the cards along the sidewalks and the shader CityLife/FarWalkers moves them.
Writes Assets/CityLife/Art/Far_Walkers.png.
"""
import math
import os
import re
import sys
import bpy
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image
from scipy import ndimage
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from bus_riders import Body

W, H, STEPS, VIEWS, TALL = 25, 40, 8, (0, 45, 90, 135, 180), 2.0           # pixels of a picture, and its height in meters (the shader has the same)
ROWS, WORK, BIG = 25, '/tmp/far_walkers', 4
src = open('Assets/CityLife/Editor/CityLifeBuild.cs', encoding='utf8').read()
names = re.findall(r'"(\w+)"', re.search(r'string\[\] Bodies = \{(.*?)\};', src, re.S).group(1)); bodies = list(dict.fromkeys(names))[:ROWS]
os.makedirs(WORK, exist_ok=True)


def walk(b, k):
    """Step k of 8: feet on the ground half the time, arms against the legs."""
    up, f, r = Vector((0, 0, 1)), Vector((0, -1, 0)), Vector((-1, 0, 0))                # the body looks along -y; its right side is at -x
    size = b.tall / 1.75
    for left in (True, False):
        sd, q = (-1, 'L ') if left else (1, 'R '); p = (k / STEPS + (0 if left else .5)) % 1
        if p < .55: x, z = .34 - .68 * p / .55, 0
        else: g = (p - .55) / .45; x, z = -.34 + .68 * (g * g * (3 - 2 * g)), .13 * math.sin(g * math.pi)
        hip = b.hip; to = Vector((hip.x, hip.y, 0)) + f * (x * size) + r * (sd * .085 * size) + up * (b.ankle + z * size + (.05 * size if x < -.22 else 0))
        b.ik(q + 'Thigh', q + 'Calf', q + 'Foot', to, f)
        s = b.pos(q + 'UpperArm'); a = math.radians(-26 * x / .34)
        b.ik(q + 'UpperArm', q + 'Forearm', q + 'Hand', s + (f * math.sin(a) - up * math.cos(a)) * (.50 * size) + r * (sd * .07 * size) + f * .03, -f + r * (sd * .3))


def render(row):
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    sc.render.engine = 'CYCLES'; sc.cycles.samples = 6; sc.cycles.use_denoising = False; sc.cycles.max_bounces = 2; sc.cycles.transparent_max_bounces = 16; sc.render.film_transparent = True; sc.render.threads_mode = 'FIXED'; sc.render.threads = 2
    sc.view_settings.view_transform = 'Standard'; sc.render.resolution_x, sc.render.resolution_y = W * BIG, H * BIG; sc.render.image_settings.color_mode = 'RGBA'
    w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True; w.node_tree.nodes['Background'].inputs[0].default_value = (1, 1, 1, 1); w.node_tree.nodes['Background'].inputs[1].default_value = .55
    s = bpy.data.objects.new('s', bpy.data.lights.new('s', 'SUN')); s.data.energy = 1.7; s.data.angle = .6; s.rotation_euler = (.25, .15, 0); sc.collection.objects.link(s)
    c = bpy.data.objects.new('c', bpy.data.cameras.new('c')); sc.collection.objects.link(c); sc.camera = c; c.data.type = 'ORTHO'; c.data.ortho_scale = TALL; c.data.clip_end = 50
    b = Body('Assets', bodies[row]); mesh = [o for o in b.parts if o.type == 'MESH']
    look = (b.pos('R UpperArm') - b.pos('L UpperArm')); look = Vector((0, 0, 1)).cross(look)                                # turned to face -y
    b.move(Matrix.Rotation(-math.pi / 2 - math.atan2(look.y, look.x), 4, 'Z')); mid = (b.pos('L Thigh') + b.pos('R Thigh')) / 2; b.move(Matrix.Translation((-mid.x, -mid.y, 0)))
    b.tall = max((o.matrix_world @ Vector(v)).z for o in mesh for v in o.bound_box); b.ankle = b.pos('L Foot').z; b.move(Matrix.Translation((0, 0, -.025 * b.tall / 1.75))); b.hip = (b.pos('L Thigh') + b.pos('R Thigh')) / 2
    out = np.zeros((H, W * STEPS * len(VIEWS), 4), np.float32); rest = {p.name: p.matrix_basis.copy() for p in b.arm.pose.bones}
    for k in range(STEPS):
        for p in b.arm.pose.bones: p.matrix_basis = rest[p.name]
        bpy.context.view_layer.update(); walk(b, k)
        for v, turn in enumerate(VIEWS):
            a = math.radians(turn); d = Vector((-math.sin(a), -math.cos(a), .06)).normalized()                             # seen from its right side, as the cars are
            c.location = Vector((0, 0, TALL / 2 - .03)) + d * 12; c.rotation_euler = (-d).to_track_quat('-Z', 'Y').to_euler(); p = f'{WORK}/_{row}.png'; sc.render.filepath = p; bpy.ops.render.render(write_still=True)
            q = np.asarray(Image.open(p).convert('RGBA'), np.float32) / 255; cov = q[..., 3].reshape(H, BIG, W, BIG).mean((1, 3)); col = (q[..., :3] * q[..., 3:]).reshape(H, BIG, W, BIG, 3).mean((1, 3)) / np.maximum(cov, .02)[..., None]
            on = cov > .25; i = ndimage.distance_transform_edt(~on, return_distances=False, return_indices=True); x = (v * STEPS + k) * W; out[:, x:x + W, :3] = col[i[0], i[1]]; out[:, x:x + W, 3] = cov
    np.save(f'{WORK}/{bodies[row]}.npy', out); print('RESULT', row, bodies[row], round(b.tall, 2), flush=True)


a, z = (int(sys.argv[1]), int(sys.argv[2])) if len(sys.argv) > 2 else (0, len(bodies))
for row in range(a, min(z, len(bodies))):
    if not os.path.exists(f'{WORK}/{bodies[row]}.npy'): render(row)
if len(sys.argv) < 3:
    sheet = np.zeros((1024, 1024, 4), np.float32)
    for row, n in enumerate(bodies): sheet[row * H:row * H + H, :W * STEPS * len(VIEWS)] = np.load(f'{WORK}/{n}.npy')
    Image.fromarray((np.clip(sheet, 0, 1) * 255 + .5).astype(np.uint8), 'RGBA').save('Assets/CityLife/Art/Far_Walkers.png', optimize=True); print('RESULT sheet', len(bodies))
