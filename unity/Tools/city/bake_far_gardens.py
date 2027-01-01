"""The city's lot gardens and street trees as seen from far off (B2194), one picture for each season.

    python3 -I unity/Tools/city/bake_far_gardens.py        (Blender's bpy module; about a minute)

Run it from unity/ after build_pocket_gardens.py, or when the street tree or a season's leaves change. Each picture holds the
street tree from the side, both gardens from above and both from the side; CityLifeBuild.FarGreen lays them out and the shader
CityLife/FarGreen shows them from where the real ones stop being drawn. The crown takes the average color of the world's own far
trees in that season (bake_far_trees.py), which was set against stills of the game.
Writes Assets/Rider/Resources/Seasons/city_far_green_<season>_atlas.png.
"""
import math
import os
import sys
import bpy
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
RANCH, TOWN, CITY, SEASONS = 'Assets/Ranch/Art/', 'Assets/World/Art/Textures/Town/', 'Assets/CityLife/Art/', 'Assets/Rider/Resources/Seasons/'
SIDE, TREE = 24.0, 7.6                                                    # meters across a garden picture and a tree picture (CityLifeBuild.FarGreen has the same)
S, H = 512, 64                                                           # pixels: a square cell, and the height of a side view
GREEN, BROWN = (0.016, 0.034, 0.010), (0.05, 0.022, 0.008)
FAR = 'Assets/World/Art/Textures/world_impostor_atlas.png'
# season: leaves, crown's middle, lawn, hedge, flowers, far-tree atlas and the tile whose color the crown takes
LOOK = {
    'spring': (SEASONS + 'leaf_spring_atlas.png', GREEN, TOWN + 'town_lawn_diff.jpg', CITY + 'Garden_Hedge.jpg', CITY + 'Garden_Leaf.png', SEASONS + 'world_impostor_spring_atlas.png', 3),
    'summer': (RANCH + 'Textures/foliage_leaf_atlas.png', GREEN, SEASONS + 'world_grass_summer.jpg', CITY + 'Garden_Hedge.jpg', CITY + 'Garden_Leaf.png', FAR, 3),
    'fall': (SEASONS + 'world_leaf_autumn_atlas.png', BROWN, SEASONS + 'world_grass_fall.jpg', CITY + 'Garden_Hedge.jpg', SEASONS + 'garden_leaf_fall_atlas.png', SEASONS + 'world_impostor_fall_atlas.png', 4),
    'winter': (SEASONS + 'leaf_winter_atlas.png', None, SEASONS + 'world_grass_winter.jpg', SEASONS + 'garden_hedge_winter.jpg', SEASONS + 'garden_leaf_winter_atlas.png', SEASONS + 'world_impostor_winter_atlas.png', 3),
}
find = lambda p: next((q for q in (p, p[:-4] + '.png', p[:-4] + '.jpg') if os.path.exists(q)), None)


def dress(mat, picture, tint=None, flat=False, cut=False):
    mat.use_nodes = True; nt = mat.node_tree; nt.nodes.clear()
    out, b = nt.nodes.new('ShaderNodeOutputMaterial'), nt.nodes.new('ShaderNodeBsdfPrincipled'); nt.links.new(b.outputs[0], out.inputs[0])
    b.inputs['Roughness'].default_value = 1; b.inputs['Specular IOR Level'].default_value = 0
    slot = b.inputs['Emission Color' if flat else 'Base Color']; b.inputs['Base Color'].default_value = (0, 0, 0, 1) if flat else (.7, .7, .7, 1)
    b.inputs['Emission Strength'].default_value = 1 if flat else 0
    if picture is None:
        if flat: slot.default_value = (*(tint or (0, 0, 0)), 1)
        if tint is None: b.inputs['Alpha'].default_value = 0
        return
    t = nt.nodes.new('ShaderNodeTexImage'); t.image = bpy.data.images.load(os.path.abspath(picture), check_existing=True)
    if not cut: t.image.alpha_mode = 'CHANNEL_PACKED'                     # the ground pictures keep something else in their alpha
    if flat: nt.links.new(t.outputs[0], slot)
    if cut:
        m = nt.nodes.new('ShaderNodeMath'); m.operation = 'GREATER_THAN'; m.inputs[1].default_value = .4; nt.links.new(t.outputs[1], m.inputs[0]); nt.links.new(m.outputs[0], b.inputs['Alpha'])


def stage(fbx):
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    bpy.ops.import_scene.fbx(filepath=os.path.abspath(fbx))
    sc.render.engine = 'CYCLES'; sc.cycles.use_denoising = False; sc.cycles.samples = 24; sc.cycles.transparent_max_bounces = 48; sc.cycles.max_bounces = 3
    sc.render.film_transparent = True; sc.render.image_settings.color_mode = 'RGBA'; sc.view_settings.view_transform = 'Standard'
    w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True; w.node_tree.nodes['Background'].inputs[0].default_value = (1, 1, 1, 1); w.node_tree.nodes['Background'].inputs[1].default_value = 1
    c = bpy.data.objects.new('c', bpy.data.cameras.new('c')); sc.collection.objects.link(c); sc.camera = c; c.data.type = 'ORTHO'; c.data.clip_end = 300
    return sc, c


def shot(sc, w, h):
    sc.render.resolution_x, sc.render.resolution_y = w, h; p = '/tmp/farg_%d.png' % os.getpid(); sc.render.filepath = p
    bpy.ops.render.render(write_still=True); return np.asarray(Image.open(p).convert('RGBA'), np.float32)


def carried(rgb, solid, r=3):
    """Color carried out under the clear parts, so no dark or pale rim shows when the picture shrinks."""
    i = ndimage.distance_transform_edt(~solid, return_distances=False, return_indices=True)
    mean = rgb[solid].mean(0); soft = np.dstack([ndimage.gaussian_filter(np.where(solid, rgb[..., k], mean[k]), r) for k in range(3)])
    out = rgb.copy(); out[~solid] = soft[i[0][~solid], i[1][~solid]]; return out


def shaded(flat, lit, strength, soft):
    """The plain colors with the light of an open sky in them: darker in the corners and between the leaves, the same on average."""
    on = flat[..., 3] > 110; lum = lit[..., :3].mean(2); lum = ndimage.gaussian_filter(np.where(on, lum, 0), soft) / np.maximum(ndimage.gaussian_filter(on.astype(np.float32), soft), .02)
    k = (lum / lum[on].mean()) ** strength; return flat[..., :3] * k[..., None], on


def planted(season):
    """Flower beds from above: the flowers are upright cards, which a view from straight above misses, so their colors go on the soil."""
    rnd = np.random.default_rng(2194); im = Image.open(RANCH + 'Textures/garden_soil_diff.jpg').convert('RGB').resize((S, S)); d = ImageDraw.Draw(im)
    blooms = {'fall': [(176, 92, 30), (150, 50, 24), (196, 150, 50)], 'winter': []}.get(season, [(150, 30, 34), (96, 62, 128), (196, 186, 160)])
    for k in range(2600 if blooms else 500):
        x, y = rnd.uniform(0, S, 2); q = rnd.uniform(5, 11); c = (58, 82, 36) if blooms else (112, 100, 78)
        if blooms and k > 1900: q *= .6; c = blooms[rnd.integers(3)]
        d.ellipse([x - q, y - q, x + q, y + q], fill=tuple(int(v * rnd.uniform(.75, 1.1)) for v in c))
    p = '/tmp/farg_beds_' + season + '.png'; im.save(p); return p


sheets = {s: np.zeros((1024, 1024, 4), np.float32) for s in LOOK}
def put(sh, x, y, rgb, a): sh[y:y + rgb.shape[0], x:x + rgb.shape[1], :3] = rgb; sh[y:y + rgb.shape[0], x:x + rgb.shape[1], 3] = a

# ---- the street tree, from the side
sc, cam = stage(RANCH + 'Models/TreeStreet.fbx'); cam.data.ortho_scale = TREE; cam.location = (0, -60, TREE / 2); cam.rotation_euler = (math.pi / 2, 0, 0)
mats = {m.name.split('.')[0]: m for m in bpy.data.materials}; sc.render.resolution_x = S
for season, (leaves, core, *_, atlas, tile) in LOOK.items():
    got = []
    for flat in (True, False):
        for n, m in mats.items():
            if n.startswith('bark'): dress(m, RANCH + 'Textures/tree02_bark_diff.jpg', flat=flat)
            elif 'core' in n: dress(m, None, core, flat)
            else: dress(m, leaves, flat=flat, cut=True)
        got.append(shot(sc, S, S))
    for n, m in mats.items(): dress(m, None, (1, 0, 0) if n.startswith('bark') else (0, 1, 0), True) if 'leaf' not in n else dress(m, leaves, flat=True, cut=True)
    rgb, on = shaded(got[0], got[1], .8, 5); low = np.arange(S)[:, None] > S * .66; bark = on & low
    a = np.asarray(Image.open(atlas).convert('RGBA'), np.float32); y, x = tile // 4 * S, tile % 4 * S; t = a[y:y + S, x:x + S]
    aim = t[(t[..., 3] > 110) & (np.arange(S)[:, None] < S * .7)][:, :3].mean(0); leaf = on & ~low
    for _ in range(3): rgb[leaf] = np.clip(rgb[leaf] * (aim / rgb[leaf].mean(0)), 0, 250)
    if bark.any(): rgb[bark] *= np.array([92, 80, 68]) / rgb[bark].mean(0)
    put(sheets[season], 0, 0, carried(rgb, on), got[0][..., 3]); print('RESULT tree', season, 'cover %.2f' % on.mean(), 'mean', aim.round(), flush=True)

# ---- both gardens, from above and from the side
sc, cam = stage(CITY + 'Pocket_Gardens.fbx'); cam.data.ortho_scale = SIDE
PARTS = {'Stone': 0, 'Lawn': 2, 'Hedge': 3, 'Soil': 1, 'Leaves': 4}
parts = {}
for o in [o for o in bpy.data.objects if o.type == 'MESH']:
    part = o.name.split('.')[0].split('_')[-1]; m = parts.setdefault(part, bpy.data.materials.new(part)); o.data.materials.clear(); o.data.materials.append(m)
views = {'top': ((0, 0, 60), (0, 0, 0), S), 'z': ((0, -60, SIDE * H / S / 2), (math.pi / 2, 0, 0), H), 'x': ((-60, 0, SIDE * H / S / 2), (math.pi / 2, 0, -math.pi / 2), H)}
for season, look in LOOK.items():
    pic = {'Stone': TOWN + 'city_curb_diff.jpg', 'Soil': RANCH + 'Textures/garden_soil_diff.jpg', 'Lawn': find(look[2]), 'Hedge': look[3], 'Leaves': look[4]}
    for g, (kind, cells) in enumerate((('A', {'top': (S, 0), 'z': (0, S)}), ('B', {'top': (S, S), 'z': (0, S + H), 'x': (0, S + 2 * H)}))):
        for o in bpy.data.objects:
            if o.type == 'MESH': o.hide_render = not o.name.startswith('Garden_' + kind) or '_Far' in o.name
        for v, (x, y) in cells.items():
            cam.location, cam.rotation_euler, h = views[v]; got = []; pic['Soil'] = planted(season) if v == 'top' else RANCH + 'Textures/garden_soil_diff.jpg'
            for flat in (True, False):
                for n, m in parts.items(): dress(m, pic[n], flat=flat, cut=n == 'Leaves')
                got.append(shot(sc, S, h))
            rgb, on = shaded(got[0], got[1], .9, 1); put(sheets[season], x, y, carried(rgb, on, 2), got[0][..., 3])
    Image.fromarray(np.clip(sheets[season] + .5, 0, 255).astype(np.uint8), 'RGBA').save(SEASONS + 'city_far_green_' + season + '_atlas.png', optimize=True)
    print('RESULT', season, flush=True)
