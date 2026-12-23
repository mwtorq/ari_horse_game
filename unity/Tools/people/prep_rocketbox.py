"""Copy the chosen Microsoft Rocketbox avatars (MIT) and clips into the People folder.

  python3 -I prep_rocketbox.py <Microsoft-Rocketbox checkout> <unity/Assets/People> [Name ...]

With names, only those avatars are (re)copied and the clips are left alone (the shipped clips are re-exported by
fix_rb_clips.py, so copying the raw ones again would undo that).

Models are copied unchanged. Their 2048 TGA textures are re-encoded at 1024 (normals 512) (JPG colour, PNG for
alpha and normals) to keep the repo and the iPhone build small.
"""
import json, os, re, shutil, sys, glob
from PIL import Image
import numpy as np
RB, PEOPLE = sys.argv[1], sys.argv[2]
ONLY = set(sys.argv[3:])
BACKGROUND = ['Adults/Female_Adult_04', 'Adults/Female_Adult_08', 'Adults/Female_Adult_13',
              'Adults/Male_Adult_05', 'Adults/Male_Adult_13', 'Professions/Wood_Male_01',
              # town extras (Dec 19): two children and adults in everyday clothes, for the plaza. Dec 23 (B308, user:
              # townsfolk "should basically be unnoticed ... befitting a ranch town"): the skirt-and-heels, dress and
              # sports-jacket-and-cap people (Female_Adult_02, 11, 15, Male_Adult_17) became jeans-and-boots ones.
              'Children/Female_Child_01', 'Children/Male_Child_01', 'Adults/Female_Adult_07', 'Adults/Female_Adult_14',
              'Adults/Female_Adult_01', 'Adults/Male_Adult_02', 'Adults/Male_Adult_08', 'Adults/Male_Adult_11']
# Bright clothes muted toward dusty ranch colours: (hue from, hue to) in degrees -> new hue, saturation scale.
# Body textures only (faces and lips untouched).
MUTE = {'Female_Adult_01': [((300, 360), 210, 0.45)],     # pink blouse -> faded chambray
        'Female_Child_01': [((280, 340), 200, 0.4)]}      # magenta tee -> soft blue


def mute(im, rules):
    a = np.asarray(im.convert('RGB')).astype(np.float32) / 255
    mx, mn = a.max(2), a.min(2)
    d = mx - mn + 1e-6
    r, g, b = a[..., 0], a[..., 1], a[..., 2]
    h = np.where(mx == r, (g - b) / d % 6, np.where(mx == g, (b - r) / d + 2, (r - g) / d + 4)) * 60
    sat = d / (mx + 1e-6)
    out = a.copy()
    for (h0, h1), nh, ss in rules:
        m = (h >= h0) & (h <= h1) & (sat > 0.25) & (mx > 0.15)
        s2 = sat * ss
        # rebuild from hue nh, saturation s2, value mx
        c = mx * s2; x = c * (1 - abs((nh / 60) % 2 - 1)); m0 = mx - c
        k = int(nh // 60) % 6
        rgb = [(c, x, 0 * c), (x, c, 0 * c), (0 * c, c, x), (0 * c, x, c), (x, 0 * c, c), (c, 0 * c, x)][k]
        for i in range(3): out[..., i] = np.where(m, rgb[i] + m0, out[..., i])
    return Image.fromarray((out.clip(0, 1) * 255 + 0.5).astype(np.uint8))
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
man0 = json.load(open(os.path.join(PEOPLE, 'Data', 'people_manifest.json')))
for rel in BACKGROUND:
    name = os.path.basename(rel)
    if ONLY and name not in ONLY:
        bg[name] = man0['background'][name]; mats[f'RB_{name}'] = man0['materials'][f'RB_{name}']
        continue
    src = os.path.join(RB, 'Assets', 'Avatars', rel)
    shutil.copy(os.path.join(src, 'Export', name + '.fbx'), os.path.join(MOD, f'RB_{name}.fbx'))
    spec = {}
    for t in sorted(glob.glob(os.path.join(src, 'Textures', '*_color.tga'))):
        base = os.path.basename(t)[:-len('_color.tga')]          # e.g. f004_body
        im = Image.open(t)
        alpha = base.endswith('opacity')
        im = im.convert('RGBA' if alpha else 'RGB').resize((1024, 1024), Image.LANCZOS)
        if name in MUTE and base.endswith('_body'): im = mute(im, MUTE[name])
        fn = f'RB_{base}_col.' + ('png' if alpha else 'jpg')
        im.save(os.path.join(TEX, fn), quality=88, optimize=True)
        s = {'base': fn, 'smoothness': 0.3}
        n = t.replace('_color.tga', '_normal.tga')
        if os.path.exists(n):
            nf = f'RB_{base}_nor.png'
            Image.open(n).convert('RGB').resize((512, 512), Image.LANCZOS).save(os.path.join(TEX, nf), optimize=True)
            s['normal'] = nf
        # Rocketbox hair cards already come in back-to-back pairs: culling off made the inward copy z-fight
        # the outer one, showing flat gray patches in sunlight (B644).
        if alpha: s.update(alphaClip=0.4, doubleSided=False)
        spec[base] = s
    mats[f'RB_{name}'] = spec
    bg[name] = {'model': f'RB_{name}', 'sex': 'female' if name.lower().startswith('female') else 'male'}
for clip, rel in ({} if ONLY else CLIPS).items():
    shutil.copy(os.path.join(RB, 'Assets', 'Animations', rel), os.path.join(ANI, f'RB_{clip}.fbx'))
shutil.copy(os.path.join(RB, 'LICENSE.md'), os.path.join(PEOPLE, 'Art', 'ROCKETBOX_LICENSE.md'))
mp = os.path.join(PEOPLE, 'Data', 'people_manifest.json')
man = json.load(open(mp))
for old in [k for k in man.get('background', {}) if k not in bg]: man.get('materials', {}).pop(f'RB_{old}', None)
man['background'] = bg
man['animations'] = {k: f'RB_{k}' for k in CLIPS}
man.setdefault('materials', {}).update(mats)
json.dump(man, open(mp, 'w'), indent=1)
print('RESULT', len(bg), 'avatars', len(CLIPS), 'clips')
