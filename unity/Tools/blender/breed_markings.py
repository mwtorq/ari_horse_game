"""Paints white markings (socks, stockings, blaze, star, snip) and spot patterns into a horse coat texture.
usage: python markings.py <model.fbx> <coat_in.jpg> <coat_out.jpg> '<json spec>'"""
import bpy, sys, json, math, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from breed_rigs import RIGS
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
FBX, SRC, DST, SPEC = sys.argv[1:5]
spec = json.loads(SPEC)
R = RIGS[os.path.basename(FBX)[:-4]]
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=FBX)
arm = [o for o in bpy.data.objects if o.type == 'ARMATURE'][0]
coat = max((o for o in bpy.data.objects if o.type == 'MESH' and o.data.materials and "coat" in o.data.materials[0].name), key=lambda o: len(o.data.vertices))
me = coat.data
n = len(me.vertices)
co = np.array([list(coat.matrix_world @ v.co) for v in me.vertices])
nor = np.array([list((coat.matrix_world.to_3x3() @ v.normal).normalized()) for v in me.vertices])
gname = {g.index: g.name for g in coat.vertex_groups}
def weight(keys):
    w = np.zeros(n)
    for v in me.vertices:
        for g in v.groups:
            nm = gname[g.group]
            if any(k in nm for k in keys): w[v.index] += g.weight
    return np.clip(w, 0, 1)
bones = {b.name: (arm.matrix_world @ b.head_local, arm.matrix_world @ b.tail_local) for b in arm.data.bones}
def bone(key):
    return [v for k, v in bones.items() if key in k]
mask = np.zeros(n)
rng = np.random.default_rng(spec.get("seed", 1))
ground = co[:, 2].min()
# --- leg whites: per leg a height above the hoof sole (m). LF RF LH RH
legs = spec.get("legs")
if legs:
    for leg, h in zip(("LF", "RF", "LH", "RH"), legs):
        if h <= 0: continue
        w = weight(list(R["leg_parts"][leg]))
        z = co[:, 2] - ground
        wav = 0.025 * np.sin(np.arctan2(nor[:, 1], nor[:, 0]) * 3 + rng.uniform(0, 6))
        m = (w > 0.5) & (z < h + wav)
        # the hoof itself stays hoof-coloured: only coat above about 7 cm
        m &= z > R["hoof_clear"]
        mask = np.maximum(mask, m.astype(float))
# --- face: blaze/star/snip measured along the face from forehead (between eyes) to the nostrils
face = spec.get("face")
if face:
    (eL, _), = bone(R["eyes"][0]); (eR, _), = bone(R["eyes"][1])
    top = (np.array(eL) + np.array(eR)) / 2 + np.array([0, 0, 0.06])
    bot = np.array(bone(R["nostrils"][0])[0][0] + bone(R["nostrils"][1])[0][0]) / 2
    axis = bot - top; L = np.linalg.norm(axis); axis /= L
    hw = weight(list(R["head_parts"]))
    rel = co - top
    t = rel @ axis / L                           # 0 at forehead, 1 at nostrils
    side = np.linalg.norm(rel - np.outer(rel @ axis, axis), axis=1)
    lateral = np.abs(co[:, 0] - top[0])
    front = nor @ np.cross(axis, [1, 0, 0])     # faces away from the head (front of the face)
    kind = face.get("kind", "blaze")
    width = face.get("width", 0.035)
    if kind == "blaze":
        wid = width * (1 + 0.6 * t)              # widens towards the nose
        m = (t > -0.15) & (t < 1.05) & (lateral < wid)
    elif kind == "star":
        m = (np.abs(t - 0.05) < 0.12) & (lateral < width)
    elif kind == "stripe":
        m = (t > 0.0) & (t < 0.85) & (lateral < width * 0.55)
    elif kind == "snip":
        m = (t > 0.85) & (t < 1.15) & (lateral < width * 0.9)
    m &= hw > 0.3
    # only the front of the face (the near-midline half facing forward and up)
    up = nor[:, 2] * 0.5 - nor[:, 1]
    m &= up > -0.2
    mask = np.maximum(mask, m.astype(float))
# --- spots: appaloosa blanket over the hips, leopard all over
spots = spec.get("spots")
if spots:
    kind = spots.get("kind", "blanket")
    hip_y = np.array(bone(R["pelvis"])[0][0])[1]
    if kind == "blanket":
        y0 = hip_y - spots.get("reach", 0.55)
        # ragged edge: the line wanders with low-frequency noise over the body
        ph = rng.uniform(0, 6, 3)
        wob = 0.09 * np.sin(co[:, 2] * 9 + ph[0]) + 0.06 * np.sin(co[:, 0] * 13 + co[:, 2] * 5 + ph[1]) + 0.04 * np.sin(co[:, 2] * 23 + ph[2])
        blanket = (co[:, 1] + wob > y0) & (co[:, 2] - ground + 0.5 * wob > spots.get("low", 0.8))
        mask = np.maximum(mask, blanket.astype(float))
    centers = co[rng.choice(n, spots.get("count", 160), replace=False)]
    if kind == "blanket":
        inside = np.where(blanket)[0]
        centers = co[rng.choice(inside, min(len(inside), spots.get("count", 160)), replace=False)]
    dark = np.zeros(n)
    from scipy.spatial import cKDTree
    tr = cKDTree(centers)
    d, _ = tr.query(co)
    r = spots.get("radius", 0.035)
    rr = r * rng.uniform(0.5, 1.4, len(centers))
    d, idx = tr.query(co)
    dark = d < rr[idx]
    spotmask = dark.astype(float)
else:
    spotmask = None
# ----------------------------------------------------------- rasterize into UV space
im = Image.open(SRC).convert("RGB")
W, H = im.size
uvl = me.uv_layers.active.data
def raster(vals):
    canvas = Image.new("L", (W, H), 0)
    d = ImageDraw.Draw(canvas)
    me.calc_loop_triangles()
    for tri in me.loop_triangles:
        v = vals[list(tri.vertices)].mean()
        if v < 0.5: continue
        pts = [(uvl[l].uv[0] * W, (1 - uvl[l].uv[1]) * H) for l in tri.loops]
        d.polygon(pts, fill=255)
    return canvas
def blend(base, m_img, color, soften=2.5, keep_shade=0.6):
    m = np.asarray(m_img.filter(ImageFilter.GaussianBlur(soften)), float)[..., None] / 255
    a = np.asarray(base, float)
    # keep only the fine hair detail of the coat under the white, not its dark or light areas
    g = Image.fromarray(a.mean(axis=2).astype(np.uint8))
    lum = np.asarray(g, float) + 1; low = np.asarray(g.filter(ImageFilter.GaussianBlur(12)), float) + 1
    shade = np.clip(lum / low, 0.75, 1.25)[..., None]
    tgt = np.array(color, float)[None, None, :] * (shade ** keep_shade)
    return Image.fromarray(np.clip(a * (1 - m) + tgt * m, 0, 255).astype(np.uint8))
out = im
if mask.any():
    out = blend(out, raster(mask), spec.get("white", [236, 230, 218]))
if spotmask is not None:
    out = blend(out, raster(spotmask), spots.get("color", [70, 52, 40]), soften=1.5, keep_shade=0.4)
# variants are 1024 like the other coat variants (memory on older iPads)
if out.size[0] > 1024: out = out.resize((1024, 1024), Image.LANCZOS)
out.save(DST, quality=90)
print("RESULT markings", DST, "white verts", int(mask.sum()))
