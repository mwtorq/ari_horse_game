"""Strand-card hair for the named townsfolk (B1475): a new MakeHuman hair asset fitted to the same body.

  python3 -I hair_swap.py -- <mpfb_src_dir> <makehuman_data_dir> <unity/Assets/People> [--preview <dir>] [Name ...]

The townsfolk's own MakeHuman hair is one solid shell, which reads as a helmet in daylight. The hair packs hair03
(punkduck "alpha 7" adaptations and o4saken's bob, CC-BY) are built from many thin alpha cards instead. For each
person in SWAP this script makes the same human as build_townsfolk.py (same phenotype, same rig), fits the new hair
to it with MPFB, and exports only the rig and the hair to Art/Models/TownHair_<Name>.fbx. The body FBX, clothes and
clips are not touched. At prefab build time PeopleBuilder moves that hair onto the person's own bones and drops the
old shell (PeopleBuilder.SwapHair). The hair texture is written grey, like the other cast hair, and tinted by the
person's hair colour in people_unity.json.

--preview <dir> renders each person's head before (old shell) and after (new hair) in Cycles, for a quick look.
"""
import bpy, sys, os, ast, json
import numpy as np
from mathutils import Vector
from PIL import Image
argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
MPFB_SRC, MHDATA, PEOPLE = argv[:3]
rest = argv[3:]
PREVIEW = None
if '--preview' in rest:
    i = rest.index('--preview'); PREVIEW = rest[i + 1]; rest = rest[:i] + rest[i + 2:]
ONLY = set(rest)
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import people_common as pc

# The cast (phenotype, skin, old hair, colour) comes from build_townsfolk.py, so the body here is the same body.
src = open(os.path.join(HERE, 'build_townsfolk.py')).read()
tree = ast.parse(src)
env = {}
for node in tree.body:
    names = [n.id for t in getattr(node, 'targets', []) for n in ast.walk(t) if isinstance(n, ast.Name)]
    if 'CAST' in names or 'BROWN' in names:
        exec(compile(ast.Module([node], []), 'cast', 'exec'), env)
CAST = env['CAST']

# Who gets which card hair. Only people without a hat (hats cut the hair under the crown, B644), and only where the
# card hair keeps a clean outline. Tried on Dec 25, 2026 in Blender previews: o4saken_chinesebob01 for the bobs had
# loose cards standing up at the crown and over the face, and bob02 hung over one eye, so the bobs and ponytails
# keep their shells for now.
SWAP = {
    'Heather': 'punkduck_alpha7_long',
}

TEX = os.path.join(PEOPLE, 'Art', 'Textures'); MODELS = os.path.join(PEOPLE, 'Art', 'Models')
pc.install_mpfb(MPFB_SRC, MHDATA)


def gray_tex(rel, name, size=1024):
    """Grey hair texture with its alpha, normalised like build_townsfolk.tex_out(gray=True)."""
    im = Image.open(os.path.join(MHDATA, rel)).convert('RGBA')
    if max(im.size) > size: im = im.resize((size, size * im.size[1] // im.size[0]), Image.LANCZOS)
    a = np.asarray(im, np.float32) / 255
    g = a[..., :3].mean(-1); vis = a[..., 3] > 0.3
    m = g[vis].mean() if vis.any() else 0.5
    a[..., :3] = np.clip(0.8 * (g / max(m, 1e-3)) ** 0.6, 0, 1.15)[..., None]
    out = Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8), 'RGBA')
    fn = name + '_col.png'
    out.save(os.path.join(TEX, fn))
    return fn


def make_human(name, c, hair_asset):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    pc.enable_mpfb()
    from bl_ext.user_default.mpfb.services.humanservice import HumanService
    from bl_ext.user_default.mpfb.services.targetservice import TargetService
    F = c['sex'] == 'f'
    hi = HumanService._create_default_human_info_dict()
    ph = TargetService.get_default_macro_info_dict()
    ph.update(gender=0.0 if F else 1.0, age=c['age'], muscle=c['muscle'], weight=c['weight'], proportions=0.85,
              height=c['height'], race=dict(zip(('asian', 'caucasian', 'african'), c['race'])))
    skin = c['skin'] if os.path.isdir(os.path.join(MHDATA, 'skins', c['skin'])) else 'middleage_caucasian_female'
    hi.update(phenotype=ph, rig='game_engine', skin_mhmat=pc.asset_rel(MHDATA, skin, 'mhmat'), skin_material_type='ENHANCED',
              eyes='eyes/high-poly/high-poly.mhclo', eyes_material_type='MAKESKIN', eyebrows=None, eyelashes=None,
              alternative_materials={}, name=name, clothes=[])
    s = HumanService.get_default_deserialization_settings()
    s.update(override_skin_model='ENHANCED', override_rig='game_engine', subdiv_levels=0, material_instances='NEVER')
    body = HumanService.deserialize_from_dict(hi, s); arm = body.parent; arm.name = name
    hair = HumanService.add_mhclo_asset(os.path.join(MHDATA, pc.asset_rel(MHDATA, hair_asset)), body,
                                        asset_type='Clothes', subdiv_levels=0, material_type='MAKESKIN')
    pc.bake_shape_keys(); pc.drop_helpers(body)
    return arm, body, hair


def set_mat(o, mname, tex_path, color):
    m = bpy.data.materials.get(mname) or bpy.data.materials.new(mname)
    o.data.materials.clear(); o.data.materials.append(m)
    if PREVIEW is None: return
    m.use_nodes = True; nt = m.node_tree; nt.nodes.clear()
    bs = nt.nodes.new('ShaderNodeBsdfPrincipled'); out = nt.nodes.new('ShaderNodeOutputMaterial')
    nt.links.new(bs.outputs[0], out.inputs[0]); bs.inputs['Roughness'].default_value = 0.65
    if tex_path:
        tn = nt.nodes.new('ShaderNodeTexImage'); tn.image = bpy.data.images.load(tex_path)
        mix = nt.nodes.new('ShaderNodeMixRGB'); mix.blend_type = 'MULTIPLY'; mix.inputs[0].default_value = 1
        mix.inputs[2].default_value = list(color[:3]) + [1]
        nt.links.new(tn.outputs['Color'], mix.inputs[1]); nt.links.new(mix.outputs[0], bs.inputs['Base Color'])
        nt.links.new(tn.outputs['Alpha'], bs.inputs['Alpha'])
    else:
        bs.inputs['Base Color'].default_value = list(color[:3]) + [1]


def render(arm, path):
    sc = bpy.context.scene
    hp = pc.bone_head_world(arm, 'head') + Vector((0, 0, 0.02))
    cam = bpy.data.objects.new('cam', bpy.data.cameras.new('cam')); sc.collection.objects.link(cam); sc.camera = cam
    cam.data.lens = 70
    cam.location = hp + Vector((0.38, -0.85, 0.06))
    cam.rotation_euler = (hp - cam.location).to_track_quat('-Z', 'Y').to_euler()
    for rot, e in (((0.9, 0.2, 0.7), 3.5), ((1.2, 0, -2.4), 1.2)):
        l = bpy.data.objects.new('sun', bpy.data.lights.new('sun', 'SUN')); sc.collection.objects.link(l)
        l.rotation_euler = rot; l.data.energy = e
    w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True
    w.node_tree.nodes['Background'].inputs[0].default_value = (0.45, 0.5, 0.56, 1)
    sc.render.engine = 'CYCLES'; sc.cycles.samples = 24; sc.cycles.device = 'CPU'
    sc.render.resolution_x = 300; sc.render.resolution_y = 340; sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


done = {}
for name, asset in SWAP.items():
    if ONLY and name not in ONLY: continue
    c = CAST[name]; color = c['hair'][1]
    for before in ((True, False) if PREVIEW else (False,)):
        arm, body, hair = make_human(name, c, c['hair'][0] if before else asset)
        t = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, c['hair'][0] if before else asset, 'mhmat'))
        if PREVIEW:
            sk = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, 'middleage_caucasian_female', 'mhmat'))
            set_mat(body, 'skin', os.path.join(MHDATA, sk['diffuseTexture']), (1, 1, 1))
            g = gray_tex(t['diffuseTexture'], f'preview_{name}')   # the same grey texture and tint as in the game
            set_mat(hair, 'hair', os.path.join(TEX, g), color)
            for o in bpy.data.objects:
                if o.type == 'MESH' and o not in (body, hair): o.hide_render = True
            os.makedirs(PREVIEW, exist_ok=True)
            render(arm, os.path.join(PREVIEW, f'{name}-{"before" if before else "after"}.png'))
            continue
        fn = gray_tex(t['diffuseTexture'], f'Cast_Hair_{asset}')
        hair.name = f'{name}_Hair'
        set_mat(hair, f'M_{name}_Hair', None, color)
        pc.limit_tris(hair, 12000)
        for o in list(bpy.data.objects):
            if o.type == 'MESH' and o is not hair: bpy.data.objects.remove(o, do_unlink=True)
        fbx = os.path.join(MODELS, f'TownHair_{name}.fbx')
        tris = pc.export_fbx(fbx, [arm, hair])
        done[name] = fn
        print('RESULT', name, asset, fbx, 'tris', tris, 'texture', fn)
# Point each swapped person's hair material at the card texture, in the manifest and in the Unity table.
DATA = os.path.join(PEOPLE, 'Data')
for fn, path in (('people_manifest.json', ('materials',)), ('people_unity.json', None)):
    p = os.path.join(DATA, fn)
    if not os.path.exists(p) or not done: continue
    d = json.load(open(p))
    for name, tex in done.items():
        if path:
            d['materials'][f'Townsfolk_{name}'][f'M_{name}_Hair']['base'] = tex
        else:
            for m in d['materials']:
                if m['model'] == f'Townsfolk_{name}' and m['name'] == f'M_{name}_Hair': m['baseMap'] = tex; m['normalMap'] = ''
    json.dump(d, open(p, 'w'), indent=1)
