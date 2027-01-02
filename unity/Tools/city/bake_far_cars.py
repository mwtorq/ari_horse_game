"""The city's parked cars as seen from far off (B2195): one sheet with every body shape, from eleven sides and two heights.

    python3 -I unity/Tools/city/bake_far_cars.py        (Blender's bpy module; about two minutes)

Run it from unity/ when a car model or a paint changes. Each picture is the light copy of a car (Models/Vehicles/<kind>Low.fbx)
under an even sky. The sheet keeps three pictures in one, so a single sheet serves every paint: red = everything but the paint
(glass, tires, trim, reflections), green = how much paint shows and how brightly it is lit, blue = the red tail lights, and
alpha = the car's outline. CityLifeBuild.FarCars lays the cards along the curbs and the shader CityLife/FarCars paints them.
Writes Assets/CityLife/Art/Far_Cars.png and Assets/CityLife/Data/far_cars.json (each paint's color).
"""
import json
import math
import os
import bpy
import numpy as np
from mathutils import Vector
from PIL import Image
from scipy import ndimage

KINDS = ['Car', 'Truck', 'Sedan', 'Hatch', 'Van', 'Wagon']                # the order of the sheet and of FarCars
TURNS = [0, 8, 20, 40, 65, 90, 115, 140, 160, 172, 180]                  # degrees from the car's nose to the eye; closer together near the ends, as cars along a street are seen
RISES = [4, 18]                                                          # degrees the eye looks down
W, H, COLS, SHEET = 170, 93, 12, (2048, 1024)
WIDE = 6.0                                                               # meters across a picture (the shader has the same)
VEH, TEX = 'Assets/World/Art/Models/Vehicles/', 'Assets/World/Art/Textures/Vehicles/'
OPEN, TRAIL = 'Assets/Opening/Art/Textures/', 'Assets/Trailer/Resources/Trailer/'
read = lambda p: np.asarray(Image.open(p).convert('RGB'), np.float32) / 255
lin = lambda v: np.where(v <= .04045, v / 12.92, ((v + .055) / 1.055) ** 2.4)
srgb = lambda v: np.where(v <= .0031308, v * 12.92, 1.055 * np.maximum(v, 1e-6) ** (1 / 2.4) - .055)

sheet = np.zeros((SHEET[1], SHEET[0], 4), np.float32); colors = {}


def image(name, a):
    h, w = a.shape[:2]; im = bpy.data.images.new(name, w, h, alpha=False, float_buffer=True); im.colorspace_settings.name = 'Non-Color'
    im.pixels.foreach_set(np.dstack([a[::-1], np.ones((h, w))]).astype(np.float32).ravel()); im.pack(); return im


def dress(mat, im=None, color=(0, 0, 0), rough=1.0, shine=0.0):
    mat.use_nodes = True; nt = mat.node_tree; nt.nodes.clear(); out, b = nt.nodes.new('ShaderNodeOutputMaterial'), nt.nodes.new('ShaderNodeBsdfPrincipled'); nt.links.new(b.outputs[0], out.inputs[0])
    b.inputs['Base Color'].default_value = (*color, 1); b.inputs['Roughness'].default_value = rough; b.inputs['Specular IOR Level'].default_value = shine
    if im: t = nt.nodes.new('ShaderNodeTexImage'); t.image = im; nt.links.new(t.outputs[0], b.inputs['Base Color'])


for row, kind in enumerate(KINDS):
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    bpy.ops.import_scene.fbx(filepath=os.path.abspath(VEH + kind + 'Low.fbx')); bpy.context.view_layer.update()
    obs = [o for o in bpy.data.objects if o.type == 'MESH']; pts = np.array([(o.matrix_world @ v.co)[:] for o in obs for v in o.data.vertices])
    mats = {m.name.split('.')[0].split('_')[-1]: m for o in obs for m in o.data.materials}
    # where the paint is: the pixels that change from one paint to the next
    paints = sorted(f[len(kind) + 6:-4] for f in os.listdir(TEX) if f.startswith(kind + '_Body_') and f.endswith('.png') and not f.endswith(('_ms.png', '_taxi.png')))
    pics = {p: lin(read(TEX + kind + '_Body_' + p + '.png')) for p in paints}; stack = np.stack(list(pics.values()))
    spread = (stack.max(0) - stack.min(0)).max(2); full = np.percentile(spread[spread > .05], 75); share = ndimage.gaussian_filter(np.clip(spread / full * 1.25, 0, 1), .7)
    for p in paints: colors[kind + '_' + p] = [round(float(v), 4) for v in np.median(pics[p][share > .8], axis=0)]
    plain = stack.min(0) * (1 - share[..., None])
    wheel, lamps = (OPEN + 'Car_Wheel_col.jpg', OPEN + 'Car_Optics_col.jpg') if kind == 'Car' else (TRAIL + 'Truck_Wheel_col.jpg', TRAIL + 'Truck_Optics_col.jpg') if kind == 'Truck' else (TEX + kind + '_Wheel_col.jpg', OPEN + 'Car_Optics_col.jpg')
    im = {'plain': image('plain', plain), 'share': image('share', np.repeat(share[..., None], 3, 2)), 'wheel': image('wheel', lin(read(wheel))), 'lamps': image('lamps', lin(read(lamps)))}
    lo, hi = pts.min(0), pts.max(0)
    bpy.ops.mesh.primitive_plane_add(size=1, location=((lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, .02)); dark = bpy.context.object      # the dark under the car
    dark.scale = (hi[0] - lo[0] - .45, hi[1] - lo[1] - .9, 1); dark.data.materials.append(bpy.data.materials.new('dark')); dress(dark.data.materials[0])
    w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True; nt = w.node_tree
    co, sep, ramp = nt.nodes.new('ShaderNodeTexCoord'), nt.nodes.new('ShaderNodeSeparateXYZ'), nt.nodes.new('ShaderNodeValToRGB'); nt.links.new(co.outputs['Generated'], sep.inputs[0])
    mr = nt.nodes.new('ShaderNodeMapRange'); mr.inputs[1].default_value = -1; nt.links.new(sep.outputs[2], mr.inputs[0]); nt.links.new(mr.outputs[0], ramp.inputs[0]); nt.links.new(ramp.outputs[0], nt.nodes['Background'].inputs[0])
    e = ramp.color_ramp.elements; e[0].position, e[0].color = .47, (.22, .22, .22, 1); e[1].position, e[1].color = .53, (.75, .75, .75, 1); k = e.new(1.0); k.color = (1.1, 1.1, 1.1, 1)
    sc.render.engine = 'CYCLES'; sc.cycles.samples = 32; sc.cycles.use_denoising = False; sc.cycles.max_bounces = 3; sc.render.film_transparent = True
    sc.render.resolution_x, sc.render.resolution_y = W * 2, H * 2; sc.render.image_settings.file_format = 'OPEN_EXR'; sc.render.image_settings.color_mode = 'RGBA'
    c = bpy.data.objects.new('c', bpy.data.cameras.new('c')); sc.collection.objects.link(c); sc.camera = c; c.data.type = 'ORTHO'; c.data.ortho_scale = WIDE; c.data.clip_end = 100
    mid = Vector((0, 0, .75))
    for a, rise in enumerate(RISES):
        for t, turn in enumerate(TURNS):
            r, u = math.radians(turn), math.radians(rise); d = Vector((-math.sin(r) * math.cos(u), -math.cos(r) * math.cos(u), math.sin(u)))      # the nose is at -y, its right side at -x
            c.location = mid + d * 40; c.rotation_euler = (-d).to_track_quat('-Z', 'Y').to_euler(); got = []
            for part in ('plain', 'paint'):
                if part == 'plain':
                    dress(mats['Body'], im['plain'], rough=.22, shine=.22); dress(mats['Wheel'], im['wheel'], rough=.8); dress(mats['Optics'], im['lamps'], rough=.4, shine=.3); dress(mats['Glass'], color=(.012, .015, .017), rough=.08, shine=.2)
                else:
                    dress(mats['Body'], im['share'])
                    for n in ('Wheel', 'Optics', 'Glass'): dress(mats[n])
                p = '/tmp/farc_%d.exr' % os.getpid(); sc.render.filepath = p; bpy.ops.render.render(write_still=True)
                x = bpy.data.images.load(p); q = np.empty(W * 2 * H * 2 * 4, np.float32); x.pixels.foreach_get(q); bpy.data.images.remove(x); got.append(q.reshape(H * 2, W * 2, 4)[::-1])
            A, P = (g.reshape(H, 2, W, 2, 4).mean((1, 3)) for g in got); cover = A[..., 3]; on = cover > .4
            A, P = A[..., :3] / np.maximum(cover, .05)[..., None], P[..., 0] / np.maximum(cover, .05)
            red = np.clip(A[..., 0] - np.maximum(A[..., 1], A[..., 2]) * 1.4 - .01, 0, 1); cell = np.dstack([A[..., 1] * .6 + A[..., 2] * .4, P, red])
            near = ndimage.distance_transform_edt(~on, return_distances=False, return_indices=True); cell = cell[near[0], near[1]]
            n = row * len(TURNS) * len(RISES) + a * len(TURNS) + t; x, y = n % COLS * W, n // COLS * H
            sheet[y:y + H, x:x + W, :3] = srgb(np.clip(cell, 0, 1)); sheet[y:y + H, x:x + W, 3] = np.clip(cover, 0, 1)
    print('RESULT', kind, 'paints', {p: colors[kind + '_' + p] for p in paints}, flush=True)
Image.fromarray((np.clip(sheet, 0, 1) * 255 + .5).astype(np.uint8), 'RGBA').save('Assets/CityLife/Art/Far_Cars.png', optimize=True)
json.dump({'names': list(colors), 'colors': [v for c in colors.values() for v in c]}, open('Assets/CityLife/Data/far_cars.json', 'w'), indent=1)
