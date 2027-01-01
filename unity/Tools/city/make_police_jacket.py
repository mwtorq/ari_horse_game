"""Paints the mounted police officer's jacket (B2114): a navy uniform coat with a fluorescent vest over it, silver tape round
the chest and waist and over the shoulders, dark binding, a zip, and POLICE across the back. The officer wore a knitted
sweater tinted neon yellow, with the word on a flat board behind the shoulders.

    python3 -I unity/Tools/city/make_police_jacket.py        (Blender's bpy module; about 20 s)

Reads the riders' coat (object Shirt_Button of People/Art/Models/Rider_F.fbx and Rider_M.fbx, picture Rider?_Neutral_Coat_col.jpg)
and writes Assets/CityLife/Resources/CityLife/police_jacket_F.jpg and _M.jpg, in the coat's own texture layout.
"""
import os
import bpy
import numpy as np
from PIL import Image, ImageDraw, ImageFont
from scipy.ndimage import distance_transform_edt, gaussian_filter, label

A = os.path.normpath(os.path.dirname(os.path.abspath(__file__)) + '/../../Assets') + '/'
N = 1024
FONT = A + 'Fonts/Resources/GameFont/Signika-Bold.ttf'


def smooth(a, b, v):
    t = np.clip((v - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def positions(tag):
    """Where on the standing figure each point of the picture is (meters, z up, the figure facing -y)."""
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=f'{A}People/Art/Models/Rider_{tag}.fbx')
    o = bpy.data.objects['Shirt_Button']; me = o.data; M = np.array(o.matrix_world)
    w = np.array([p.co for p in me.vertices]) @ M[:3, :3].T + M[:3, 3]
    me.calc_loop_triangles(); uv = np.array([l.uv for l in me.uv_layers[0].data])
    pos = np.full((N, N, 3), np.nan)
    for t in me.loop_triangles:
        a, b, c = (np.array([uv[l][0] * N - 0.5, (1 - uv[l][1]) * N - 0.5]) for l in t.loops)
        det = (b[0] - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (b[1] - a[1])
        if abs(det) < 1e-9: continue
        x0, x1 = int(max(0, np.floor(min(a[0], b[0], c[0])))), int(min(N - 1, np.ceil(max(a[0], b[0], c[0]))))
        y0, y1 = int(max(0, np.floor(min(a[1], b[1], c[1])))), int(min(N - 1, np.ceil(max(a[1], b[1], c[1]))))
        yy, xx = np.mgrid[y0:y1 + 1, x0:x1 + 1]
        k1 = ((xx - a[0]) * (c[1] - a[1]) - (c[0] - a[0]) * (yy - a[1])) / det
        k2 = ((b[0] - a[0]) * (yy - a[1]) - (xx - a[0]) * (b[1] - a[1])) / det
        inside = (k1 >= -0.02) & (k2 >= -0.02) & (k1 + k2 <= 1.02)
        p = w[t.vertices[0]] * (1 - k1 - k2)[..., None] + w[t.vertices[1]] * k1[..., None] + w[t.vertices[2]] * k2[..., None]
        pos[y0:y1 + 1, x0:x1 + 1][inside] = p[inside]
    return pos


def paint(tag):
    pos = positions(tag)
    on = ~np.isnan(pos[..., 0])
    near = distance_transform_edt(~on, return_distances=False, return_indices=True)
    coat = np.asarray(Image.open(f'{A}People/Art/Textures/Rider{tag}_Neutral_Coat_col.jpg').convert('L').resize((N, N), Image.LANCZOS), np.float32) / 255
    shade = coat / np.median(coat[on])                                  # its folds, seams, buttons and weave
    parts, count = label(on)
    x, y, z = (np.nan_to_num(pos[..., k]) for k in range(3))
    top, low = z[on].max(), z[on].min()
    rng = np.random.default_rng(2114)
    weave = gaussian_filter(rng.standard_normal((N, N)), 0.6); weave /= weave.std()
    col = np.array([30, 36, 56.0])[None, None] * np.clip(shade, 0.35, 1.6)[..., None] * (1 + 0.06 * weave)[..., None]
    for k in range(1, count + 1):
        m = parts == k
        if m.sum() < 400: continue
        wide = abs(x[m]).max(); tall = z[m].max() - z[m].min()
        if tall < 0.25 or abs(x[m]).mean() > 0.17: continue             # the collar and the sleeves stay navy
        edge = distance_transform_edt(m)                                # in picture points
        back = y[m].mean() > 0
        px = np.median(np.hypot(np.gradient(z, axis=0)[m], np.gradient(z, axis=1)[m]))      # meters to a picture point
        rim = edge * px
        vest = m.astype(float)
        yellow = np.array([198, 214, 48.0])[None, None] * (0.60 + 0.40 * np.clip(shade, 0.3, 1.5))[..., None] * (1 + 0.035 * weave)[..., None]
        yellow *= (0.93 + 0.07 * smooth(low, low + 0.25, z))[..., None]  # a little dust toward the hem
        tape = np.zeros((N, N))
        waist, chest = low + 0.11, low + 0.235 * (top - low) / 0.5 + 0.02
        for h in (waist, chest): tape = np.maximum(tape, smooth(0.0265, 0.0245, abs(z - h)))
        over = smooth(0.0245, 0.0225, abs(abs(x) - 0.098)) * (z > chest)
        tape = np.maximum(tape, over)
        grid = 0.94 + 0.06 * np.sign(np.sin((x + z) * 2 * np.pi / 0.006) * np.sin((x - z) * 2 * np.pi / 0.006))      # the tape's fine diamonds
        silver = np.array([178, 181, 184.0])[None, None] * (grid * (0.72 + 0.28 * np.clip(shade, 0.4, 1.3)))[..., None]
        seam = np.zeros((N, N))
        for h in (waist, chest): seam = np.maximum(seam, smooth(0.0022, 0.0008, abs(abs(z - h) - 0.0265)))
        seam = np.maximum(seam, smooth(0.0022, 0.0008, abs(abs(abs(x) - 0.098) - 0.0245)) * (z > chest + 0.0265))
        face = yellow * (1 - tape[..., None]) + silver * tape[..., None]
        face *= (1 - 0.35 * seam)[..., None]
        if back:                                                        # seen from behind, the figure's +x is on the left
            W, H = 1200, 300
            t = Image.new('L', (W, H)); d = ImageDraw.Draw(t); f = ImageFont.truetype(FONT, 290)
            b = d.textbbox((0, 0), 'POLICE', font=f); d.text(((W - b[2] - b[0]) / 2, (H - b[3] - b[1]) / 2), 'POLICE', font=f, fill=255)
            bb = t.getbbox(); t = np.asarray(t.crop(bb), np.float32) / 255
            high = 0.066; wide_ = 0.255; mid = chest + 0.0265 + 0.018 + high / 2
            u = (-x / wide_ + 0.5) * t.shape[1]; v = (0.5 - (z - mid) / high) * t.shape[0]
            inside = m & (u >= 0) & (u < t.shape[1] - 1) & (v >= 0) & (v < t.shape[0] - 1)
            ink = np.zeros((N, N)); ink[inside] = t[v[inside].astype(int), u[inside].astype(int)]
            panel = smooth(0.0, 0.003, np.minimum(wide_ / 2 + 0.014 - abs(x), high / 2 + 0.012 - abs(z - mid))) * m
            navy = np.array([26, 32, 54.0])[None, None] * (0.8 + 0.2 * shade)[..., None]
            face = face * (1 - panel[..., None]) + navy * panel[..., None]
            ink = gaussian_filter(ink, 0.6)[..., None]
            face = face * (1 - ink) + np.array([214, 217, 220.0]) * ink
        else:
            zip_ = smooth(0.0075, 0.0055, abs(x)) * m                   # the zip down the front
            teeth = 0.8 + 0.5 * (np.sin(z * 2 * np.pi / 0.0045) > 0.2)
            face = face * (1 - zip_[..., None]) + np.array([34, 36, 40.0]) * (zip_ * teeth)[..., None]
        bind = smooth(0.0085, 0.0065, rim) * ~((abs(z - z[m].min()) < 0.0) & m)
        face = face * (1 - bind[..., None]) + np.array([30, 33, 42.0]) * (bind * np.clip(shade, 0.5, 1.4))[..., None]
        col = col * (1 - vest[..., None]) + face * vest[..., None]
    col = col[near[0], near[1]]                                         # the color runs on past the cloth's edge, so no seam shows
    out = A + 'CityLife/Resources/CityLife'
    os.makedirs(out, exist_ok=True)
    Image.fromarray(np.clip(col, 0, 255).astype(np.uint8)).save(f'{out}/police_jacket_{tag}.jpg', quality=93, subsampling=0)


for tag in 'FM': paint(tag)
