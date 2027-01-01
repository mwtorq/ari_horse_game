"""Seasonal tree colors that read from the normal camera distance (backlog B437).

  python3 -I make_season_trees.py <unity/Assets>

Rider.Seasons gives a share of the broadleaf trees one of these instead of the one shared leaf atlas, so a fall
wood is a mix of scarlet, gold and late green trees, and in spring some trees are in full blossom. Far trees are
drawn from the world's impostor atlas (Tools/world/build_world_art.py: 4 x 4 tiles of 512 px, kind i's side view at
column i % 4, row i // 4, its top view two rows lower), which never changed with the seasons, so it gets a copy per
season too, recolored kind by kind to match the near trees. All written into Rider/Resources/Seasons as *_atlas.png
(RiderImportRules: alpha-tested, coverage kept in the mips). Clear pixels take the leaves' mean color, because far
trees are drawn from small mips, where clear pixels blend in.
"""
import os, sys
import numpy as np
from PIL import Image

A = sys.argv[1]
OUT = os.path.join(A, 'Rider', 'Resources', 'Seasons'); os.makedirs(OUT, exist_ok=True)
SNOW = np.array([233, 238, 245]) / 255
LW = np.array([0.3, 0.59, 0.11])


def tiling_noise(n, scale, seed):
    """Smooth noise that tiles (made in frequency space), 0..1."""
    r = np.random.default_rng(seed)
    f = np.fft.fftfreq(n)[:, None] ** 2 + np.fft.fftfreq(n)[None, :] ** 2
    spec = (r.normal(size=(n, n)) + 1j * r.normal(size=(n, n))) * np.exp(-f * (n / scale) ** 2)
    x = np.real(np.fft.ifft2(spec))
    return (x - x.min()) / (np.ptp(x) or 1)


def recolor(rgb, solid, colors, mix, seed, keep_green=0.0):
    """Moves leaf pixels to a blend of target colors by their brightness: each pixel keeps its light and shade
    (relative to the mean leaf), takes a color picked by smooth noise from `colors`, and keeps keep_green of the
    original green where a second noise says the leaf has not turned yet."""
    H, W = rgb.shape[:2]
    n = max(H, W)
    lum = (rgb * LW).sum(-1, keepdims=True)
    rel = lum / max(float(lum[solid].mean()), 1e-3)
    pick = tiling_noise(n, mix, seed)[:H, :W]
    cols = np.array(colors)
    idx = pick * (len(cols) - 1)
    lo = np.floor(idx).astype(int); fr = (idx - lo)[..., None]
    hi = np.minimum(lo + 1, len(cols) - 1)
    tgt = cols[lo] * (1 - fr) + cols[hi] * fr
    out = np.clip(tgt * rel, 0, 1)
    if keep_green > 0:
        g = np.clip((tiling_noise(n, mix * 0.7, seed + 1)[:H, :W] - (1 - keep_green)) / 0.12, 0, 1)[..., None]
        out = out * (1 - g) + rgb * g
    return out


def bleed(a, solid):
    a[~solid, :3] = a[solid, :3].mean(0)
    return a


def calm(a, sat, val):
    """Fall leaves as they really are, a step duller and darker (B1984): build 3756's sunlit crowns drew neon yellow and
    lime. Keeps alpha."""
    lum = (a[..., :3] * np.array([0.30, 0.59, 0.11])).sum(-1, keepdims=True)
    return np.concatenate([np.clip((lum + (a[..., :3] - lum) * sat) * val, 0, 1), a[..., 3:]], -1)


CALM = {'world_leaf_autumn_atlas': (0.80, 0.90), 'leaf_fall_late_atlas': (0.78, 0.90), 'leaf_fall_red_atlas': (0.80, 0.96)}


def blossom(rgb, solid, share, seed, scale_petal=220, scale_bough=5):
    """White and pale pink flower clusters over about `share` of the leaves (some boughs only)."""
    H, W = rgb.shape[:2]
    n = max(H, W)
    bough = tiling_noise(n, scale_bough, seed)[:H, :W]
    petal = tiling_noise(n, scale_petal, seed + 1)[:H, :W]
    pink = tiling_noise(n, 20, seed + 2)[:H, :W, None]
    cut = np.quantile(bough[solid], 1 - min(0.98, share * 1.6))
    on = np.clip((bough - cut) / 0.12, 0, 1)
    bloom = np.clip((petal - (1.0 - 0.56 * on)) / 0.03, 0, 1)[..., None] * 0.92
    flower = np.array([0.98, 0.96, 0.94]) * (1 - pink) + np.array([0.98, 0.78, 0.85]) * pink
    return rgb * (1 - bloom) + flower * bloom, float(bloom[solid].mean())


# Fall colors (linear 0..1 at the mean leaf's brightness, so shade stays shade).
SCARLET = [[0.66, 0.14, 0.07], [0.54, 0.09, 0.06], [0.74, 0.26, 0.07], [0.46, 0.11, 0.09]]
GOLD = [[0.86, 0.6, 0.12], [0.78, 0.46, 0.1], [0.9, 0.7, 0.2]]
LATE = [[0.46, 0.50, 0.19], [0.68, 0.55, 0.19], [0.36, 0.46, 0.20]]      # was an acid yellow-green in the sun (161,157,20 in build 3748)
EMBER = [[0.85, 0.36, 0.08], [0.74, 0.22, 0.08], [0.88, 0.5, 0.12]]
# The gold trees' leaves (most of a fall wood), from clear gold through amber to a few coppery sprays. They used to be
# build_world_art.autumn_atlas's three flat hues, whose borders ran straight through leaves (B1984).
AMBER = [[0.80, 0.58, 0.17], [0.62, 0.25, 0.08], [0.78, 0.47, 0.12], [0.84, 0.62, 0.20], [0.70, 0.33, 0.09], [0.80, 0.52, 0.13]]

leaf = np.asarray(Image.open(os.path.join(A, 'Ranch/Art/Textures/foliage_leaf_atlas.png')).convert('RGBA'), np.float32) / 255
solid = leaf[..., 3] > 0.5
for name, cols, keep, seed in (('leaf_fall_red_atlas', SCARLET, 0.0, 41), ('leaf_fall_late_atlas', LATE, 0.45, 42), ('world_leaf_autumn_atlas', AMBER, 0.0, 43)):
    a = leaf.copy()
    a[..., :3] = recolor(a[..., :3], solid, cols, 6, seed, keep)
    a = bleed(a, solid)
    if name in CALM:
        a = calm(a, *CALM[name])
    Image.fromarray((a * 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, name + '.png'))
    print(name, (a[solid, :3].mean(0) * 255).round())
a = leaf.copy()
a[..., :3] = np.clip(a[..., :3] * np.array([1.04, 1.1, 0.9]), 0, 1)
a[..., :3], share = blossom(a[..., :3], solid, 0.42, 51)
Image.fromarray((bleed(a, solid) * 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, 'leaf_blossom_atlas.png'))
print('leaf_blossom_atlas share', round(share, 2))

# Far trees: the world's impostor atlas, a copy per season. Kinds (build_world_art.KINDS): 0 TreeA, 1 TreeB,
# 2 TreeC, 3 TreeFarA, 4 TreeFarB (broadleaf), 5 PineA, 6 PineB (stay as they are), 7 AutumnA (the world's own
# autumn tree: green like the rest outside fall since B1984, orange and gold in fall, winter brown). The winter
# copy in the repository still holds AutumnA's tile as it was baked orange; a rerun repaints it from green.
imp = np.asarray(Image.open(os.path.join(A, 'World/Art/Textures/world_impostor_atlas.png')).convert('RGBA'), np.float32) / 255
T = imp.shape[0] // 4
# The far pictures wear the near leaves' colors (B1984: far late trees were half neon yellow, half blue-green, and the
# world's own autumn tree was a dull brown beside gold neighbors). Late trees turn in many small sprays (FALL_MIX).
FALL = {0: SCARLET, 1: AMBER, 2: LATE, 3: EMBER, 4: AMBER, 7: AMBER}
FALL_KEEP = {2: 0.45}
FALL_MIX = {2: 22}
OLD_GREEN = np.array([1.35, 1.02, 0.62])    # leaves still green in fall are a tired olive, not spring's blue-green
SPRING_BLOSSOM = {1, 4}                     # the same kinds Seasons gives the blossom leaves (TreeB, TreeFarB)


def tiles(i):
    c, r = i % 4, i // 4
    return [(slice(r * T, (r + 1) * T), slice(c * T, (c + 1) * T)), (slice((2 + r) * T, (3 + r) * T), slice(c * T, (c + 1) * T))]


def leafy(t):
    """Leaf pixels of a tile: solid and greener than the bark."""
    return (t[..., 3] > 0.5) & (t[..., 1] > t[..., 0] * 1.05)


for season in ('spring', 'fall', 'winter'):
    a = imp.copy()
    for i in range(8):
        if i in (5, 6):
            continue
        for ys, xs in tiles(i):
            t = a[ys, xs]
            sol = t[..., 3] > 0.5
            lf = leafy(t)
            if not lf.any():
                continue
            rgb = t[..., :3].copy()
            if season == 'fall' and i in FALL:
                new = recolor(rgb * OLD_GREEN if i in FALL_KEEP else rgb, lf, FALL[i], FALL_MIX.get(i, 9 if FALL[i] is AMBER else 5), 60 + i, FALL_KEEP.get(i, 0.0))
                new = calm(new, 0.80, 0.91)
            elif season == 'spring':
                new = np.clip(rgb * np.array([1.04, 1.1, 0.9]), 0, 1)
                if i in SPRING_BLOSSOM:
                    # many small clusters: a few big ones read as holes and bare rock from afar (B1843)
                    new, _ = blossom(new, lf, 0.38, 70 + i, scale_petal=140, scale_bough=34)
            elif season == 'winter':
                lum = (rgb * LW).sum(-1, keepdims=True)
                brown = np.clip(lum * np.array([0.7, 0.53, 0.4]) * 2.6, 0, 1)
                dust = np.clip((tiling_noise(T, 40, 80 + i) * 0.6 + lum[..., 0] * 1.2 - 0.66) / 0.05, 0, 1)[..., None]
                new = brown * (1 - dust) + SNOW * dust
                gone = (tiling_noise(T, 30, 90 + i) > 0.5) & lf
                t[..., 3] = np.where(gone, 0, t[..., 3])
            else:
                continue
            if season == 'fall':
                # the crown's solid middle, baked near black, takes the near trees' brown one (Rider.Seasons.Look.FallCore)
                dim = np.clip((0.17 - (rgb * LW).sum(-1)) / 0.10, 0, 1) * sol * ~lf
                dim[int(T * 0.68):] *= ys.start >= 2 * T          # a side picture's trunk stays as it is
                rgb = rgb * (1 - dim[..., None]) + np.array([0.30, 0.19, 0.08]) * (0.75 + 1.6 * (rgb * LW).sum(-1, keepdims=True)) * dim[..., None]
            t[..., :3] = np.where(lf[..., None], new, rgb)
            # clear pixels near this tree take its new mean color (mips)
            s2 = t[..., 3] > 0.5
            if s2.any():
                t[~s2, :3] = t[s2, :3].mean(0)
            a[ys, xs] = t
    Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8), 'RGBA').save(os.path.join(OUT, f'world_impostor_{season}_atlas.png'))
    print('impostor', season)
print('RESULT', len(os.listdir(OUT)))
