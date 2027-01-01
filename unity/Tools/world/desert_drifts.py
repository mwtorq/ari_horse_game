"""Sand drifts over the red rock country (B1984, build 3737: "smooth single-color domes"): the red ground of the desert
mesas was one even orange from rim to rim. This lays pale sand across it in soft drifts 60 to 250 m long, so the tops
and slopes vary the way wind-blown slickrock does. Patches splat.bin; runs at the end of make_world.py:
python3 -I desert_drifts.py <Assets/World/Data>
Build 3738: at full strength the drifts turned the whole red rock country pale cream, so they are now faint (at most
six parts in ten stay red in a drift's heart, against seven on open ground).
It only ever moves red rock to sand, down to a cap set by the drift pattern, so a second run changes nothing.
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image, ImageFilter

OUT = sys.argv[1]
SAND, RED, LAYERS = 5, 9, 10
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()


def soft(seed, cells):
    """Smooth noise 0..1 over the whole map with features about that many cells across."""
    g = np.random.default_rng(seed).random((S // cells + 2, S // cells + 2)).astype(np.float32)
    im = Image.fromarray(g).resize((S, S), Image.BICUBIC)
    n = np.asarray(im)
    return np.clip((n - n.min()) / (n.max() - n.min()), 0, 1)


big, mid = soft(3737, 90), soft(3738, 28)                        # about 210 m and 65 m
drift = np.clip((0.6 * big + 0.4 * mid - 0.38) * 3.2, 0, 1)      # none over about a third of the ground, full in the drifts' hearts
cap = np.round(255 * (1.0 - 0.45 * drift)).astype(np.int32)       # the most red rock a cell may keep
red = splat[..., RED].astype(np.int32)
move = np.where(red >= 100, np.clip(red - cap, 0, 255), 0)       # only ground that is mostly red rock
move = np.minimum(move, 255 - splat[..., SAND].astype(np.int32))
# The red aprons at the spires, the Stone Arch and the waterfall (red_aprons.py) stay red: without this the two tools
# undid each other's work whenever one was run after the other (1,240 apron cells were found washed out).
props = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(props.get("half", 4500))
D = 2 * HALF / S
APRONS = {"Hoodoo": 13.0, "RockArch": 34.0, "Waterfall": 52.0}
spots = [(p["x"], p["z"], APRONS[p["m"]]) for p in props["props"] if p["m"] in APRONS]
hoodoos = [(x, z) for x, z, r in spots if r == 13.0]
if hoodoos:
    spots.append((sum(x for x, _ in hoodoos) / len(hoodoos), sum(z for _, z in hoodoos) / len(hoodoos), 95.0))
for x, z, rad in spots:
    reach = rad * 1.45                                            # an apron's ragged edge lies within 1.4 radii
    i0, i1 = max(0, int((z - reach + HALF) / D)), min(S, int((z + reach + HALF) / D) + 2)
    j0, j1 = max(0, int((x - reach + HALF) / D)), min(S, int((x + reach + HALF) / D) + 2)
    I, J = np.mgrid[i0:i1, j0:j1]
    inside = np.hypot(-HALF + (J + 0.5) * D - x, -HALF + (I + 0.5) * D - z) < reach
    move[i0:i1, j0:j1][inside] = 0
# Cliffs stay red (B1984, build 3748): sand does not lie on a rock face, and the cliffs between the bedded canyon walls
# stood pale cream beside the walls' orange. No drift is laid on ground steeper than 1 in 2, and the sand already on
# such ground in red rock country goes back to red rock.
hraw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
N = int(round((len(hraw) / 2) ** 0.5))
height = -60.0 + (np.cumsum(np.frombuffer(hraw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
gz, gx = np.gradient(height, 2 * HALF / (N - 1))
steep = np.hypot(gx, gz)[:S, :S] > 0.5
steep = steep | np.roll(steep, 1, 0) | np.roll(steep, -1, 0) | np.roll(steep, 1, 1) | np.roll(steep, -1, 1)   # and the cell beside it
move[steep] = 0
sand = splat[..., SAND].astype(np.int32)
back = np.where(steep & (red >= 100) & (red + sand >= 200), sand, 0)
# Mesa tops are bare rock (B1984, build 3748: the overlook and canyon read 76, "smooth cream domes over orange walls").
# The even wash of sand lay on the tops as thickly as on the canyon floor, so every mesa was a pale dome standing on
# its own darker cliff. Wind strips a top and drops the sand below: ground well above the floor around it now keeps
# sand only in pockets (none over half of it, up to four parts in ten in a pocket's heart), and takes no drift.
# A top is ground that stands above the nearest cliff's middle; a floor lies below it. (Height above the lowest ground
# around was tried first and failed: the canyon floors themselves fall 20 m toward the river, so they counted as tops.)
C = 8                                                             # work on a coarse map: 19 m cells
n = S // C
blocks = height[:n * C, :n * C].astype(np.float32).reshape(n, C, n, C)
low, high, mean = blocks.min((1, 3)), blocks.max((1, 3)), blocks.mean((1, 3))
low3 = np.asarray(Image.fromarray(low).filter(ImageFilter.MinFilter(3)))
high3 = np.asarray(Image.fromarray(high).filter(ImageFilter.MaxFilter(3)))
known = (high3 - low3) > 18.0                                     # a cliff: 18 m of fall within 56 m
middle = np.where(known, (high3 + low3) / 2, 0).astype(np.float32)
for _ in range(80):                                               # carry each cliff's middle height outward, up to 1.5 km
    total, count = np.zeros_like(middle), np.zeros_like(middle)
    for axis, step in ((0, 1), (0, -1), (1, 1), (1, -1)):
        k, m = np.roll(known, step, axis), np.roll(middle, step, axis)
        edge = [slice(None), slice(None)]
        edge[axis] = 0 if step == 1 else -1
        k[tuple(edge)] = False                                    # no wrapping around the map's edge
        total += np.where(k, m, 0)
        count += k
    new = ~known & (count > 0)
    if not new.any():
        break
    middle[new] = total[new] / count[new]
    known = known | new
def box(a, r):
    """Mean over 2r+1 cells each way, edges repeated."""
    for axis in (0, 1):
        pad = np.concatenate([np.repeat(np.take(a, [0], axis), r, axis), a, np.repeat(np.take(a, [-1], axis), r, axis)], axis)
        run = np.cumsum(np.concatenate([np.zeros_like(np.take(pad, [0], axis)), pad], axis), axis, dtype=np.float64)
        w = 2 * r + 1
        a = ((np.take(run, range(w, run.shape[axis]), axis) - np.take(run, range(0, run.shape[axis] - w), axis)) / w).astype(np.float32)
    return a


# Where the nearest cliff changes from one to another of a different height the middle jumps, which drew a ruled line
# across a wide top: smooth it over about 150 m (heights themselves still jump at a rim, so rims stay sharp).
weight = box(box(known.astype(np.float32), 4), 4)
middle = box(box(np.where(known, middle, 0), 4), 4) / np.maximum(weight, 1e-3)
top = np.where(known, np.clip((mean - middle - 2.0) / 6.0, 0, 1), 0).astype(np.float32)
top = np.asarray(Image.fromarray(top * top * (3 - 2 * top)).resize((S, S), Image.BICUBIC)).clip(0, 1)
pocket = np.clip((0.5 * mid + 0.5 * soft(3739, 11) - 0.5) * 4.0, 0, 1)
least = np.round(255 * top * (0.95 - 0.40 * pocket)).astype(np.int32)       # the least red rock a cell on a top keeps
most = cap + np.round(top * (255 - cap)).astype(np.int32)                   # and no drift is laid up there
move = np.where(red > most, np.minimum(move, red - most), 0)
bare = np.where((red >= 100) & (red + sand >= 200) & ~steep, np.clip(np.minimum(least - red, sand), 0, 255), 0)
for x, z, rad in spots:                                           # the aprons are red_aprons.py's to paint
    reach = rad * 1.45
    i0, i1 = max(0, int((z - reach + HALF) / D)), min(S, int((z + reach + HALF) / D) + 2)
    j0, j1 = max(0, int((x - reach + HALF) / D)), min(S, int((x + reach + HALF) / D) + 2)
    I, J = np.mgrid[i0:i1, j0:j1]
    bare[i0:i1, j0:j1][np.hypot(-HALF + (J + 0.5) * D - x, -HALF + (I + 0.5) * D - z) < reach] = 0
back = back + bare
changed = int((move > 5).sum())
cliffs = int((back - bare > 5).sum())
tops = int((bare > 5).sum())
bald = np.argwhere(splat.sum(-1, dtype=np.int32) < 60)            # left with no ground at all by that wrap once: drawn black
if changed or cliffs or tops or len(bald):
    splat[..., RED] = np.clip(red - move + back, 0, 255).astype(np.uint8)       # some cells add up to 256, which wraps to none
    splat[..., SAND] = np.clip(sand + move - back, 0, 255).astype(np.uint8)
    for i, j in bald:
        a = splat[max(0, i - 2):i + 3, max(0, j - 2):j + 3].reshape(-1, splat.shape[2])
        splat[i, j] = a[a.sum(-1, dtype=np.int32) > 200][0]
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("desert drifts: %d cells painted, %d cliff cells back to red rock, %d cells of mesa top swept bare, %d bald cells mended" % (changed, cliffs, tops, len(bald)))
