"""Build a player rider (male or female) from MakeHuman/MPFB2 CC0 assets.

Every hair, shirt, pants and shoes option from docs/build-handoff.md section 2 is loaded onto one
rig as its own skinned mesh, so the game toggles them on and off. The body is split into pieces by
which clothes cover them (from each item's MakeHuman delete-vertex group), so covered skin never
pokes through. Writes <out>/Models/Rider_<F|M>.fbx, textures and a JSON manifest.

  python3 -I build_player.py <f|m> <mpfb_src_dir> <makehuman_data_dir> <out_dir>
(see README.md in this folder for setup)
"""
import bpy, sys, os, json, math, re, shutil, addon_utils
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
SEX, MPFB_SRC, MHDATA, OUT = argv[0], argv[1], argv[2], argv[3]
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import people_common as pc

pc.install_mpfb(MPFB_SRC, MHDATA)
bpy.ops.wm.read_factory_settings(use_empty=True)
pc.enable_mpfb()
from bl_ext.user_default.mpfb.services.humanservice import HumanService
from bl_ext.user_default.mpfb.services.targetservice import TargetService

F = SEX == 'f'
# option id -> (makehuman asset, split part or None, material variant ids)
if F:
    HAIR = {'long': 'culturalibre_hair_01', 'shortBob': 'toigo_blunt_bob', 'wavyLong': 'long01',
            'wavyBob': 'toigo_curled_under_bob', 'braid': 'braid01', 'pigtails': 'elvs_double_mh_braid',
            'ponytail': 'ponytail01', 'bun': 'rehmanpolanski_hair_bun_brown'}
    SHIRT_BUTTON = ('female_elegantsuit01', 'top')
    TEE, SWEATER = 'joepal_crude_t-shirt_female', 'toigo_fisherman_sweater'
    JEANS = ('female_casualsuit01', 'bottom')
    BOOT_EN, BOOT_WE = 'toigo_ankle_boots_female', 'grinsegold_female_pirate_boots'
    SKINS = {'white': 'young_caucasian_female', 'black': 'young_african_female'}
else:
    HAIR = {'prettyShort': 'short02', 'shortPonytail': 'ponytail01'}
    SHIRT_BUTTON = ('male_casualsuit02', 'top')
    TEE, SWEATER = 'elvs_crude_t-shirt_male', 'toigo_fisherman_sweater'
    JEANS = ('male_casualsuit02', 'bottom')
    BOOT_EN, BOOT_WE = 'toigo_ankle_boots_male', 'culturalibre_male_boots'
    SKINS = {'white': 'young_caucasian_male', 'black': 'young_african_male'}

# mesh id -> (asset, split)
MESHES = {f'Hair_{k}': (v, None) for k, v in HAIR.items()}
MESHES.update({'Shirt_Button': SHIRT_BUTTON, 'Shirt_Tee': (TEE, None), 'Shirt_Sweater': (SWEATER, None),
               'Pants_Jeans': JEANS, 'Pants_Jods': ('toigo_wool_pants', None), 'Pants_Shorts': ('cortu_jeans_shorts', None),
               'Shoes_English': (BOOT_EN, None), 'Shoes_Western': (BOOT_WE, None)})
def opt(meshes, material):  # the option's material goes on its cloth meshes; prints keep their own
    return {'meshes': meshes, 'material': material, 'materialOn': [m for m in meshes if not m.startswith('Print_')]}
OPTIONS = {
    'shirt': {'redPlaid': opt(['Shirt_Button'], 'M_Shirt_RedPlaid'), 'bluePlaid': opt(['Shirt_Button'], 'M_Shirt_BluePlaid'),
              'horseTee': opt(['Shirt_Tee', 'Print_Tee'], 'M_Shirt_HorseTee'),
              'horseSweater': opt(['Shirt_Sweater', 'Print_Sweater'], 'M_Shirt_HorseSweater')},
    'pants': {'westernJeans': opt(['Pants_Jeans'], 'M_Pants_Jeans'), 'englishJods': opt(['Pants_Jods'], 'M_Pants_Jods'),
              'jeanShorts': opt(['Pants_Shorts'], 'M_Pants_Shorts')},
    'shoes': {'shortEnglishBoots': opt(['Shoes_English'], 'M_Shoes_English'),
              'longWesternBoots': opt(['Shoes_Western', 'Shoes_WesternShaft'], 'M_Shoes_Western')},
    'hair': {k: opt([f'Hair_{k}'], f'M_Hair_{k}') for k in HAIR},
}
# a worn mesh listed here is hidden while any of the listed meshes is worn (long pants go over the boot shaft)
CONDITIONAL_HIDE = {'Shoes_WesternShaft': ['Pants_Jeans', 'Pants_Jods']}

assets = sorted({a for a, _ in MESHES.values()})
hi = HumanService._create_default_human_info_dict()
ph = TargetService.get_default_macro_info_dict()
# Ride and Rescue proportions: slender, long legs, graceful; realistic, never chunky.
ph.update(gender=0.0 if F else 1.0, age=0.42, muscle=0.5, weight=0.42 if F else 0.45, proportions=1.0,
          height=0.62 if F else 0.6, cupsize=0.45, firmness=0.6, race={'asian': 0.0, 'caucasian': 1.0, 'african': 0.0})
hi['phenotype'] = ph
hi['targets'] = [{'target': 'upperlegs-height-incr', 'value': 0.35}, {'target': 'lowerlegs-height-incr', 'value': 0.3},
                 {'target': 'measure-waist-circ-decr', 'value': 0.3 if F else 0.15},
                 {'target': 'neck-scale-vert-incr', 'value': 0.2}]
hi['rig'] = 'game_engine'
hi['skin_mhmat'] = f'skins/{SKINS["white"]}/{SKINS["white"]}.mhmat'
hi['skin_material_type'] = 'ENHANCED'
hi['eyes'] = 'eyes/high-poly/high-poly.mhclo'
hi['eyes_material_type'] = 'MAKESKIN'
hi['eyebrows'] = f'eyebrows/{"eyebrow010" if F else "eyebrow001"}/{"eyebrow010" if F else "eyebrow001"}.mhclo'
hi['eyelashes'] = f'eyelashes/{"eyelashes02" if F else "eyelashes01"}/{"eyelashes02" if F else "eyelashes01"}.mhclo'
hi['clothes'] = []
hi['alternative_materials'] = {}
hi['name'] = 'Rider'
s = HumanService.get_default_deserialization_settings()
s.update(override_skin_model='ENHANCED', override_rig='game_engine', subdiv_levels=0, material_instances='NEVER')
basemesh = HumanService.deserialize_from_dict(hi, s)
arm = basemesh.parent
loaded = {}
for a in assets:
    loaded[a] = HumanService.add_mhclo_asset(os.path.join(MHDATA, pc.asset_rel(MHDATA, a)), basemesh,
                                             asset_type='Clothes', subdiv_levels=0, material_type='MAKESKIN')
def obj_for(asset):
    return loaded[asset]

pc.bake_shape_keys()
body = basemesh
# Facial expression deltas (B305), read before the helper geometry is removed so vertex indices still match.
face_world, face_shapes = pc.face_unit_deltas(body, os.path.join(MPFB_SRC, 'data', 'targets', 'expression', 'units', 'caucasian'))
pc.drop_helpers(body)
# Hands (opening thread, Dec 23): slimmer tapered fingers, a thinner palm, knuckle bumps; nail beds for the texture.
nail_uv = [t for tris in pc.refine_hands([body], arm).values() for t in tris]

waist_z = pc.bone_head_world(arm, 'spine_01').z + (0.02 if F else 0.0)
hide_sets = {}  # mesh id -> set of body vertex indices it hides
made = {}
for mid, (asset, split) in MESHES.items():
    src = obj_for(asset)
    grp = pc.delete_group(body, src)
    hide = pc.group_verts(body, grp) if grp else set()
    if split:
        o = pc.split_copy(src, waist_z, keep_above=(split == 'top'), name=mid)
        hide = {i for i in hide if (body.matrix_world @ body.data.vertices[i].co).z > waist_z} if split == 'top' \
            else {i for i in hide if (body.matrix_world @ body.data.vertices[i].co).z <= waist_z}
    else:
        o = src.copy(); o.data = src.data.copy(); bpy.context.scene.collection.objects.link(o); o.name = mid
    made[mid] = o
    if hide:  # only hide skin this piece really covers (no holes at the waist or the hems)
        hide = pc.covered(body, o, hide)
    if mid.startswith('Pants'):
        pc.tighten_above(o, body, pc.bone_head_world(arm, 'thigh_l').z + 0.01, gap=0.002)
    if mid.startswith(('Shirt', 'Pants', 'Shoes')):
        hide_sets[mid] = hide
# drop the original clothes objects
for a in assets:
    o = obj_for(a); bpy.data.objects.remove(o, do_unlink=True)

pieces = pc.split_body(body, hide_sets)  # list of (object, [mesh ids that hide it])
extras = {}
for o in list(bpy.data.objects):
    if o.type != 'MESH' or o in made.values() or o.name.startswith('Body_'):
        continue
    n = o.name.split('.', 1)[-1]
    if 'eyebrow' in n: o.name = 'Eyebrows'
    elif 'eyelash' in n: o.name = 'Eyelashes'
    elif 'high-poly' in n or 'eye' in n: o.name = 'Eyes'
    else:
        bpy.data.objects.remove(o, do_unlink=True); continue
    extras[o.name] = o

# materials (named; Unity builds the real URP materials from the manifest)
tex = {}
def mat(o, name):
    m = bpy.data.materials.get(name) or bpy.data.materials.new(name)
    o.data.materials.clear(); o.data.materials.append(m)
for p, _ in pieces: mat(p, 'M_Skin')
mat(extras['Eyes'], 'M_Eyes'); mat(extras['Eyebrows'], 'M_Eyebrows'); mat(extras['Eyelashes'], 'M_Eyelashes')
default_mat = {'Shirt_Button': 'M_Shirt_RedPlaid', 'Shirt_Tee': 'M_Shirt_HorseTee', 'Shirt_Sweater': 'M_Shirt_HorseSweater',
               'Pants_Jeans': 'M_Pants_Jeans', 'Pants_Jods': 'M_Pants_Jods', 'Pants_Shorts': 'M_Pants_Shorts',
               'Shoes_English': 'M_Shoes_English', 'Shoes_Western': 'M_Shoes_Western'}
for mid, o in made.items():
    mat(o, default_mat.get(mid, f'M_{mid}'))

tag = 'F' if F else 'M'
texdir = os.path.join(OUT, 'Textures'); os.makedirs(texdir, exist_ok=True)
srcs = {}  # texture source info for the texture script
for k, sk in SKINS.items():
    srcs[f'Skin{tag}_{k}'] = pc.mhmat_textures(MHDATA, f'skins/{sk}/{sk}.mhmat')
srcs[f'Eyes{tag}'] = pc.mhmat_textures(MHDATA, 'eyes/materials/brown.mhmat')
srcs[f'Eyebrows{tag}'] = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, hi['eyebrows'].split('/')[1], 'mhmat'))
srcs[f'Eyelashes{tag}'] = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, hi['eyelashes'].split('/')[1], 'mhmat'))
for mid, (asset, _) in MESHES.items():
    srcs[f'{mid}{tag}'] = pc.mhmat_textures(MHDATA, pc.asset_rel(MHDATA, asset, 'mhmat'))

# poses: Idle (arms down, breathing) and RideSit (Western seat, hands at the horn)
pc.make_actions(arm, F)
seat = pc.seat_point(arm, [p for p, _ in pieces], 'RideSit')

foot_z = pc.bone_head_world(arm, 'calf_l').z * 0.35 + pc.bone_head_world(arm, 'foot_l').z * 0.65
shaft = made['Shoes_Western']; shaft.name = 'Shoes_WesternShaft'
made['Shoes_Western'] = pc.split_z(shaft, foot_z, 'Shoes_Western'); made['Shoes_WesternShaft'] = shaft
mat(shaft, 'M_Shoes_Western'); made['Shoes_Western'].name = 'Shoes_Western'
extras['Cornea'] = pc.split_eyes(extras['Eyes']); mat(extras['Cornea'], 'M_Cornea')
cz = pc.bone_head_world(arm, 'spine_03').z
lo, hi = (cz + 0.0, cz + 0.17) if not F else (cz + 0.02, cz + 0.15)
made['Print_Tee'] = pc.make_decal(made['Shirt_Tee'], arm, 'Print_Tee', 0.17 if not F else 0.14, lo, hi)
made['Print_Sweater'] = pc.make_decal(made['Shirt_Sweater'], arm, 'Print_Sweater', 0.19 if not F else 0.16, lo - 0.01, hi + 0.01)
mat(made['Print_Tee'], 'M_Print_RearingHorse'); mat(made['Print_Sweater'], 'M_Print_HorseHead')
prints = {}
for o in made.values():
    pc.limit_tris(o, 3500 if o.name.startswith('Shoes') else 9000)

os.makedirs(os.path.join(OUT, 'Models'), exist_ok=True)
fbx = os.path.join(OUT, 'Models', f'Rider_{tag}.fbx')
# Face blend shapes on the skin pieces around the head and on the brows and lashes, so they follow.
nface = pc.add_face_shapes([p for p, _ in pieces] + [extras['Eyebrows'], extras['Eyelashes']], face_world, face_shapes)
print('FACE shapes on', nface, 'meshes:', ', '.join(pc.FACE_SHAPES))
allobjs = [arm] + [p for p, _ in pieces] + list(extras.values()) + list(made.values())
tris = pc.export_fbx(fbx, allobjs)
manifest = {
    'model': f'Rider_{tag}', 'sex': 'female' if F else 'male', 'tris_all_parts': tris,
    'bodyPieces': {p.name: hiders for p, hiders in pieces},
    'options': OPTIONS, 'conditionalHide': CONDITIONAL_HIDE, 'defaults': {'shirt': 'redPlaid', 'pants': 'westernJeans', 'shoes': 'longWesternBoots',
                                     'hair': 'ponytail' if F else 'prettyShort', 'hairColor': 'brown', 'skin': 'white'},
    'skins': {k: f'Skin{tag}_{k}' for k in SKINS},
    'seatAnchorUnity': [0.0, seat.z, -seat.y],
    'textureSources': srcs, 'printRegions': prints,
    'nailUV': [[[round(u, 5), round(v, 5)] for u, v in t] for t in nail_uv],
}
with open(os.path.join(OUT, f'rider_{tag}_build.json'), 'w') as fh:
    json.dump(manifest, fh, indent=1)
print('RESULT', fbx, 'tris', tris, 'pieces', len(pieces), 'seat', tuple(round(v, 3) for v in seat))

# Natural iris and softer brows (B302).
import subprocess as _sp, sys as _sys
_sp.run([_sys.executable, '-I', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'fix_faces.py'), texdir], check=True)
