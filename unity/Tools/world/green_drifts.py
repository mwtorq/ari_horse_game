"""Drifts of tone across the open grassland (B1984, build 3743): seen from the air or the tower, the pastures were one
even green for hundreds of meters, since the grass and meadow ground are nearly the same color. Grazed land is not
one tone: drier, yellower grass lies in broad drifts on it and darker, lusher ground in the hollows between. Where
the ground is open grass, this adds dry grass (the field layer, up to 20%) and dark earth under lush grass (the
forest layer, up to 16%) in soft patches 20 to 250 m across, world-wide. Farm fields, forest floors, roads, towns'
bare ground, sand, snow and rock are left as they are. Patches splat.bin; runs at the end of make_world.py:
python3 -I green_drifts.py <Assets/World/Data>
It only ever raises the two layers up to the drift's strength, taking the share from grass and meadow, so a second
run changes nothing.
"""
import os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
GRASS, MEADOW, FIELD, FOREST, LAYERS = 0, 1, 3, 4, 10
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
rng = np.random.default_rng(3749)


def field(step):
    """Smooth noise 0..1 whose blobs are about step paint cells across (a cell is 2.34 m)."""
    g = rng.random((S // step + 3, S // step + 3)).astype(np.float32)
    big = np.asarray(Image.fromarray(g).resize(((S // step + 3) * step, (S // step + 3) * step), Image.BICUBIC))
    return big[step:step + S, step:step + S].clip(0, 1)


def drift(a, b, c):
    n = 0.55 * field(a) + 0.33 * field(b) + 0.12 * field(c)
    return (n - n.mean()) / n.std()                                                            # in standard deviations


dry = 0.20 * np.clip((drift(96, 28, 8) - 0.35) / 1.3, 0, 1)                                    # about a third of the land, soft edged
deep = 0.16 * np.clip((drift(80, 24, 8) - 0.45) / 1.2, 0, 1)
# Around Ridge Vineyard the lawns already carry stronger drifts (ridge_ground.py, a box 550 m square): from above that
# box showed as a square of mottled ground in an even plain. The drifts rise toward it over 300 m, so it has no edge.
HALF, RX0, RX1, RZ0, RZ1 = 4500.0, 3150.0, 3700.0, 40.0, 590.0
ax = -HALF + (np.arange(S, dtype=np.float32) + 0.5) * (2 * HALF / S)
dx = np.maximum.reduce([RX0 - ax, ax - RX1, np.zeros(S, np.float32)])[None, :]
dz = np.maximum.reduce([RZ0 - ax, ax - RZ1, np.zeros(S, np.float32)])[:, None]
halo = np.clip(1.0 - np.hypot(dx, dz) / 300.0, 0, 1)
dry *= 1.0 + 0.7 * halo
deep *= 1.0 + 0.4 * halo
# Three places set their own ground outright and would set it back on their next run: the oasis (oasis_ground.py),
# the Ridge farmstead's plot (ridge_ground.py) and the sea shore by the old sea floor (seabed_life.py, which set
# 3,328 drifted cells back). The drifts stay out of all three.
keep = (np.hypot(ax[None, :] + 3350.0, ax[:, None] + 3450.0) > 85.0) & ~((np.abs(ax[None, :] - 3410.0) < 38.0) & (np.abs(ax[:, None] - 338.0) < 60.0))
keep &= ~((ax[None, :] > -2562.0) & (ax[None, :] < -1948.0) & (ax[:, None] > -328.0) & (ax[:, None] < 834.0))
dry *= keep
deep *= keep
cur = splat.astype(np.int32)                                                                    # whole steps of 1/255, so a rerun finds nothing left
g, m, f, fo = cur[..., GRASS], cur[..., MEADOW], cur[..., FIELD], cur[..., FOREST]
open_grass = np.clip((g + m + f + fo - 230) / 25.0, 0, 1) * (f <= 128)                           # its four layers only trade shares below
open_grass = open_grass * np.clip(1.0 - fo / 90.0, 0, 1)                                       # fading out under the trees: a wood kept no pale rim
inbox = ((ax[None, :] > RX0) & (ax[None, :] < RX1) & (ax[:, None] > RZ0) & (ax[:, None] < RZ1)) | np.zeros((S, S), bool)
changed = np.zeros((S, S), bool)
for layer, want in ((FIELD, dry * open_grass), (FOREST, deep * open_grass)):
    have = cur[..., layer]
    gm = cur[..., GRASS] + cur[..., MEADOW]
    add = np.minimum(np.clip(np.round(want * 255).astype(np.int32) - have, 0, 255), gm)
    add = np.where(inbox, np.minimum(add, cur[..., GRASS]), add)                               # there the meadow is ridge_ground.py's own
    add = np.where(add >= 3, add, 0)
    dg = np.minimum(np.where(gm > 0, np.round(add * cur[..., GRASS] / np.maximum(gm, 1)), 0).astype(np.int32), cur[..., GRASS])
    dg = np.where(inbox, add, dg)
    dm = add - dg
    over = np.clip(dm - cur[..., MEADOW], 0, 255)                                              # meadow cannot give more than it has
    dm, dg = dm - over, dg + over
    cur[..., GRASS] -= dg
    cur[..., MEADOW] -= dm
    cur[..., layer] = have + add
    changed |= add > 0
if changed.any():
    splat[changed] = cur[changed].astype(np.uint8)
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("green drifts: %d cells of open grass given dry or lush tone (%.0f%% of the world)" % (int(changed.sum()), 100.0 * changed.mean()))
