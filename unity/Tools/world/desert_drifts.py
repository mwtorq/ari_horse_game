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
from PIL import Image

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
changed = int((move > 5).sum())
cliffs = int((back > 5).sum())
if changed or cliffs:
    splat[..., RED] = (red - move + back).astype(np.uint8)
    splat[..., SAND] = (sand + move - back).astype(np.uint8)
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("desert drifts: %d cells painted, %d cliff cells back to red rock" % (changed, cliffs))
