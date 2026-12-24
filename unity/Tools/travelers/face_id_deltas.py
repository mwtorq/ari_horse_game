"""Face shapes for travelers on horseback (B790, part 3): different noses, jaws, chins, cheeks, lips and brows.

The travelers ride as copies of the player riders (Rider_F, Rider_M). This script does not change those models.
It builds the same MakeHuman body as build_player.py (same proportions), reads MakeHuman's own face targets
(nose, mouth, chin, cheek, eyebrows, forehead) as deltas on the head, and writes them with the vertex positions
they move. At scene build, Travelers/Editor/TravelerFaces.cs copies them onto copies of the riders' head meshes
by nearest position (as people_common.add_face_shapes does in Blender), so only the travelers get them.

  python3 -I face_id_deltas.py -- <f|m> <mpfb_src_dir> <makehuman_data_dir> <out.json>
"""
import bpy, sys, os, json
argv = sys.argv[sys.argv.index('--') + 1:] if '--' in sys.argv else sys.argv[1:]
SEX, MPFB_SRC, MHDATA, OUT = argv
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'people'))
import people_common as pc
import numpy as np

pc.install_mpfb(MPFB_SRC, MHDATA)
bpy.ops.wm.read_factory_settings(use_empty=True)
pc.enable_mpfb()
from bl_ext.user_default.mpfb.services.humanservice import HumanService
from bl_ext.user_default.mpfb.services.targetservice import TargetService

F = SEX == 'f'
T = '../../../'   # from targets/expression/units/caucasian back to targets/
def both(name, w):  # left and right halves of a symmetric target
    return {T + 'cheek/l-' + name: w, T + 'cheek/r-' + name: w}
ID = {
    'Id_NoseWide': {T + 'nose/nose-scale-horiz-incr': 0.7, T + 'nose/nose-flaring-incr': 0.4},
    'Id_NoseNarrow': {T + 'nose/nose-scale-horiz-decr': 0.6, T + 'nose/nose-point-width-decr': 0.4},
    'Id_NoseLong': {T + 'nose/nose-scale-vert-incr': 0.6, T + 'nose/nose-point-down': 0.3},
    'Id_NoseHump': {T + 'nose/nose-hump-incr': 0.8, T + 'nose/nose-greek-incr': 0.3},
    'Id_NoseUp': {T + 'nose/nose-point-up': 0.7, T + 'nose/nose-scale-vert-decr': 0.3},
    'Id_JawWide': {T + 'chin/chin-width-incr': 0.8, T + 'chin/chin-bones-incr': 0.6},
    'Id_JawNarrow': {T + 'chin/chin-width-decr': 0.7, T + 'chin/chin-triangle': 0.4},
    'Id_ChinLong': {T + 'chin/chin-height-incr': 0.7, T + 'chin/chin-prominent-incr': 0.5},
    'Id_ChinCleft': {T + 'chin/chin-cleft-incr': 0.8},
    'Id_CheekFull': both('cheek-volume-incr', 0.8),
    'Id_CheekBones': {**both('cheek-bones-incr', 0.8), **both('cheek-volume-decr', 0.3)},
    'Id_LipsFull': {T + 'mouth/mouth-upperlip-volume-incr': 0.7, T + 'mouth/mouth-lowerlip-volume-incr': 0.7},
    'Id_LipsThin': {T + 'mouth/mouth-upperlip-volume-decr': 0.6, T + 'mouth/mouth-lowerlip-volume-decr': 0.5},
    'Id_MouthWide': {T + 'mouth/mouth-scale-horiz-incr': 0.6},
    'Id_BrowLow': {T + 'eyebrows/eyebrows-trans-down': 0.6, T + 'forehead/forehead-trans-forward': 0.3},
    'Id_BrowArch': {T + 'eyebrows/eyebrows-angle-up': 0.7},
    'Id_Dimples': {T + 'mouth/mouth-dimples-in': 0.7, T + 'mouth/mouth-laugh-lines-in': 0.5},
    # part 4: more ways to differ
    'Id_NoseFlat': {T + 'nose/nose-scale-depth-decr': 0.7, T + 'nose/nose-base-up': 0.3},
    'Id_ChinOut': {T + 'chin/chin-prognathism-incr': 0.8},
    'Id_ChinIn': {T + 'chin/chin-prognathism-decr': 0.7, T + 'chin/chin-height-decr': 0.3},
    'Id_EyeBags': {T + 'eyes/l-eye-bag-incr': 0.7, T + 'eyes/r-eye-bag-incr': 0.7, T + 'mouth/mouth-laugh-lines-in': 0.6},
    'Id_BrowDown': {T + 'eyebrows/eyebrows-angle-down': 0.8},
    'Id_MouthHigh': {T + 'mouth/mouth-trans-up': 0.6},
    'Id_MouthLow': {T + 'mouth/mouth-trans-down': 0.6},
    'Id_CheekLow': {T + 'cheek/l-cheek-trans-down': 0.8, T + 'cheek/r-cheek-trans-down': 0.8},
    'Id_LipBowed': {T + 'mouth/mouth-cupidsbow-incr': 0.8},
    # part 5: eyelid shapes (lids only, the eyeballs stay put) and an older face
    'Id_EyesUp': {T + 'eyes/l-eye-corner2-up': 0.7, T + 'eyes/r-eye-corner2-up': 0.7},
    'Id_EyesDown': {T + 'eyes/l-eye-corner2-down': 0.7, T + 'eyes/r-eye-corner2-down': 0.7},
    'Id_EyesHooded': {T + 'eyes/l-eye-eyefold-down': 0.7, T + 'eyes/r-eye-eyefold-down': 0.7},
    'Id_EyesNarrow': {T + 'eyes/l-eye-height2-decr': 0.5, T + 'eyes/r-eye-height2-decr': 0.5},
    'Id_Older': {T + 'head/head-age-incr': 0.6},
    'Id_FaceFull': {T + 'head/head-fat-incr': 0.45},
    'Id_FaceLean': {T + 'head/head-fat-decr': 0.5},
}
# part 4: every mix at 1.6 times (weights 0-100 in the game reach further from the riders' own face)
ID = {n: {u: w * 1.6 for u, w in mix.items()} for n, mix in ID.items()}

# Same body as build_player.py (keep in step with it).
hi = HumanService._create_default_human_info_dict()
ph = TargetService.get_default_macro_info_dict()
ph.update(gender=0.0 if F else 1.0, age=0.42, muscle=0.5, weight=0.42 if F else 0.45, proportions=1.0,
          height=0.62 if F else 0.6, cupsize=0.45, firmness=0.6, race={'asian': 0.0, 'caucasian': 1.0, 'african': 0.0})
hi['phenotype'] = ph
hi['targets'] = [{'target': 'upperlegs-height-incr', 'value': 0.35}, {'target': 'lowerlegs-height-incr', 'value': 0.3},
                 {'target': 'measure-waist-circ-decr', 'value': 0.3 if F else 0.15},
                 {'target': 'neck-scale-vert-incr', 'value': 0.2}]
hi['rig'] = 'game_engine'
hi['clothes'] = []
hi['alternative_materials'] = {}
hi['name'] = 'Rider'
s = HumanService.get_default_deserialization_settings()
s.update(override_skin_model='ENHANCED', override_rig='game_engine', subdiv_levels=0, material_instances='NEVER')
basemesh = HumanService.deserialize_from_dict(hi, s)
pc.bake_shape_keys()
pc.FACE_SHAPES = ID
world, shapes = pc.face_unit_deltas(basemesh, os.path.join(MPFB_SRC, 'data', 'targets', 'expression', 'units', 'caucasian'))
# The whole-head shapes also move the skull, which the hair and hats do not follow: keep them to the face
# (in front of the ears, below the hairline), fading out toward the back and the top of the head.
top = float(world[:, 2].max())
def ramp(v, a, b): return np.clip((v - a) / (b - a), 0.0, 1.0)
facemask = (1.0 - ramp(world[:, 1], -0.03, 0.02)) * (1.0 - ramp(world[:, 2], top - 0.105, top - 0.07))
for n in ('Id_Older', 'Id_FaceFull', 'Id_FaceLean'):
    shapes[n] = shapes[n] * facemask[:, None]
moving = np.zeros(len(world), bool)
for d in shapes.values(): moving |= np.abs(d).max(1) > 1e-5
idx = np.nonzero(moving)[0]
out = {'space': 'blender world, metres, Z up', 'sex': 'female' if F else 'male',
       'pos': np.round(world[idx], 5).ravel().tolist(),
       'shapes': [{'name': n, 'd': np.round(d[idx], 5).ravel().tolist()} for n, d in shapes.items()]}
for n, d in shapes.items(): print(f'ID {n}: largest move {float(np.abs(d).max()) * 1000:.1f} mm')
print('ID vertices', len(idx), 'head top z', float(world[:, 2].max()))
os.makedirs(os.path.dirname(os.path.abspath(OUT)), exist_ok=True)
with open(OUT, 'w') as fh: json.dump(out, fh, separators=(',', ':'))
print('RESULT', OUT, os.path.getsize(OUT))
