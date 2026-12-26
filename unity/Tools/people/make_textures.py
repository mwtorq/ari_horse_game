"""Turn MakeHuman source textures into the game's textures and write the material table.

  python3 -I make_textures.py <build_dir> <makehuman_data_dir> <unity/Assets/People>

Creates the outfit looks the spec asks for that MakeHuman does not ship: red and blue plaid
shirts, a tee with a rearing horse, a sweater with a horse, tan jods and brown leather boots.
Shading and folds come from the original texture's luminance, so the cloth keeps its detail.
"""
import json, os, sys
import numpy as np
from PIL import Image, ImageFilter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import horse_prints as hp

BUILD, MH, PEOPLE = sys.argv[1], sys.argv[2], sys.argv[3]
TEX = os.path.join(PEOPLE, 'Art', 'Textures'); os.makedirs(TEX, exist_ok=True)

HAIR_COLORS = {'brown': [0.24, 0.15, 0.09], 'black': [0.035, 0.03, 0.028], 'blonde': [0.78, 0.62, 0.38],
               'red': [0.5, 0.215, 0.095]}


def load(rel):
    return Image.open(os.path.join(MH, rel))


def fit(im, size):
    if max(im.size) > size:
        im = im.resize((size, size) if im.size[0] == im.size[1] else
                       (size, int(im.size[1] * size / im.size[0])), Image.LANCZOS)
    return im


def shading(im, blur=0, mean_to=1.0):
    g = np.asarray(im.convert('L').filter(ImageFilter.GaussianBlur(blur)) if blur else im.convert('L'), np.float32) / 255
    m = g[g > 0.02].mean() if (g > 0.02).any() else 0.5
    return np.clip(g / max(m, 1e-3) * mean_to, 0, 1.6)


def tint(sh, rgb):
    return np.clip(sh[..., None] * np.array(rgb, np.float32)[None, None], 0, 1)


def save_rgb(arr, name, q=90):
    Image.fromarray((np.clip(arr, 0, 1) * 255).astype(np.uint8), 'RGB').save(os.path.join(TEX, name), quality=q)
    return name


def save_png(im, name):
    im.save(os.path.join(TEX, name), optimize=True)
    return name


def bleed(a, it=6):
    """Push opaque hair colour into the transparent texels so alpha-clipped edges never show dark fringes."""
    rgb, al = a[..., :3].copy(), a[..., 3]
    known = (al > 0.5).astype(np.float32)
    if known.min() > 0.5: return a
    acc, w = rgb * known[..., None], known.copy()
    for _ in range(it):
        img = Image.fromarray((np.clip(np.dstack([acc, w]), 0, 1) * 255).astype(np.uint8), 'RGBA').filter(ImageFilter.BoxBlur(4))
        b = np.asarray(img, np.float32) / 255
        fill = b[..., :3] / np.maximum(b[..., 3:], 1e-3)
        m = (w < 0.5) & (b[..., 3] > 0.01)
        acc[m] = fill[m]; w[m] = 1.0
    mean = rgb[known > 0.5].mean(0) if (known > 0.5).any() else np.array([0.3, 0.2, 0.1])
    acc[w < 0.5] = mean
    out = a.copy(); out[..., :3] = np.where(known[..., None] > 0.5, rgb, acc)
    return out


def plaid(w, h, kind, periods=22):
    """periods = checks across the texture; pick it so the checks are about 5 cm on the body."""
    y, x = np.mgrid[0:h, 0:w].astype(np.float32)
    u, v = x / w * periods, y / h * periods
    fu, fv = u % 1.0, v % 1.0
    if kind == 'red':  # red and black buffalo check with thin dark lines
        base = np.array([0.55, 0.06, 0.06]); dark = np.array([0.08, 0.05, 0.05])
        bu, bv = (fu < 0.5).astype(np.float32), (fv < 0.5).astype(np.float32)
        k = (bu + bv) / 2
        out = base[None, None] * (1 - k[..., None]) + dark[None, None] * k[..., None]
        line = ((np.abs(fu - 0.75) < 0.03) | (np.abs(fv - 0.75) < 0.03)).astype(np.float32)
        out = out * (1 - 0.5 * line[..., None])
    else:  # navy and mid blue tartan with white lines
        navy = np.array([0.08, 0.12, 0.28]); mid = np.array([0.28, 0.38, 0.6]); white = np.array([0.85, 0.86, 0.88])
        bu, bv = (fu < 0.42).astype(np.float32), (fv < 0.42).astype(np.float32)
        k = (bu + bv) / 2
        out = mid[None, None] * (1 - k[..., None]) + navy[None, None] * k[..., None]
        line = ((np.abs(fu - 0.7) < 0.014) | (np.abs(fv - 0.7) < 0.014)).astype(np.float32)
        out = out * (1 - line[..., None]) + white[None, None] * line[..., None] * 0.6
    return out.astype(np.float32)


def add_print(arr, region, poly, rgb, scale=0.9, knit=None):
    if not region: return arr
    h, w = arr.shape[:2]
    u0, v0, u1, v1 = region[:4]
    x0, x1 = int(u0 * w), int(u1 * w); y0, y1 = int((1 - v1) * h), int((1 - v0) * h)
    size = int(min(x1 - x0, y1 - y0) * scale)
    if size < 8: return arr
    m = np.asarray(hp.draw(poly, size, (255, 255, 255, 255)).split()[3], np.float32) / 255
    if region[5] < 0: m = m[::-1]
    cx, cy = (x0 + x1) // 2, (y0 + y1) // 2 - int(size * 0.05)
    xs, ys = cx - size // 2, cy - size // 2
    sl = arr[ys:ys + size, xs:xs + size]
    m = m[:sl.shape[0], :sl.shape[1]]
    col = np.array(rgb, np.float32)[None, None]
    if knit is not None:
        col = col * knit[ys:ys + size, xs:xs + size][:m.shape[0], :m.shape[1], None]
    sl[:] = sl * (1 - m[..., None]) + col * m[..., None]
    return arr


def paint_nails(im, tris):
    """Nail beds a touch lighter and pinker than the fingertip skin, with a fine darker edge (hands pass, Dec 23)."""
    if not tris:
        return im
    from PIL import ImageDraw
    W, H = im.size
    m = Image.new('L', (W, H), 0); d = ImageDraw.Draw(m)
    for t in tris:
        d.polygon([(u * W, (1 - v) * H) for u, v in t], fill=255)
    m = m.filter(ImageFilter.MaxFilter(3))
    edge = np.asarray(m.filter(ImageFilter.MaxFilter(3)), np.float32) / 255 - np.asarray(m, np.float32) / 255
    inner = np.asarray(m.filter(ImageFilter.GaussianBlur(0.8)), np.float32)[..., None] / 255
    a = np.asarray(im, np.float32)
    nail = a * 0.72 + np.array([236, 196, 190], np.float32) * 0.28
    a = a * (1 - inner * 0.7) + nail * inner * 0.7
    a = a * (1 - edge[..., None] * 0.18)
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8))


materials = {}
for tag in ('F', 'M'):
    man = json.load(open(os.path.join(BUILD, f'rider_{tag}_build.json')))
    src = man['textureSources']
    P = f'Rider{tag}_'
    mats = {}
    def nrm(key):
        n = src[key].get('normalmapTexture')
        return save_png(fit(load(n).convert('RGB'), 512), f'{P}{key[:-1]}_nor.png') if n else None
    # skin variants (the game swaps M_Skin's base map)
    skins = {}
    for k in ('white', 'black'):
        im = fit(load(src[f'Skin{tag}_{k}']['diffuseTexture']).convert('RGB'), 1024)
        im = paint_nails(im, man.get('nailUV', []))
        skins[k] = save_rgb(np.asarray(im, np.float32) / 255, f'{P}Skin_{k}_col.jpg')
    mats['M_Skin'] = {'base': skins['white'], 'smoothness': 0.38, 'variants': skins}
    mats['M_Cornea'] = {'base': None, 'color': [1, 1, 1, 0.06], 'transparent': True, 'smoothness': 0.96}
    mats['M_Eyes'] = {'base': save_png(fit(load(src[f'Eyes{tag}']['diffuseTexture']).convert('RGB'), 512), f'{P}Eyes_col.png'), 'smoothness': 0.85}
    for part in ('Eyebrows', 'Eyelashes'):
        im = fit(load(src[f'{part}{tag}']['diffuseTexture']).convert('RGBA'), 512)
        mats[f'M_{part}'] = {'base': save_png(im, f'{P}{part}_col.png'), 'alphaClip': 0.3, 'doubleSided': True, 'smoothness': 0.2}
    for opt, od in man['options']['hair'].items():
        mesh, mname = od['meshes'][0], od['material']
        im = fit(load(src[f'{mesh}{tag}']['diffuseTexture']).convert('RGBA'), 1024)
        a = bleed(np.asarray(im, np.float32) / 255)
        g = a[..., :3].mean(-1); op = a[..., 3] > 0.5
        mval = g[op].mean() if op.any() else g.mean()
        g = np.clip(0.8 * (g / max(mval, 1e-3)) ** 0.3, 0, 1.1)
        out = np.dstack([g, g, g, a[..., 3]]) if a[..., 3].min() < 0.99 else np.dstack([g, g, g, np.ones_like(g)])
        img = Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8), 'RGBA')
        has_alpha = a[..., 3].min() < 0.99
        mats[mname] = {'base': save_png(img, f'{P}{mesh}_col.png'), 'normal': nrm(f'{mesh}{tag}'),
                       'alphaClip': 0.4 if has_alpha else None, 'doubleSided': True, 'smoothness': 0.35, 'hairTint': True}
    # shirts
    btn = load(src[f'Shirt_Button{tag}']['diffuseTexture']).convert('RGB'); btn = fit(btn, 1024)
    sh = shading(btn, blur=5, mean_to=0.95); h, w = sh.shape
    # Both free shirts come painted (the girl's with pinstripes; the boy's as a tee with a round logo and bright bands
    # down the arms), which showed through the checks. Plain cloth instead, with a fine twill and, on the girl's, the
    # soft shade of the folds from the model's own shadow map. Her buttons are real ones (make_collar.py).
    y, x = np.mgrid[0:h, 0:w].astype(np.float32)
    sh = 0.9 + 0.02 * np.sin((x + y) * 2 * np.pi / 3.2)
    if tag == 'F':
        ao = src[f'Shirt_Button{tag}']['diffuseTexture'].replace('_diffuse', '_ao')
        sh = sh * np.clip(shading(fit(load(ao), 1024), blur=1.5) ** 0.7, 0.25, 1.1)
    for kind, mname in (('red', 'M_Shirt_RedPlaid'), ('blue', 'M_Shirt_BluePlaid')):
        arr = plaid(w, h, kind, 22 if tag == 'F' else 34) * sh[..., None]
        mats[mname] = {'base': save_rgb(arr, f'{P}{mname[2:]}_col.jpg'), 'normal': nrm(f'Shirt_Button{tag}'), 'smoothness': 0.18}
    tee = fit(load(src[f'Shirt_Tee{tag}']['diffuseTexture']).convert('RGB'), 1024)
    arr = tint(shading(tee, blur=2, mean_to=0.95), [0.93, 0.91, 0.86])
    mats['M_Shirt_HorseTee'] = {'base': save_rgb(arr, f'{P}Shirt_HorseTee_col.jpg'), 'smoothness': 0.15}
    sw = fit(load(src[f'Shirt_Sweater{tag}']['diffuseTexture']).convert('RGB'), 1024)
    knit = shading(sw, 0, 1.0)
    arr = tint(knit, [0.6, 0.47, 0.33])
    mats['M_Shirt_HorseSweater'] = {'base': save_rgb(arr, f'{P}Shirt_HorseSweater_col.jpg'), 'smoothness': 0.1}
    mats['M_Print_RearingHorse'] = {'base': save_png(hp.draw(hp.REARING, 512, (84, 54, 31, 255), scale=0.92), 'Print_RearingHorse_col.png'),
                                    'alphaClip': 0.5, 'smoothness': 0.1}
    mats['M_Print_HorseHead'] = {'base': save_png(hp.draw(hp.HEAD, 512, (232, 220, 192, 255), scale=0.9), 'Print_HorseHead_col.png'),
                                 'alphaClip': 0.5, 'smoothness': 0.05}
    # pants
    j = fit(load(src[f'Pants_Jeans{tag}']['diffuseTexture']).convert('RGB'), 1024)
    mats['M_Pants_Jeans'] = {'base': save_rgb(np.asarray(j, np.float32) / 255, f'{P}Pants_Jeans_col.jpg'), 'normal': nrm(f'Pants_Jeans{tag}'), 'smoothness': 0.2}
    jo = fit(load(src[f'Pants_Jods{tag}']['diffuseTexture']).convert('RGB'), 1024)
    mats['M_Pants_Jods'] = {'base': save_rgb(tint(shading(jo, 1, 0.95), [0.8, 0.69, 0.5]), f'{P}Pants_Jods_col.jpg'), 'smoothness': 0.15}
    s_ = fit(load(src[f'Pants_Shorts{tag}']['diffuseTexture']).convert('RGB'), 1024)
    mats['M_Pants_Shorts'] = {'base': save_rgb(np.asarray(s_, np.float32) / 255, f'{P}Pants_Shorts_col.jpg'), 'normal': nrm(f'Pants_Shorts{tag}'), 'smoothness': 0.2}
    # boots: brown leather
    for mesh, rgb in (('Shoes_English', [0.34, 0.2, 0.11]), ('Shoes_Western', [0.45, 0.27, 0.14])):
        b = fit(load(src[f'{mesh}{tag}']['diffuseTexture']).convert('RGB'), 1024)
        mats[f'M_{mesh}'] = {'base': save_rgb(tint(shading(b, 0, 0.9), rgb), f'{P}{mesh}_col.jpg'), 'normal': nrm(f'{mesh}{tag}'), 'smoothness': 0.45}
    materials[f'Rider_{tag}'] = mats

DATA = os.path.join(PEOPLE, 'Data'); os.makedirs(DATA, exist_ok=True)
riders = {}
for tag in ('F', 'M'):
    man = json.load(open(os.path.join(BUILD, f'rider_{tag}_build.json')))
    riders[f'Rider_{tag}'] = {k: man[k] for k in ('sex', 'bodyPieces', 'options', 'conditionalHide', 'defaults', 'seatAnchorUnity')}
out = {'hairColors': HAIR_COLORS, 'riders': riders, 'materials': materials}
prev = os.path.join(DATA, 'people_manifest.json')
if os.path.exists(prev):
    old = json.load(open(prev))
    for k in ('townsfolk', 'background', 'animations'):
        if k in old: out[k] = old[k]
    out['materials'] = {**old.get('materials', {}), **materials}
json.dump(out, open(prev, 'w'), indent=1)
print('RESULT textures', len(os.listdir(TEX)), 'size MB', round(sum(os.path.getsize(os.path.join(TEX, f)) for f in os.listdir(TEX)) / 1e6, 1))
