"""Outfit colour variants for the background townsfolk (B643, "keep improving the townsfolk": clothing variety).

Each Rocketbox body is used by 4 to 10 cast spots, so the same outfit shows up again and again in town. This makes two
more colourings of every body atlas: the clothes are found (not skin, not the black gutter), split into garments by
colour, and each garment gets a plain, everyday colour from a muted palette (navy, olive, burgundy, tan, charcoal...).
Denim stays denim with a lighter or darker wash. The shading and pattern of the original are kept.
Writes RB_<body>_v1_col.jpg / _v2_col.jpg next to the originals and adds them as material variants v1, v2 in
people_manifest.json and people_unity.json. CastPlacer gives repeated bodies different variants.
Usage (from unity/): python3 -I Tools/people/make_outfit_variants.py [preview_dir|-] [Body ...]
"""
import sys, os, json
import numpy as np
from PIL import Image
from scipy import ndimage as nd

HERE = os.path.dirname(os.path.abspath(__file__))
PEOPLE = os.path.join(HERE, '..', '..', 'Assets', 'People')
TEX = os.path.join(PEOPLE, 'Art', 'Textures')
PREVIEW = sys.argv[1] if len(sys.argv) > 1 and sys.argv[1] != '-' else None
# Optional body names after the preview dir ('-' for none): only those get (new) variants; the rest stay as they are.
ONLY = set(sys.argv[2:])

# Everyday garment colours (hue deg, saturation cap, value scale): plain and muted, nothing loud (B308).
PALETTE = [(218, 0.42, 0.80), (78, 0.38, 0.85), (352, 0.30, 0.72), (34, 0.38, 1.05), (0, 0.0, 0.70),
           (150, 0.30, 0.80), (200, 0.25, 0.95), (20, 0.45, 0.85), (45, 0.20, 1.10), (120, 0.15, 0.75)]

# Bodies whose pale worn denim matches their light blue shirt: every blue keeps its hue (wash changes only), or the worn
# spots on the jeans would take the shirt's new colour.
BLUE_AS_DENIM = {'Female_Adult_01'}

def rgb2hsv(a):
    mx, mn = a.max(2), a.min(2); d = mx - mn + 1e-6
    r, g, b = a[..., 0], a[..., 1], a[..., 2]
    h = np.where(mx == r, ((g - b) / d) % 6, np.where(mx == g, (b - r) / d + 2, (r - g) / d + 4)) * 60
    return h % 360, (mx - mn) / (mx + 1e-6), mx

def hsv2rgb(h, s, v):
    c = v * s; hp = (h % 360) / 60; x = c * (1 - np.abs(hp % 2 - 1)); m = v - c
    k = np.floor(hp).astype(int) % 6
    z = np.zeros_like(h)
    r = np.choose(k, [c, x, z, z, x, c]); g = np.choose(k, [x, c, c, x, z, z]); b = np.choose(k, [z, z, x, c, c, x])
    return np.stack([r + m, g + m, b + m], -1)

def skin_ref(head):
    """Skin colour from the middle of the face part of the head atlas (its most common bright warm colour)."""
    h, s, v = rgb2hsv(head)
    m = (h < 45) & (s > 0.15) & (s < 0.65) & (v > 0.35)
    return np.median(head[m], 0) if m.sum() > 500 else np.array([0.8, 0.6, 0.5])

def garments(a, cloth, k=5, seed=1):
    """Split cloth pixels into colour groups (k-means on a blurred image, hue-heavy), one label per garment colour."""
    blur = np.stack([nd.gaussian_filter(a[..., i], 3) for i in range(3)], -1)
    h, s, v = rgb2hsv(blur)
    f = np.stack([np.cos(np.radians(h)) * s * 2, np.sin(np.radians(h)) * s * 2, v * 0.6], -1)
    X = f[cloth]
    rng = np.random.default_rng(seed)
    sub = X[rng.choice(len(X), min(20000, len(X)), replace=False)]
    C = sub[rng.choice(len(sub), k, replace=False)]
    for _ in range(25):
        lab = np.argmin(((sub[:, None] - C[None]) ** 2).sum(2), 1)
        C = np.array([sub[lab == i].mean(0) if (lab == i).any() else C[i] for i in range(k)])
    full = np.full(a.shape[:2], -1)
    full[cloth] = np.argmin(((X[:, None] - C[None]) ** 2).sum(2), 1)
    return full

def variant(a, labels, which, body_seed, skin_rgb, all_blue_denim=False):
    h, s, v = rgb2hsv(a)
    out = a.copy()
    rng = np.random.default_rng(body_seed * 10 + which)
    picks = rng.permutation(len(PALETTE))
    # Groups with the same hue and saturation are one garment in light and shade: decide on them together.
    stats = {}
    for gi in range(labels.max() + 1):
        m = labels == gi
        if m.sum() < 400: continue
        ch = np.degrees(np.arctan2(np.sin(np.radians(h[m])).mean(), np.cos(np.radians(h[m])).mean())) % 360
        stats[gi] = (ch, float(np.median(s[m])))
    parent = {g: g for g in stats}
    def root(g):
        while parent[g] != g: g = parent[g]
        return g
    gs = list(stats)
    for i in range(len(gs)):
        for j in range(i + 1, len(gs)):
            (h1, s1), (h2, s2) = stats[gs[i]], stats[gs[j]]
            dh = abs((h1 - h2 + 180) % 360 - 180)
            if (dh < 20 or min(s1, s2) < 0.1) and abs(s1 - s2) < 0.1: parent[root(gs[j])] = root(gs[i])
    merged = {}
    for g in gs: merged.setdefault(root(g), []).append(g)
    for gi, members in enumerate(merged.values()):
        m = np.isin(labels, members)
        ch = np.degrees(np.arctan2(np.sin(np.radians(h[m])).mean(), np.cos(np.radians(h[m])).mean())) % 360
        cs, cv = np.median(s[m]), np.median(v[m])
        if cs < 0.1 and cv > 0.72: continue           # white and pale gray (shoes, collars, socks) stay as they are
        # Skin-coloured cloth (khaki, tan) stays: parts of it read as skin, and recolouring the rest would leave patches.
        if np.sqrt(((np.median(a[m], 0) - skin_rgb) ** 2).sum()) < 0.24: continue
        # Warm earth tones (khaki, tan, brown leather) only get a lighter or darker shade: their highlights match skin,
        # so a full recolour would leave skin-coloured patches in the garment.
        earth = 12 <= ch <= 50 and 0.12 <= cs <= 0.6
        if earth:
            k = 0.8 if which == 1 else 1.12
            nh, ns, nv = h[m] + (6 if which == 1 else -5), s[m] * 0.92, np.clip(v[m] * k, 0, 1)
        elif 180 <= ch <= 260 and cs > 0.08 and (cv < 0.62 or all_blue_denim):   # denim: keep the blue, change the wash
            k = 0.82 if which == 1 else 1.12
            nh, ns, nv = h[m], s[m], np.clip(v[m] * k, 0, 1)
        else:
            th, scap, vk = PALETTE[picks[gi % len(PALETTE)]]
            if cv < 0.12: vk = 1.0 + 0.5 * (which - 1.5)   # near-black stays dark, a little lighter or darker
            nh = th + ((h[m] - ch + 180) % 360 - 180) * 0.25
            # Saturation: pale or gray garments get only a light tint; coloured ones keep their own spread, capped.
            target = min(scap, 0.18) if cs < 0.12 else min(max(cs, 0.12), scap)
            ns = np.clip(s[m] - cs + target, 0, scap + 0.08) if scap > 0 else s[m] * 0.15
            nv = np.clip(v[m] * vk, 0, 1)
        out[m] = hsv2rgb(nh, ns, nv)
    # feather the seams between groups so there are no hard steps inside a garment
    return out

man_p = os.path.join(PEOPLE, 'Data', 'people_manifest.json'); uni_p = os.path.join(PEOPLE, 'Data', 'people_unity.json')
man = json.load(open(man_p)); uni = json.load(open(uni_p))
previews = []
for bi, (name, info) in enumerate(sorted(man['background'].items())):
    if ONLY and name not in ONLY: continue
    model = info['model']
    specs = man['materials'].get(model, {})
    body = next((k for k in specs if k.endswith('_body')), None); head = next((k for k in specs if k.endswith('_head')), None)
    if body is None: continue
    bp = os.path.join(TEX, specs[body]['base'])
    a = np.asarray(Image.open(bp).convert('RGB')).astype(np.float32) / 255
    hd = np.asarray(Image.open(os.path.join(TEX, specs[head]['base'])).convert('RGB')).astype(np.float32) / 255 if head else a
    ref = skin_ref(hd)
    hh, ss, vv = rgb2hsv(a)
    dist = np.sqrt(((a - ref) ** 2).sum(2))
    # Skin: warm hue 5-28 deg with real saturation (measured on these atlases: 15-22 deg, 0.28-0.40, bright), or very
    # close to the face colour. Beige and tan cloth sits at 30-42 deg and about 0.19 saturation, so it stays cloth.
    skin = ((hh > 5) & (hh < 28) & (ss > 0.2) & (ss < 0.62) & (vv > 0.35) & ~((ss < 0.25) & (vv < 0.6))) | (dist < 0.1)
    skin = nd.binary_opening(skin, iterations=1); skin = nd.binary_dilation(skin, iterations=4)
    gutter = vv < 0.04
    # Skin areas are solid; skin-coloured folds in a khaki shirt are scattered. Keep only pixels where most of the
    # neighbourhood (about 12 px) is skin, so a shirt is never recoloured in patches.
    skin = (nd.gaussian_filter(skin.astype(np.float32), 8.0) > 0.75) & ~gutter
    skin = nd.binary_dilation(skin, iterations=3)
    cloth = ~skin & ~gutter
    # Only solid garment areas: specks along hands and seams stay as they are, so no skin pixel gets a garment colour.
    core = nd.binary_erosion(cloth, iterations=4)
    lab, n = nd.label(core)
    if n:
        sizes = nd.sum(core, lab, range(1, n + 1))
        core = np.isin(lab, np.nonzero(sizes > 3000)[0] + 1)
    cloth = nd.binary_dilation(core, iterations=3) & cloth & ~nd.binary_dilation(skin, iterations=3)
    labels = garments(a, cloth, seed=bi + 1)
    # Smooth the garment groups (local majority over about 10 px), so shading inside a garment never splits it into
    # two colours, while garments that touch in the atlas keep their own groups.
    k = labels.max() + 1
    votes = np.stack([nd.gaussian_filter((labels == g).astype(np.float32), 5.0) for g in range(k)], -1)
    labels = np.where(cloth, votes.argmax(-1), -1)
    # Small islands of one group inside another (worn spots on jeans, folds) join the group around them.
    small = np.zeros(labels.shape, bool)
    for g in range(k):
        lab, n = nd.label(labels == g)
        if n:
            sz = nd.sum(np.ones_like(lab), lab, range(1, n + 1))
            small |= np.isin(lab, np.nonzero(sz < 3000)[0] + 1)
    keep = cloth & ~small
    if keep.any() and small.any():
        _, (iy, ix) = nd.distance_transform_edt(~keep, return_indices=True)
        labels = np.where(small, labels[iy, ix], labels)
    vs = {}
    tiles = [a]
    for which in (1, 2):
        skin_rgb = np.median(a[skin & ~gutter], 0) if (skin & ~gutter).sum() > 500 else ref
        o = variant(a, labels, which, bi + 1, skin_rgb, name in BLUE_AS_DENIM)
        # soften the switch between garment groups and the original near their edges
        mm = nd.gaussian_filter(cloth.astype(np.float32), 1.0)[..., None]
        o = a * (1 - mm) + o * mm
        fn = specs[body]['base'].replace('_body_col', f'_body_v{which}_col')
        Image.fromarray((o.clip(0, 1) * 255 + 0.5).astype(np.uint8)).save(os.path.join(TEX, fn), quality=88)
        vs[f'v{which}'] = fn; tiles.append(o)
    specs[body]['variants'] = vs
    for s in uni['materials']:
        if s['model'] == model and s['name'] == body:
            s['variants'] = [{'id': k, 'baseMap': v} for k, v in vs.items()]
    previews.append((name, tiles, skin))
    print(name, 'skin', round(float(skin.mean()), 3), 'cloth', round(float(cloth.mean()), 3), '->', ', '.join(vs.values()))
json.dump(man, open(man_p, 'w'), indent=1)
json.dump(uni, open(uni_p, 'w'), indent=1)
if PREVIEW:
    os.makedirs(PREVIEW, exist_ok=True)
    for name, tiles, skin in previews:
        row = [Image.fromarray((t.clip(0, 1) * 255).astype(np.uint8)).resize((256, 256)) for t in tiles]
        row.append(Image.fromarray((skin * 255).astype(np.uint8)).convert('RGB').resize((256, 256)))
        c = Image.new('RGB', (256 * len(row), 256))
        for i, r in enumerate(row): c.paste(r, (i * 256, 0))
        c.save(os.path.join(PREVIEW, name + '.jpg'))
