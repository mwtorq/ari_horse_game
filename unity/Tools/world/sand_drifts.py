"""Tone across the open sand (B1984, build 3748, the desert village from the air): the sand desert was one even
cream for a mile, like a tabletop. Real sand flats carry broad stretches of darker gravel and hardpan between the
loose sand. Where the ground is nearly pure sand, this adds gray gravel (the rock layer, up to a quarter) in soft
patches 40 to 400 m across. Ground within about 40 m of anything placed (the village, the oasis, the wells, the
camps) is left as it is, so the tools that paint those places are not disturbed. Patches splat.bin; runs at the end
of make_world.py:
python3 -I sand_drifts.py <Assets/World/Data>
It only ever raises gravel up to the drift's strength, taking the share from sand, so a second run changes nothing.
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image, ImageFilter

OUT = sys.argv[1]
SAND, ROCK, LAYERS = 5, 7, 10
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS).copy()
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
HALF = float(data.get("half", 4500))
rng = np.random.default_rng(3763)


def soft(cells):
    g = rng.random((S // cells + 3, S // cells + 3)).astype(np.float32)
    big = np.asarray(Image.fromarray(g).resize(((S // cells + 3) * cells, (S // cells + 3) * cells), Image.BICUBIC))
    return big[cells:cells + S, cells:cells + S].clip(0, 1)


drift = np.clip((0.55 * soft(120) + 0.3 * soft(34) + 0.15 * soft(9) - 0.42) * 3.4, 0, 1)      # none over half the sand
want = np.round(64 * drift).astype(np.int32)                                                   # up to a quarter gravel
# keep off everything placed: a coarse map of busy ground, one cell to 8 paint cells, widened by two cells each way
busy = np.zeros((S // 8 + 1, S // 8 + 1), np.uint8)
spots = [(p["x"], p["z"]) for p in data["props"]]
for key in ("signs", "people", "inns", "mapPlaces", "shops"):
    spots += [(p["x"], p["z"]) for p in data.get(key) or [] if isinstance(p, dict) and "x" in p and "z" in p]
for x, z in spots:
    busy[min(max(int((z + HALF) / (2 * HALF) * S) // 8, 0), S // 8), min(max(int((x + HALF) / (2 * HALF) * S) // 8, 0), S // 8)] = 255
core = np.asarray(Image.fromarray(busy).filter(ImageFilter.MaxFilter(5))).copy()              # about 45 m around everything placed
for p in data.get("mapPlaces") or []:                            # a named place's own ground paint reaches farther (the oasis: 70 m)
    i, j = int((p["z"] + HALF) / (2 * HALF) * S) // 8, int((p["x"] + HALF) / (2 * HALF) * S) // 8
    I, J = np.ogrid[max(i - 7, 0):i + 8, max(j - 7, 0):j + 8]
    core[max(i - 7, 0):i + 8, max(j - 7, 0):j + 8][np.hypot(I - i, J - j) <= 6.5] = 255
# No gravel in that core, and it comes in gradually over the next 100 m: a hard edge around a place showed from the air.
wide = Image.fromarray(core).filter(ImageFilter.MaxFilter(7)).filter(ImageFilter.GaussianBlur(3.0))
keep = np.maximum(np.asarray(Image.fromarray(core).resize((core.shape[1] * 8, core.shape[0] * 8), Image.BICUBIC), np.float32),
                  np.asarray(wide.resize((core.shape[1] * 8, core.shape[0] * 8), Image.BICUBIC), np.float32))[:S, :S] / 255.0
keep = np.where(np.repeat(np.repeat(core, 8, 0), 8, 1)[:S, :S] > 0, 1.0, np.clip(keep, 0, 1))
sand, rock = splat[..., SAND].astype(np.int32), splat[..., ROCK].astype(np.int32)
pure = np.clip((sand + rock - 200) / 55.0, 0, 1)                 # fades out toward the desert's edge, where other ground mixes in
add = np.clip(np.floor(want * (1.0 - keep) * pure).astype(np.int32) - rock, 0, 255)
add = np.minimum(add, sand)
changed = int((add > 0).sum())
if changed:
    splat[..., ROCK] = (rock + add).astype(np.uint8)
    splat[..., SAND] = (sand - add).astype(np.uint8)
    open(os.path.join(OUT, "splat.bin"), "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("sand drifts: %d cells of open sand given gravel (%.1f%% of the world)" % (changed, 100.0 * changed / (S * S)))
