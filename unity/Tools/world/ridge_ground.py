"""Ground paint at Ridge Vineyard (B1984, asked by the Ridge Vineyard thread): tilled, mottled soil under the vine rows
and worn dirt aprons and wheel tracks in the farm yard, so the rows and doors don't stand in lawn.
Patches splat.bin; runs at the end of make_world.py and paints the same thing each time:
python3 -I ridge_ground.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np

OUT = sys.argv[1]
PATH, LAYERS = 2, 10
HALF = float(json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8")).get("half", 4500))
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
D = 2 * HALF / S
i0, i1 = int((230 + HALF) / D), int((400 + HALF) / D)
j0, j1 = int((3370 + HALF) / D), int((3520 + HALF) / D)
I, J = np.mgrid[i0:i1, j0:j1]
X, Z = -HALF + (J + 0.5) * D, -HALF + (I + 0.5) * D
want = np.zeros(X.shape)                      # the share of dirt wanted in each cell


def box(cx, cz, w, d, fade):
    """1 inside a w x d rectangle (x by z) centered there, falling to 0 over fade meters outside it."""
    dx = np.maximum(np.abs(X - cx) - w / 2, 0)
    dz = np.maximum(np.abs(Z - cz) - d / 2, 0)
    return np.clip(1 - np.hypot(dx, dz) / fade, 0, 1)


def track(a, b, wide=1.3):
    ax, az, bx, bz = *a, *b
    t = np.clip(((X - ax) * (bx - ax) + (Z - az) * (bz - az)) / ((bx - ax) ** 2 + (bz - az) ** 2), 0, 1)
    return np.clip(1 - (np.hypot(X - ax - t * (bx - ax), Z - az - t * (bz - az)) - wide / 2) / D, 0, 1)


rng = np.random.default_rng(1984)             # soft noise with features about 6 m across
coarse = rng.random((X.shape[0] // 3 + 3, X.shape[1] // 3 + 3))
noise = np.kron(coarse, np.ones((3, 3)))[:X.shape[0], :X.shape[1]]
noise = (noise + np.roll(noise, 1, 0) + np.roll(noise, 1, 1) + np.roll(noise, -1, 0) + np.roll(noise, -1, 1)) / 5
want = np.maximum(want, box(3477.5, 300.0, 44.0, 102.0, 3.0) * (0.5 + 0.3 * noise))           # the vineyard block: mostly bare soil (grass stops at 0.63 dirt)
for cx, cz, w, d in ((3398, 300.5, 8, 4), (3396, 362, 14, 5), (3420.5, 358, 5, 5), (3419, 300, 4, 12), (3389.5, 384, 4, 11), (3413.5, 330, 6, 8)):
    want = np.maximum(want, 0.8 * box(cx, cz, w, d, 2.5))                                     # worn aprons at the doors
for a, b in (((3396, 362), (3413.5, 330)), ((3413.5, 330), (3455, 330))):                     # wheel tracks: one cell wide is as fine as it gets
    want = np.maximum(want, 0.6 * track(a, b))
want = np.maximum(want, 0.6 * box(3395.7, 393.4, 5.8, 5.4, 1.0))                             # the kitchen garden's beds: no lawn through them
cur = splat[i0:i1, j0:j1].astype(np.float64) / 255
# the yard's worn dirt: where it was half dirt, lone tufts of grass stood on it like stamps; make it bare dirt (B1984)
tot = np.maximum(want, cur[..., PATH])
yard = box(3477.5, 300.0, 44.0, 102.0, 3.0) <= 0                # not in the vineyard block, whose soil stays mottled
want = np.where(yard & (tot >= 0.35), np.maximum(tot, 0.72), want)
add = np.clip(want - cur[..., PATH], 0, 1)    # only ever more dirt, so a second run changes nothing
rest = 1 - cur[..., PATH]
k = np.where(rest > 1e-6, (rest - add) / np.maximum(rest, 1e-6), 0)
new = cur * k[..., None]
new[..., PATH] = cur[..., PATH] + add
splat[i0:i1, j0:j1] = np.round(new / np.maximum(new.sum(-1, keepdims=True), 1e-6) * 255).astype(np.uint8)
changed = int((add > 0.02).sum())
if changed:
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("ridge ground: %d cells painted" % changed)
