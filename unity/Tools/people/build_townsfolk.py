"""Build the seven named shopkeepers (docs/game-design-42.md, items 30-36) from MakeHuman/MPFB2 CC0 assets.

  python3 -I build_townsfolk.py <mpfb_src_dir> <makehuman_data_dir> <unity/Assets/People> [Name ...]

Each person is one FBX with a fixed outfit on the same game_engine rig as the riders, an Idle clip,
and skin hidden where clothes cover it. Textures and the material table go into the People folder.
"""
import bpy, sys, os, json
import numpy as np
from PIL import Image
argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
MPFB_SRC, MHDATA, PEOPLE = argv[:3]
ONLY = set(argv[3:])
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import people_common as pc

BROWN, DARK, GRAY, BLONDE, BLACK = [0.33, 0.21, 0.13], [0.16, 0.1, 0.07], [0.55, 0.53, 0.5], [0.8, 0.66, 0.42], [0.04, 0.035, 0.03]
# name: role, sex, phenotype, skin, hair (asset, colour), clothes [(asset, recolour or None)]
CAST = {
    'Frank': dict(role='gardener', sex='m', age=0.85, weight=0.58, muscle=0.5, height=0.5, race=(0, 1, 0),
                  skin='old_caucasian_male', hair=('short04', GRAY),
                  clothes=[('male_worksuit01', None), ('shoes03', None), ('fedora01', [0.55, 0.47, 0.33])]),
    'Rosa': dict(role='horse seller', sex='f', age=0.68, weight=0.5, muscle=0.5, height=0.52, race=(0.1, 0.55, 0.35),
                 skin='onlytheghosts_middle_aged_eurasian_female', hair=('rehmanpolanski_hair_bun_brown', DARK),
                 clothes=[('toigo_fisherman_sweater', [0.3, 0.38, 0.27]), ('cortu_cargo_pants', [0.36, 0.32, 0.25]),
                          ('toigo_ankle_boots_female', [0.3, 0.18, 0.1])]),
    'Juan': dict(role='horse breeder', sex='m', age=0.66, weight=0.55, muscle=0.6, height=0.55, race=(0.1, 0.55, 0.35),
                 skin='middleage_caucasian_male', hair=('short01', BLACK),
                 clothes=[('male_casualsuit03', None), ('toigo_ankle_boots_male', [0.36, 0.22, 0.12]),
                          ('fedora_cocked', [0.62, 0.52, 0.36])]),
    'Mary': dict(role='treat shop', sex='f', age=0.72, weight=0.6, muscle=0.4, height=0.45, race=(0, 1, 0),
                 skin='middleage_caucasian_female', hair=('toigo_curled_under_bob', [0.6, 0.45, 0.33]),
                 clothes=[('female_elegantsuit01', None), ('toigo_flats', None)]),
    'Gary': dict(role='tack shop', sex='m', age=0.62, weight=0.62, muscle=0.55, height=0.52, race=(0, 1, 0),
                 skin='middleage_caucasian_male', hair=('short02', [0.42, 0.3, 0.2]),
                 clothes=[('male_casualsuit05', None), ('toigo_ankle_boots_male', [0.28, 0.17, 0.1])]),
    'Ray': dict(role='clothes shop', sex='m', age=0.48, weight=0.45, muscle=0.5, height=0.58, race=(0, 0, 1),
                skin='young_african_male', hair=('culturalibre_hair_02', BLACK),
                clothes=[('namuhekam_male_polo_shirt', None), ('toigo_wool_pants', [0.22, 0.24, 0.3]), ('shoes04', None)]),
    'Mark': dict(role='equipment shop', sex='m', age=0.58, weight=0.55, muscle=0.62, height=0.55, race=(1, 0, 0),
                 skin='middleage_asian_male', hair=('cortu_short_messy_hair', BLACK),
                 clothes=[('male_casualsuit01', None), ('shoes02', None)]),
}
TEX = os.path.join(PEOPLE, 'Art', 'Textures'); MODELS = os.path.join(PEOPLE, 'Art', 'Models')
os.makedirs(TEX, exist_ok=True); os.makedirs(MODELS, exist_ok=True)
pc.install_mpfb(MPFB_SRC, MHDATA)
done = {}


def tex_out(rel, name, size, recolor=None, gray=False, alpha=False):
    im = Image.open(os.path.join(MHDATA, rel))
    im = im.convert('RGBA' if alpha else 'RGB')
    if max(im.size) > size: im = im.resize((size, size * im.size[1] // im.size[0]), Image.LANCZOS)
    a = np.asarray(im, np.float32) / 255
    if recolor is not None or gray:
        g = a[..., :3].mean(-1); m = g[g > 0.03].mean() if (g > 0.03).any() else 0.5
        sh = np.clip(g / max(m, 1e-3), 0, 1.6) if not gray else np.clip(0.8 * (g / max(m, 1e-3)) ** 0.3, 0, 1.1)
        a[..., :3] = sh[..., None] * (np.array(recolor, np.float32) if recolor is not None else 1.0)
    a = np.clip(a, 0, 1)
    out = Image.fromarray((a * 255).astype(np.uint8), 'RGBA' if alpha else 'RGB')
    fn = name + ('_col.png' if alpha else '_col.jpg')
    out.save(os.path.join(TEX, fn), quality=88)
    return fn


for name, c in CAST.items():
    if ONLY and name not in ONLY: continue
    bpy.ops.wm.read_factory_settings(use_empty=True)
    pc.enable_mpfb()
    from bl_ext.user_default.mpfb.services.humanservice import HumanService
    from bl_ext.user_default.mpfb.services.targetservice import TargetService
    F = c['sex'] == 'f'
    hi = HumanService._create_default_human_info_dict()
    ph = TargetService.get_default_macro_info_dict()
    ph.update(gender=0.0 if F else 1.0, age=c['age'], muscle=c['muscle'], weight=c['weight'], proportions=0.85,
              height=c['height'], race=dict(zip(('asian', 'caucasian', 'african'), c['race'])))
    hi.update(phenotype=ph, rig='game_engine', skin_mhmat=pc.asset_rel(MHDATA, c['skin'], 'mhmat'), skin_material_type='ENHANCED',
              eyes='eyes/high-poly/high-poly.mhclo', eyes_material_type='MAKESKIN',
              eyebrows='eyebrows/eyebrow001/eyebrow001.mhclo' if not F else 'eyebrows/eyebrow010/eyebrow010.mhclo',
              eyelashes='eyelashes/eyelashes01/eyelashes01.mhclo', alternative_materials={}, name=name, clothes=[])
    s = HumanService.get_default_deserialization_settings()
    s.update(override_skin_model='ENHANCED', override_rig='game_engine', subdiv_levels=0, material_instances='NEVER')
    body = HumanService.deserialize_from_dict(hi, s); arm = body.parent; arm.name = name
    items = [(c['hair'][0], None)] + c['clothes']
    objs = {}
    for asset, _ in items:
        objs[asset] = HumanService.add_mhclo_asset(os.path.join(MHDATA, pc.asset_rel(MHDATA, asset)), body,
                                                   asset_type='Clothes', subdiv_levels=0, material_type='MAKESKIN')
    pc.bake_shape_keys(); pc.drop_helpers(body)
    hide = set()
    for asset, o in objs.items():
        g = pc.delete_group(body, o)
        if g: hide |= pc.covered(body, o, pc.group_verts(body, g))
        if asset.startswith(('cortu_cargo', 'toigo_wool', 'male_', 'female_')) and 'polo' not in asset:
            pass
    pc.delete_verts(body, hide)
    eyes = brows = lashes = None
    for o in bpy.data.objects:
        if o.type != 'MESH' or o == body or o in objs.values(): continue
        n = o.name.lower()
        if 'eyebrow' in n: o.name = f'{name}_Eyebrows'; brows = o
        elif 'eyelash' in n: o.name = f'{name}_Eyelashes'; lashes = o
        elif 'high-poly' in n: o.name = f'{name}_Eyes'; eyes = o
    cornea = pc.split_eyes(eyes); cornea.name = f'{name}_Cornea'
    body.name = f'{name}_Body'
    mats = {}
    def setm(o, mname, spec):
        m = bpy.data.materials.get(mname) or bpy.data.materials.new(mname)
        o.data.materials.clear(); o.data.materials.append(m); mats[mname] = spec
    sk = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, c['skin'], 'mhmat'))
    setm(body, f'M_{name}_Skin', {'base': tex_out(sk['diffuseTexture'], f'{name}_Skin', 2048), 'smoothness': 0.38})
    ey = pc.mhmat_textures(MHDATA, 'eyes/materials/brown.mhmat')
    setm(eyes, 'M_NPC_Eyes', {'base': tex_out(ey['diffuseTexture'], 'NPC_Eyes', 512), 'smoothness': 0.85})
    setm(cornea, 'M_NPC_Cornea', {'base': None, 'color': [1, 1, 1, 0.06], 'transparent': True, 'smoothness': 0.96})
    for o, part in ((brows, 'Eyebrows'), (lashes, 'Eyelashes')):
        t = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, os.path.basename(os.path.dirname(o.data.name)) if False else
                              ('eyebrow010' if (part == 'Eyebrows' and F) else 'eyebrow001' if part == 'Eyebrows' else 'eyelashes01'), 'mhmat'))
        setm(o, f'M_NPC_{part}{"F" if F and part == "Eyebrows" else ""}', {'base': tex_out(t['diffuseTexture'], f'NPC_{part}{"F" if F and part == "Eyebrows" else ""}', 512, alpha=True),
                                    'alphaClip': 0.3, 'doubleSided': True, 'smoothness': 0.2})
    for i, (asset, rec) in enumerate(items):
        o = objs[asset]; t = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, asset, 'mhmat'))
        hair = i == 0
        if hair:
            fn = tex_out(t['diffuseTexture'], f'{name}_Hair', 1024, gray=True, alpha=True)
            spec = {'base': fn, 'alphaClip': 0.4, 'doubleSided': True, 'smoothness': 0.35, 'color': c['hair'][1] + [1]}
            o.name = f'{name}_Hair'
        else:
            fn = tex_out(t['diffuseTexture'], f'{name}_{asset}', 2048 if asset.startswith(('male_', 'female_')) else 1024, recolor=rec)
            spec = {'base': fn, 'smoothness': 0.2}
            o.name = f'{name}_{asset}'
            if asset.startswith(('cortu_cargo', 'toigo_wool', 'cortu_jeans')):
                pc.tighten_above(o, body, pc.bone_head_world(arm, 'thigh_l').z + 0.01, gap=0.002)
        setm(o, f'M_{name}_{"Hair" if hair else asset}', spec)
    pc.limit_tris(body, 16000)
    for o in objs.values(): pc.limit_tris(o, 8000)
    pc.make_actions(arm, F)
    meshes = [body, eyes, cornea, brows, lashes] + list(objs.values())
    fbx = os.path.join(MODELS, f'Townsfolk_{name}.fbx')
    tris = pc.export_fbx(fbx, [arm] + meshes)
    done[name] = {'role': c['role'], 'sex': 'female' if F else 'male', 'model': f'Townsfolk_{name}', 'materials': mats}
    print('RESULT', name, fbx, 'tris(before decimate)', tris)

DATA = os.path.join(PEOPLE, 'Data'); os.makedirs(DATA, exist_ok=True)
mp = os.path.join(DATA, 'people_manifest.json')
man = json.load(open(mp)) if os.path.exists(mp) else {}
man.setdefault('townsfolk', {}); man.setdefault('materials', {})
for n, d in done.items():
    man['materials'][d['model']] = d.pop('materials'); man['townsfolk'][n] = d
json.dump(man, open(mp, 'w'), indent=1)
