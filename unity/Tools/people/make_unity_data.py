"""Flatten Data/people_manifest.json into Data/people_unity.json (arrays only, for Unity's JsonUtility).

  python3 -I make_unity_data.py <unity/Assets/People>
"""
import json, os, sys
PEOPLE = sys.argv[1]
m = json.load(open(os.path.join(PEOPLE, 'Data', 'people_manifest.json')))


def mat_list(model, mats):
    out = []
    for name, s in mats.items():
        col = s.get('color') or [1, 1, 1, 1]
        if len(col) == 3: col = col + [1]
        out.append({'model': model, 'name': name, 'baseMap': s.get('base') or '', 'normalMap': s.get('normal') or '',
                    'color': col, 'smoothness': s.get('smoothness', 0.3), 'alphaClip': s.get('alphaClip') or 0.0,
                    'doubleSided': bool(s.get('doubleSided')), 'transparent': bool(s.get('transparent')),
                    'hairTint': bool(s.get('hairTint')),
                    'variants': [{'id': k, 'baseMap': v} for k, v in s.get('variants', {}).items()]})
    return out


u = {'hairColors': [{'id': k, 'color': v + [1]} for k, v in m['hairColors'].items()], 'materials': [], 'riders': [],
     'townsfolk': [], 'background': [], 'animations': [{'id': k, 'model': v} for k, v in m.get('animations', {}).items()]}
for model, mats in m['materials'].items():
    u['materials'] += mat_list(model, mats)
for model, r in m['riders'].items():
    u['riders'].append({
        'model': model, 'sex': r['sex'], 'seatAnchor': r['seatAnchorUnity'],
        'defaults': [{'key': k, 'value': v} for k, v in r['defaults'].items()],
        'options': [{'category': c, 'id': i, 'meshes': o['meshes'], 'material': o['material'], 'materialOn': o['materialOn']}
                    for c, opts in r['options'].items() for i, o in opts.items()],
        'bodyPieces': [{'name': n, 'hiders': h} for n, h in r['bodyPieces'].items()],
        'conditionalHide': [{'mesh': k, 'by': v} for k, v in r.get('conditionalHide', {}).items()]})
# stroll radius (m) by job: shopkeepers stay near their door, hosts by their arena, hands and passers-by roam more
WANDER = {'stablehand': 7.0, 'farm owner': 6.0, 'background': 10.0}
def wander(role): return WANDER.get(role, 4.0 if 'host' in role else 0.0)   # shopkeepers stay behind their counters (no pathfinding in shops)
for n, t in m.get('townsfolk', {}).items():
    u['townsfolk'].append({'name': n, 'role': t['role'], 'sex': t['sex'], 'model': t['model'],
                          'place': t.get('place', 'town'), 'wander': wander(t['role'])})
for n, t in m.get('background', {}).items():
    u['background'].append({'name': n, 'role': 'background', 'sex': t['sex'], 'model': t['model'],
                           'place': 'town', 'wander': wander('background')})
u['merfolk'] = [{'name': n, 'role': t['role'], 'sex': t['sex'], 'model': t['model'], 'place': t.get('place', 'underwater'),
                 'wander': 12.0, 'look': t.get('look', '')} for n, t in m.get('merfolk', {}).items()]
json.dump(u, open(os.path.join(PEOPLE, 'Data', 'people_unity.json'), 'w'), indent=1)
print('RESULT materials', len(u['materials']), 'riders', len(u['riders']), 'townsfolk', len(u['townsfolk']), 'background', len(u['background']), 'merfolk', len(u['merfolk']))
