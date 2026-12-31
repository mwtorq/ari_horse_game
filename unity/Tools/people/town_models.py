"""Point the 18 named townsfolk at their Rocketbox bodies (B1450, Dec 31: "Rebuild them on city models").

  python3 -I town_models.py <unity/Assets/People>

Run after prep_rocketbox.py. Reads the TOWN table in prep_rocketbox.py and the material specs it wrote to
people_manifest.json, then patches people_unity.json in place: each named person's model, and the material
entries of those models. Nothing else in people_unity.json is touched (never regenerate that file whole).
"""
import ast, json, os, re, sys
PEOPLE = sys.argv[1]
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'prep_rocketbox.py')).read()
TOWN = ast.literal_eval(re.search(r"^TOWN = (\{.*?\})", src, re.S | re.M).group(1))
man = json.load(open(os.path.join(PEOPLE, 'Data', 'people_manifest.json')))
up = os.path.join(PEOPLE, 'Data', 'people_unity.json')
d = json.load(open(up))
models = {'RB_' + os.path.basename(r) for r in TOWN.values()}
d['materials'] = [m for m in d['materials'] if m['model'] not in models]
for model in sorted(models):
    for name, s in man['materials'][model].items():
        d['materials'].append({'model': model, 'name': name, 'baseMap': s['base'], 'normalMap': s.get('normal', ''),
                               'color': [1, 1, 1, 1], 'smoothness': s.get('smoothness', 0.3),
                               'alphaClip': s.get('alphaClip', 0.0), 'doubleSided': s.get('doubleSided', False),
                               'transparent': False, 'hairTint': False, 'variants': []})
n = 0
for t in d['townsfolk']:
    if t['name'] in TOWN:
        t['model'] = 'RB_' + os.path.basename(TOWN[t['name']]); n += 1
json.dump(d, open(up, 'w'), indent=1)
print('RESULT', n, 'townsfolk on', len(models), 'models')
