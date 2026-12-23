"""Ray's Clothing (backlog B273): extra everyday and show looks for the two riders.

  python3 -I make_wardrobe.py <makehuman_data_dir> <unity/Assets/People>

Adds options to Data/people_manifest.json and Data/people_unity.json and writes their textures into
Art/Textures. No new meshes: every look is a new cloth texture on a garment the rider already has
(Shirt_Button, Shirt_Tee, Shirt_Sweater, Pants_Jeans, Pants_Jods, Shoes_Western), so it costs texture memory
only. Run it again after make_textures.py and make_unity_data.py, which rewrite the rider options.

Folds and seams come from the garment itself: the MakeHuman ambient occlusion map for the button top
(female_elegantsuit01, male_casualsuit02 from makehuman_system_assets, CC0), and the riders' own textures
divided by the tint make_textures.py gave them for the tee, sweater, jods and boots. A fine procedural weave
(wool, twill or denim) gives the cloth a surface at arm's length. Never a flat color.
"""
import json, os, sys
import numpy as np
from PIL import Image, ImageFilter

MH, PEOPLE = sys.argv[1], sys.argv[2]
TEX = os.path.join(PEOPLE, 'Art', 'Textures')
DATA = os.path.join(PEOPLE, 'Data')
SIZE = 1024
rng = np.random.default_rng(7)

# The tints make_textures.py used, to recover each garment's shading from the game texture.
TINT = {'Shirt_HorseTee': [0.93, 0.91, 0.86], 'Shirt_HorseSweater': [0.6, 0.47, 0.33], 'Pants_Jods': [0.8, 0.69, 0.5],
        'Shoes_Western': [0.45, 0.27, 0.14]}
BUTTON_SRC = {'F': 'clothes/female_elegantsuit01/female_elegantsuit01', 'M': 'clothes/male_casualsuit02/male_casualsuit02'}


def load(path, mode='RGB'):
    im = Image.open(path).convert(mode)
    return im.resize((SIZE, SIZE), Image.LANCZOS) if im.size != (SIZE, SIZE) else im


def recovered(tag, name):
    """Shading (about 1.0 on average) from a rider texture that was shading * tint."""
    a = np.asarray(load(os.path.join(TEX, f'Rider{tag}_{name}_col.jpg')), np.float32) / 255
    t = np.array(TINT[name], np.float32)
    g = (a / t[None, None]).mean(-1)
    m = g[g > 0.05].mean()
    return np.clip(g / m, 0, 1.6)


def button_shading(tag):
    ao = np.asarray(load(os.path.join(MH, BUTTON_SRC[tag] + '_ao.png'), 'L'), np.float32) / 255
    ao = np.asarray(Image.fromarray((ao * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.5)), np.float32) / 255
    sh = ao ** 0.7
    m = sh[sh > 0.05].mean()
    return np.clip(sh / m, 0, 1.4)


def weave(kind, amount):
    """Fine cloth surface: 1.0 on average."""
    y, x = np.mgrid[0:SIZE, 0:SIZE].astype(np.float32)
    n = rng.normal(0, 1, (SIZE, SIZE)).astype(np.float32)
    n = np.asarray(Image.fromarray(((n * 0.15 + 0.5).clip(0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.6)), np.float32) / 255 - 0.5
    if kind == 'twill':       # diagonal ribs, as on breeches and denim
        w = 0.5 * np.sin((x + y) * 2 * np.pi / 3.2) + n * 1.4
    elif kind == 'wool':      # soft felted wool of a show coat
        w = n * 1.6 + 0.25 * np.sin(x * 2 * np.pi / 2.6) * np.sin(y * 2 * np.pi / 2.6)
    elif kind == 'jersey':    # cotton knit of a tee
        w = 0.35 * np.sin(x * 2 * np.pi / 2.2) + n
    else:                     # leather grain
        w = np.asarray(Image.fromarray(((n * 2 + 0.5).clip(0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.2)), np.float32) / 255 - 0.5
        w = w * 2.2
    return 1 + amount * w


def plaid(kind, periods):
    y, x = np.mgrid[0:SIZE, 0:SIZE].astype(np.float32)
    fu, fv = (x / SIZE * periods) % 1.0, (y / SIZE * periods) % 1.0
    if kind == 'green':   # hunter green and navy flannel with a thin gold line
        a, b, line_c = np.array([0.1, 0.27, 0.15]), np.array([0.05, 0.08, 0.14]), np.array([0.72, 0.6, 0.28])
        k = ((fu < 0.48).astype(np.float32) + (fv < 0.48).astype(np.float32)) / 2
        out = a[None, None] * (1 - k[..., None]) + b[None, None] * k[..., None]
        line = ((np.abs(fu - 0.74) < 0.016) | (np.abs(fv - 0.74) < 0.016)).astype(np.float32)
        return out * (1 - line[..., None]) + line_c[None, None] * line[..., None] * 0.7
    raise ValueError(kind)


def knee_patch(tag):
    """The inner-knee grip patches of riding breeches, as a 0..1 mask in the breeches' texture space
    (Tools/people/data/knee_{F,M}.png, painted from the mesh by knee_uv_dump.py and knee_mask.py)."""
    f = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data', f'knee_{tag}.png')
    if not os.path.exists(f): return np.zeros((SIZE, SIZE), np.float32)
    return np.asarray(Image.open(f).convert('L').resize((SIZE, SIZE), Image.LANCZOS), np.float32) / 255


def data_mask(name):
    f = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'data', name)
    if not os.path.exists(f): return np.zeros((SIZE, SIZE), np.float32)
    return np.asarray(Image.open(f).convert('L').resize((SIZE, SIZE), Image.LANCZOS), np.float32) / 255


def with_boot_detail(tag, shading):
    """Boots with a dark sole and heel and a darker seam up the back of the shaft."""
    return shading * (1 - 0.6 * data_mask(f'boot_sole_{tag}.png')) * (1 - 0.15 * data_mask(f'boot_seam_{tag}.png'))


def coat_parts(tag):
    """The tailoring of a show coat or blazer on the button top (coat_mask.py): the lapels' V opening, the sewn
    lapel edges and front closure, and two buttons."""
    return (data_mask(f'coat_open_{tag}.png'), data_mask(f'coat_lines_{tag}.png'), data_mask(f'coat_buttons_{tag}.png'),
            data_mask(f'coat_lapel_{tag}.png'))


def coat_color(tag, shading, col):
    """A colored show coat: the coat cloth, its sewn edges and buttons a shade darker, and the white show shirt
    in the V of the lapels."""
    o, l, b, f = coat_parts(tag)
    c = np.array(col, np.float32)[None, None]
    cloth = c * ((1 - 0.55 * l) * (1 + 0.12 * f))[..., None] * (1 - b)[..., None] + 0.08 * b[..., None]
    shirt = np.array([0.9, 0.9, 0.88], np.float32)[None, None]
    return (cloth * (1 - o)[..., None] + shirt * o[..., None]) * shading[..., None]


def coat_neutral(tag, shading):
    """The same tailoring for the tinted city coats: edges and buttons darker, the V in the shadow of the lapels."""
    o, l, b, f = coat_parts(tag)
    return shading * (1 - 0.55 * l) * (1 + 0.12 * f) * (1 - 0.75 * b) * (1 - 0.3 * o)


def with_knees(tag, shading):
    """Breeches shading with suede knee patches: a touch darker, with a soft nap."""
    m = knee_patch(tag)
    nap = np.asarray(Image.fromarray(((rng.normal(0, 1, (SIZE, SIZE)) * 0.15 + 0.5).clip(0, 1) * 255).astype(np.uint8))
                     .filter(ImageFilter.GaussianBlur(1.0)), np.float32) / 255 - 0.5
    return shading * (1 - 0.13 * m) * (1 + 0.04 * nap * m)


def fold_normal(tag, part, shading, name):
    """A normal map from the garment's own fold shading (dark creases read as dips) plus a fine weave, so the
    cloth catches light in its folds instead of reading as flat paint. 512 px, the people normal-map cap."""
    out = os.path.join(TEX, name)
    h = Image.fromarray((np.clip(shading / 1.6, 0, 1) * 255).astype(np.uint8)).resize((512, 512), Image.LANCZOS)
    h = np.asarray(h.filter(ImageFilter.GaussianBlur(1.4)), np.float32) / 255
    k = rng.normal(0, 1, (512, 512)).astype(np.float32)
    k = np.asarray(Image.fromarray(((k * 0.15 + 0.5).clip(0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.7)), np.float32) / 255
    strength = {'boots': 5.0, 'jods': 7.0}.get(part, 8.0)
    hh = h * strength + k * (0.25 if part == 'jods' else 0.8)     # stretch breeches are smooth, not fuzzy
    if part == 'jods':
        # the patch stands a little proud, with a stitch line just inside its edge
        m = np.asarray(Image.fromarray((knee_patch(tag) * 255).astype(np.uint8)).resize((512, 512), Image.LANCZOS), np.float32) / 255
        edge = np.clip(1 - np.abs(m - 0.75) / 0.08, 0, 1)
        hh = hh + m * 1.6 - edge * 0.9
    if part == 'boots':
        seam = np.asarray(Image.fromarray((data_mask(f'boot_seam_{tag}.png') * 255).astype(np.uint8)).resize((512, 512), Image.LANCZOS), np.float32) / 255
        sole = np.asarray(Image.fromarray((data_mask(f'boot_sole_{tag}.png') * 255).astype(np.uint8)).resize((512, 512), Image.LANCZOS), np.float32) / 255
        hh = hh - seam * 1.4 + sole * 0.6
    dx = (np.roll(hh, -1, 1) - np.roll(hh, 1, 1)) * 0.5
    dy = (np.roll(hh, -1, 0) - np.roll(hh, 1, 0)) * 0.5
    n = np.stack([-dx, dy, np.ones_like(hh)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    Image.fromarray(((n * 0.5 + 0.5) * 255).astype(np.uint8), 'RGB').save(out)
    return name


def save(arr, name):
    Image.fromarray((np.clip(arr, 0, 1) * 255).astype(np.uint8), 'RGB').save(os.path.join(TEX, name), quality=90)
    return name


# id -> (category, label, meshes, material, how): every option a rider can buy at Ray's.
LOOKS = [
    # everyday
    ('greenFlannel', 'shirt', ['Shirt_Button'], 'M_Shirt_GreenFlannel', ('button', 'plaid', 'green', 0.2)),
    ('skyTee', 'shirt', ['Shirt_Tee'], 'M_Shirt_SkyTee', ('tee', 'solid', [0.45, 0.63, 0.8], 0.15)),
    ('roseTee', 'shirt', ['Shirt_Tee'], 'M_Shirt_RoseTee', ('tee', 'solid', [0.82, 0.52, 0.58], 0.15)),
    ('creamSweater', 'shirt', ['Shirt_Sweater'], 'M_Shirt_CreamSweater', ('sweater', 'solid', [0.86, 0.81, 0.7], 0.1)),
    ('blackJeans', 'pants', ['Pants_Jeans'], 'M_Pants_BlackJeans', ('jeans', 'denim', [0.17, 0.17, 0.19], 0.2)),
    # show
    ('navyShowCoat', 'shirt', ['Shirt_Button'], 'M_Shirt_NavyShowCoat', ('button', 'wool', [0.09, 0.12, 0.24], 0.22)),
    ('blackShowCoat', 'shirt', ['Shirt_Button'], 'M_Shirt_BlackShowCoat', ('button', 'wool', [0.07, 0.07, 0.075], 0.24)),
    ('hunterShowCoat', 'shirt', ['Shirt_Button'], 'M_Shirt_HunterShowCoat', ('button', 'wool', [0.1, 0.2, 0.13], 0.22)),
    ('whiteShowShirt', 'shirt', ['Shirt_Button'], 'M_Shirt_WhiteShowShirt', ('button', 'cotton', [0.9, 0.9, 0.88], 0.2)),
    ('westernShowShirt', 'shirt', ['Shirt_Button'], 'M_Shirt_WesternShowShirt', ('button', 'cotton', [0.6, 0.1, 0.12], 0.3)),
    ('whiteBreeches', 'pants', ['Pants_Jods'], 'M_Pants_WhiteBreeches', ('jods', 'twill', [0.9, 0.89, 0.85], 0.15)),
    ('grayBreeches', 'pants', ['Pants_Jods'], 'M_Pants_GrayBreeches', ('jods', 'twill', [0.5, 0.5, 0.5], 0.15)),
    ('blackTallBoots', 'shoes', ['Shoes_Western', 'Shoes_WesternShaft'], 'M_Shoes_BlackTall', ('boots', 'leather', [0.07, 0.065, 0.06], 0.55)),
]

# Sold only at Nora's Clothing in the city market (B432): a big range made as COLOR versions. Each garment
# kind gets one neutral texture per rider (cloth shading only) and every piece is a material that tints it,
# so forty pieces cost six small textures a rider, not forty (3 GB iPad, B233).
# kind -> (category, meshes, shading part, cloth, smoothness, icon)
KINDS = {
    'tee':     ('shirt', ['Shirt_Tee'], 'tee', 'jersey', 0.15, 'tee'),
    'sweater': ('shirt', ['Shirt_Sweater'], 'sweater', 'jersey', 0.1, 'sweater'),
    'shirt':   ('shirt', ['Shirt_Button'], 'button', 'jersey', 0.2, 'shirt'),
    'jacket':  ('shirt', ['Shirt_Button'], 'coat', 'wool', 0.2, 'coat'),
    'coat':    ('shirt', ['Shirt_Button'], 'coat', 'wool', 0.22, 'coat'),
    'western': ('shirt', ['Shirt_Button'], 'button', 'jersey', 0.3, 'shirt'),
    'breeches': ('pants', ['Pants_Jods'], 'jods', 'twill', 0.15, 'pants'),
    'jeans':   ('pants', ['Pants_Jeans'], 'jeans', 'twill', 0.2, 'pants'),
    'boots':   ('shoes', ['Shoes_Western', 'Shoes_WesternShaft'], 'boots', 'leather', 0.5, 'boots'),
}
NEUTRAL_GAIN = 0.7      # the neutral texture is stored darker so its highlights survive; the tint makes up for it
# (id, kind, name, price, show outfit piece, color)
CITY = [
    ('whiteTee', 'tee', 'White tee', 30, False, [0.92, 0.92, 0.9]),
    ('blackTee', 'tee', 'Black tee', 30, False, [0.1, 0.1, 0.11]),
    ('navyTee', 'tee', 'Navy tee', 30, False, [0.12, 0.17, 0.32]),
    ('forestTee', 'tee', 'Forest green tee', 30, False, [0.14, 0.33, 0.2]),
    ('sunflowerTee', 'tee', 'Sunflower tee', 30, False, [0.9, 0.72, 0.22]),
    ('lavenderTee', 'tee', 'Lavender tee', 30, False, [0.66, 0.58, 0.8]),
    ('coralTee', 'tee', 'Coral tee', 30, False, [0.9, 0.45, 0.38]),
    ('tealTee', 'tee', 'Teal tee', 30, False, [0.12, 0.5, 0.52]),
    ('charcoalSweater', 'sweater', 'Charcoal cable sweater', 60, False, [0.24, 0.25, 0.27]),
    ('navySweater', 'sweater', 'Navy cable sweater', 60, False, [0.12, 0.16, 0.3]),
    ('burgundySweater', 'sweater', 'Burgundy cable sweater', 60, False, [0.42, 0.1, 0.16]),
    ('forestSweater', 'sweater', 'Forest cable sweater', 60, False, [0.15, 0.3, 0.2]),
    ('oatmealSweater', 'sweater', 'Oatmeal cable sweater', 60, False, [0.78, 0.71, 0.6]),
    ('roseSweater', 'sweater', 'Dusty rose cable sweater', 60, False, [0.78, 0.5, 0.54]),
    ('mustardSweater', 'sweater', 'Mustard cable sweater', 60, False, [0.78, 0.58, 0.16]),
    ('blueOxford', 'shirt', 'Light blue oxford shirt', 50, False, [0.62, 0.74, 0.88]),
    ('pinkOxford', 'shirt', 'Pink oxford shirt', 50, False, [0.9, 0.68, 0.72]),
    ('sageShirt', 'shirt', 'Sage shirt', 50, False, [0.56, 0.65, 0.5]),
    ('chambrayShirt', 'shirt', 'Chambray shirt', 55, False, [0.34, 0.47, 0.64]),
    ('blackShirt', 'shirt', 'Black shirt', 50, False, [0.09, 0.09, 0.1]),
    ('camelBlazer', 'jacket', 'Camel blazer', 110, False, [0.7, 0.52, 0.3]),
    ('charcoalBlazer', 'jacket', 'Charcoal blazer', 110, False, [0.2, 0.21, 0.23]),
    ('oliveJacket', 'jacket', 'Olive field jacket', 110, False, [0.33, 0.36, 0.2]),
    ('denimJacket', 'jacket', 'Denim jacket', 110, False, [0.25, 0.37, 0.55]),
    ('redJacket', 'jacket', 'Red barn jacket', 110, False, [0.6, 0.12, 0.12]),
    ('indigoJeans', 'jeans', 'Dark indigo jeans', 45, False, [0.13, 0.18, 0.32]),
    ('lightJeans', 'jeans', 'Light wash jeans', 45, False, [0.5, 0.62, 0.76]),
    ('grayJeans', 'jeans', 'Gray jeans', 45, False, [0.4, 0.41, 0.43]),
    ('brownJeans', 'jeans', 'Brown work jeans', 45, False, [0.38, 0.27, 0.17]),
    ('brownBoots', 'boots', 'Brown paddock boots', 80, False, [0.36, 0.2, 0.1]),
    ('tanBoots', 'boots', 'Tan paddock boots', 80, False, [0.6, 0.42, 0.24]),
    ('burgundyShowCoat', 'coat', 'Burgundy show coat', 160, True, [0.3, 0.07, 0.11]),
    ('charcoalShowCoat', 'coat', 'Charcoal show coat', 160, True, [0.18, 0.19, 0.21]),
    ('royalShowCoat', 'coat', 'Royal blue show coat', 160, True, [0.1, 0.2, 0.5]),
    ('plumShowCoat', 'coat', 'Plum show coat', 160, True, [0.3, 0.12, 0.3]),
    ('brownShowCoat', 'coat', 'Brown tweed show coat', 150, True, [0.36, 0.27, 0.18]),
    ('graniteShowCoat', 'coat', 'Light gray show coat', 150, True, [0.55, 0.56, 0.58]),
    ('turquoiseWestern', 'western', 'Turquoise Western show shirt', 100, True, [0.1, 0.6, 0.62]),
    ('purpleWestern', 'western', 'Purple Western show shirt', 100, True, [0.38, 0.16, 0.52]),
    ('blackWestern', 'western', 'Black Western show shirt', 100, True, [0.08, 0.08, 0.09]),
    ('emeraldWestern', 'western', 'Emerald Western show shirt', 100, True, [0.06, 0.42, 0.24]),
    ('pinkWestern', 'western', 'Hot pink Western show shirt', 100, True, [0.86, 0.24, 0.5]),
    ('tanBreeches', 'breeches', 'Tan breeches', 65, True, [0.7, 0.58, 0.4]),
    ('beigeBreeches', 'breeches', 'Beige breeches', 65, True, [0.82, 0.74, 0.6]),
    ('navyBreeches', 'breeches', 'Navy breeches', 65, True, [0.12, 0.16, 0.3]),
    ('blackBreeches', 'breeches', 'Black breeches', 65, True, [0.09, 0.09, 0.1]),
    ('chocolateBreeches', 'breeches', 'Chocolate breeches', 65, True, [0.3, 0.2, 0.13]),
    ('oliveBreeches', 'breeches', 'Olive breeches', 65, True, [0.36, 0.38, 0.24]),
    ('brownShowBoots', 'boots', 'Dark brown show boots', 90, True, [0.2, 0.11, 0.06]),
]

man = json.load(open(os.path.join(DATA, 'people_manifest.json')))
uni = json.load(open(os.path.join(DATA, 'people_unity.json')))
made = 0
for tag, looks in (('F', LOOKS), ('M', LOOKS)):
    model = f'Rider_{tag}'
    P = f'Rider{tag}_'
    shade = {'button': button_shading(tag), 'tee': recovered(tag, 'Shirt_HorseTee'),
             'sweater': recovered(tag, 'Shirt_HorseSweater'), 'jods': with_knees(tag, recovered(tag, 'Pants_Jods')),
             'boots': with_boot_detail(tag, recovered(tag, 'Shoes_Western'))}
    jeans = np.asarray(load(os.path.join(TEX, f'{P}Pants_Jeans_col.jpg')), np.float32) / 255
    normals = {'button': f'{P}Shirt_Button_nor.png', 'jeans': f'{P}Pants_Jeans_nor.png'}
    for part in ('tee', 'sweater', 'jods', 'boots'):
        normals[part] = fold_normal(tag, part, shade[part], f'{P}Neutral_{part.capitalize()}_nor.png')
    mats = man['materials'][model]
    r = man['riders'][model]
    urider = next(x for x in uni['riders'] if x['model'] == model)
    for oid, cat, meshes, mname, (part, kind, col, smooth) in looks:
        if part == 'jeans':
            # Black denim: the jeans' own wear and seams, from their luminance, in near-black.
            g = jeans.mean(-1)
            g = g / g[g > 0.05].mean()
            arr = np.clip(g, 0, 1.8)[..., None] * np.array(col)[None, None] * weave('twill', 0.05)[..., None]
        elif kind == 'wool' and part == 'button':
            arr = coat_color(tag, shade[part] * weave('wool', 0.03), col)
        elif kind == 'plaid':
            arr = plaid(col, 22 if tag == 'F' else 34) * (shade[part] * weave('twill', 0.04))[..., None]
        else:
            surf = {'wool': ('wool', 0.03), 'cotton': ('jersey', 0.035), 'solid': ('jersey', 0.04), 'twill': ('twill', 0.018),
                    'leather': ('leather', 0.08), 'denim': ('twill', 0.05)}[kind]
            arr = (shade[part] * weave(*surf))[..., None] * np.array(col, np.float32)[None, None]
        base = save(arr, f'{P}{mname[2:]}_col.jpg'); made += 1
        spec = {'base': base, 'smoothness': smooth}
        if part in normals and os.path.exists(os.path.join(TEX, normals[part])): spec['normal'] = normals[part]
        mats[mname] = spec
        opt = {'meshes': meshes, 'material': mname, 'materialOn': meshes}
        r['options'].setdefault(cat, {})[oid] = opt
        # the Unity table (arrays only)
        urider['options'] = [o for o in urider['options'] if o['id'] != oid] + [{'category': cat, 'id': oid, **opt}]
        uni['materials'] = [m for m in uni['materials'] if not (m['model'] == model and m['name'] == mname)] + [{
            'model': model, 'name': mname, 'baseMap': base, 'normalMap': spec.get('normal', ''), 'color': [1, 1, 1, 1],
            'smoothness': smooth, 'alphaClip': 0.0, 'doubleSided': False, 'transparent': False, 'hairTint': False, 'variants': []}]

# City pieces: one neutral texture per garment kind and rider, then a tinted material per piece.
MAT = lambda oid: 'M_City_' + oid[0].upper() + oid[1:]
for old in ('CharcoalSweater', 'BurgundyShowCoat'):       # the first three city pieces had textures of their own
    for tag in ('F', 'M'):
        f = os.path.join(TEX, f'Rider{tag}_Shirt_{old}_col.jpg')
        if os.path.exists(f): os.remove(f)
for tag in ('F', 'M'):
    f = os.path.join(TEX, f'Rider{tag}_Pants_TanBreeches_col.jpg')
    if os.path.exists(f): os.remove(f)
STALE = {'M_Shirt_CharcoalSweater', 'M_Shirt_BurgundyShowCoat', 'M_Pants_TanBreeches'}
for tag in ('F', 'M'):
    model = f'Rider_{tag}'
    P = f'Rider{tag}_'
    shade = {'button': button_shading(tag), 'tee': recovered(tag, 'Shirt_HorseTee'),
             'sweater': recovered(tag, 'Shirt_HorseSweater'), 'jods': with_knees(tag, recovered(tag, 'Pants_Jods')),
             'boots': with_boot_detail(tag, recovered(tag, 'Shoes_Western'))}
    g = (np.asarray(load(os.path.join(TEX, f'{P}Pants_Jeans_col.jpg')), np.float32) / 255).mean(-1)
    shade['jeans'] = np.clip(g / g[g > 0.05].mean(), 0, 1.6)
    shade['coat'] = coat_neutral(tag, shade['button'])
    normals = {'button': f'{P}Shirt_Button_nor.png', 'jeans': f'{P}Pants_Jeans_nor.png'}
    for part in ('tee', 'sweater', 'jods', 'boots'):
        normals[part] = f'{P}Neutral_{part.capitalize()}_nor.png'
    normals['coat'] = normals['button']
    neutral = {}
    for part, cloth, amount in (('tee', 'jersey', 0.04), ('sweater', 'jersey', 0.04), ('button', 'wool', 0.03), ('coat', 'wool', 0.03),
                                ('jods', 'twill', 0.018), ('jeans', 'twill', 0.05), ('boots', 'leather', 0.08)):
        arr = (shade[part] * weave(cloth, amount) * NEUTRAL_GAIN)[..., None] * np.ones(3, np.float32)[None, None]
        neutral[part] = save(arr, f'{P}Neutral_{part.capitalize()}_col.jpg'); made += 1
    mats = man['materials'][model]
    for k in STALE: mats.pop(k, None)
    r = man['riders'][model]
    urider = next(x for x in uni['riders'] if x['model'] == model)
    uni['materials'] = [m for m in uni['materials'] if not (m['model'] == model and m['name'] in STALE)]
    for oid, kind, name, price, show, col in CITY:
        cat, meshes, part, cloth, smooth, icon = KINDS[kind]
        mname = MAT(oid)
        tint = [round(c / NEUTRAL_GAIN, 4) for c in col] + [1]
        base = neutral[part]
        if oid.endswith('ShowCoat'):
            # a show coat has the white show shirt in its V, which a tint can't keep white: its own small texture
            base = save(coat_color(tag, shade['button'] * weave('wool', 0.03), col), f'{P}City_{oid[0].upper() + oid[1:]}_col.jpg')
            tint = [1, 1, 1, 1]; made += 1
        spec = {'base': base, 'smoothness': smooth, 'color': tint}
        if part in normals and os.path.exists(os.path.join(TEX, normals[part])): spec['normal'] = normals[part]
        mats[mname] = spec
        opt = {'meshes': meshes, 'material': mname, 'materialOn': meshes}
        r['options'].setdefault(cat, {})[oid] = opt
        urider['options'] = [o for o in urider['options'] if o['id'] != oid] + [{'category': cat, 'id': oid, **opt}]
        uni['materials'] = [m for m in uni['materials'] if not (m['model'] == model and m['name'] == mname)] + [{
            'model': model, 'name': mname, 'baseMap': base, 'normalMap': spec.get('normal', ''), 'color': tint,
            'smoothness': smooth, 'alphaClip': 0.0, 'doubleSided': False, 'transparent': False, 'hairTint': False, 'variants': []}]

# The shop's list of city pieces, for Rider.Wardrobe (one source: this file).
rows = ''.join(
    f'            new Item {{ id = "{oid}", cat = "{KINDS[kind][0]}", name = "{name}", price = {price}, show = {str(show).lower()}, city = true, '
    f'icon = "{KINDS[kind][5]}", color = new Color({col[0]}f, {col[1]}f, {col[2]}f) }},\n' for oid, kind, name, price, show, col in CITY)
open(os.path.join(PEOPLE, '..', 'Rider', 'Scripts', 'WardrobeCity.cs'), 'w').write(
    '// Generated by unity/Tools/people/make_wardrobe.py (CITY list). Do not edit by hand.\n'
    'using UnityEngine;\n\nnamespace Rider\n{\n    public partial class Wardrobe\n    {\n'
    "        /// <summary>Sold only at Nora's Clothing in the city (B432): color versions of the riders' garments.</summary>\n"
    '        public static readonly Item[] CityItems =\n        {\n' + rows + '        };\n    }\n}\n')

json.dump(man, open(os.path.join(DATA, 'people_manifest.json'), 'w'), indent=1)
json.dump(uni, open(os.path.join(DATA, 'people_unity.json'), 'w'), indent=1)
print('RESULT wardrobe textures', made)
