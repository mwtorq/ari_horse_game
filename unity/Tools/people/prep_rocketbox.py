"""Copy the chosen Microsoft Rocketbox avatars (MIT) and clips into the People folder.

  python3 -I prep_rocketbox.py <Microsoft-Rocketbox checkout> <unity/Assets/People>

Models are copied unchanged. Their 2048 TGA textures are re-encoded at 1024 (normals 512) (JPG colour, PNG for
alpha and normals) to keep the repo and the iPhone build small.
"""
import json, os, re, shutil, sys, glob
from PIL import Image
RB, PEOPLE = sys.argv[1], sys.argv[2]
BACKGROUND = ['Adults/Female_Adult_04', 'Adults/Female_Adult_08', 'Adults/Female_Adult_13',
              'Adults/Male_Adult_05', 'Adults/Male_Adult_13', 'Professions/Wood_Male_01',
              # town extras (Dec 19): two children and six more adults in everyday clothes, for the plaza
              'Children/Female_Child_01', 'Children/Male_Child_01', 'Adults/Female_Adult_02', 'Adults/Female_Adult_11',
              'Adults/Female_Adult_15', 'Adults/Male_Adult_02', 'Adults/Male_Adult_08', 'Adults/Male_Adult_17']
CLIPS = {  # clip name in the game -> Rocketbox file
    'F_Idle': 'all_animations_max_motextr_static/f_idle_neutral_01.max.fbx',
    'M_Idle': 'all_animations_max_motextr_static/m_idle_neutral_01.max.fbx',
    'F_Walk': 'all_animations_max_motextr_xy/f_walk_neutral_01.max.fbx',
    'M_Walk': 'all_animations_max_motextr_xy/m_walk_neutral_01.max.fbx',
    'F_Talk': 'all_animations_max_motextr_static/f_gestic_talk_neutral_01.max.fbx',
    'M_Talk': 'all_animations_max_motextr_static/m_gestic_talk_neutral_01.max.fbx',
}
MOD = os.path.join(PEOPLE, 'Art', 'Models'); TEX = os.path.join(PEOPLE, 'Art', 'Textures'); ANI = os.path.join(PEOPLE, 'Art', 'Animations')
for d in (MOD, TEX, ANI): os.makedirs(d, exist_ok=True)
bg, mats = {}, {}
for rel in BACKGROUND:
    name = os.path.basename(rel)
    src = os.path.join(RB, 'Assets', 'Avatars', rel)
    shutil.copy(os.path.join(src, 'Export', name + '.fbx'), os.path.join(MOD, f'RB_{name}.fbx'))
    spec = {}
    for t in sorted(glob.glob(os.path.join(src, 'Textures', '*_color.tga'))):
        base = os.path.basename(t)[:-len('_color.tga')]          # e.g. f004_body
        im = Image.open(t)
        alpha = base.endswith('opacity')
        im = im.convert('RGBA' if alpha else 'RGB').resize((1024, 1024), Image.LANCZOS)
        fn = f'RB_{base}_col.' + ('png' if alpha else 'jpg')
        im.save(os.path.join(TEX, fn), quality=88, optimize=True)
        s = {'base': fn, 'smoothness': 0.3}
        n = t.replace('_color.tga', '_normal.tga')
        if os.path.exists(n):
            nf = f'RB_{base}_nor.png'
            Image.open(n).convert('RGB').resize((512, 512), Image.LANCZOS).save(os.path.join(TEX, nf), optimize=True)
            s['normal'] = nf
        if alpha: s.update(alphaClip=0.4, doubleSided=True)
        spec[base] = s
    mats[f'RB_{name}'] = spec
    bg[name] = {'model': f'RB_{name}', 'sex': 'female' if name.lower().startswith('female') else 'male'}
for clip, rel in CLIPS.items():
    shutil.copy(os.path.join(RB, 'Assets', 'Animations', rel), os.path.join(ANI, f'RB_{clip}.fbx'))
shutil.copy(os.path.join(RB, 'LICENSE.md'), os.path.join(PEOPLE, 'Art', 'ROCKETBOX_LICENSE.md'))
mp = os.path.join(PEOPLE, 'Data', 'people_manifest.json')
man = json.load(open(mp))
man['background'] = bg
man['animations'] = {k: f'RB_{k}' for k in CLIPS}
man.setdefault('materials', {}).update(mats)
json.dump(man, open(mp, 'w'), indent=1)
print('RESULT', len(bg), 'avatars', len(CLIPS), 'clips')
