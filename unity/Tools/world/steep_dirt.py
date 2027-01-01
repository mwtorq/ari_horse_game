"""Road dirt on steep banks in red rock country (B1984, build 3756, canyon camp): the gravel shoulder of a road ran
straight up the cliffs beside it, so a pale gray sheet of gravel hung on a wall of red rock. Dirt does not lie on ground
steeper than about 1 in 2: there it becomes the red rock under it, with a ragged edge. Changes splat.bin; runs after
camp_ground.py in make_world.py: python3 -I steep_dirt.py <Assets/World/Data>
It only ever takes dirt and gravel down to a level, so a second run changes nothing.
"""
import os, sys, zlib
import numpy as np
from PIL import Image

OUT = sys.argv[1]
PATH, SAND, ROCK, RED = 2, 5, 7, 9
path = os.path.join(OUT, "splat.bin")
raw = zlib.decompress(open(path, "rb").read())
S = int(round((len(raw) / 10) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, 10).copy()
hraw = zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read())
h = (np.cumsum(np.frombuffer(hraw, "<u2").reshape(S + 1, S + 1).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0 - 60.0
D = 9000.0 / S
gx = (h[:-1, 1:] - h[:-1, :-1] + h[1:, 1:] - h[1:, :-1]) / (2 * D)
gz = (h[1:, :-1] - h[:-1, :-1] + h[1:, 1:] - h[:-1, 1:]) / (2 * D)
slope = np.hypot(gx, gz)
k = 24                                                             # red rock country: red rock around it, over about 110 m
g = np.random.default_rng(3759).random((S // 3 + 2, S // 3 + 2)).astype(np.float32)
noise = np.asarray(Image.fromarray(g).resize((S, S), Image.BICUBIC)).clip(0, 1)
changed = np.zeros((S, S), bool)
for _ in range(12):                                                # rock uncovered counts as red country too: go on until nothing moves
    red = np.asarray(Image.fromarray(splat[..., RED]).resize((S // k, S // k), Image.BOX).resize((S, S), Image.BILINEAR), np.float32) / 255
    bare = np.clip((slope + 0.22 * (noise - 0.5) - 0.42) / 0.22, 0, 1) * np.clip((red - 0.22) / 0.15, 0, 1)
    moved = 0
    for layer in (PATH, ROCK):
        cur = splat[..., layer].astype(np.int32)
        take = np.maximum(0, cur - np.floor((1 - bare) * 255).astype(np.int32))
        splat[..., layer] = cur - take
        splat[..., RED] = np.minimum(255, splat[..., RED].astype(np.int32) + take)
        changed |= take > 0
        moved += int((take > 0).sum())
    if not moved:
        break
if changed.any():
    open(path, "wb").write(zlib.compress(np.ascontiguousarray(splat).tobytes(), 9))
print("steep dirt: %d cells of gravel on red cliffs back to rock" % int(changed.sum()))
