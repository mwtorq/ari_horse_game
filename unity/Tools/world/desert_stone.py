"""Bare rock in the southwest desert is tan sandstone, not the mountains' gray rock with moss on it (B1984, build 3769: the
Canyon Cave's hill stood in the sand like a gray fur). Where the gray rock is strong there, it is mixed with sand and red rock.
Runs near the end of make_world.py; a second run finds nothing to do.
python3 -I desert_stone.py <Assets/World/Data>
"""
import os, sys, zlib
import numpy as np
from scipy.ndimage import uniform_filter

path = os.path.join(sys.argv[1], "splat.bin")
S = np.frombuffer(zlib.decompress(open(path, "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
SAND, ROCK, SNOW, RED = 5, 7, 8, 9
at = lambda meters: int((meters + 4500) / 9000 * 3840)
part = S[at(-4500):at(-2200), at(-4500):at(-2000)]
done = 0
while True:                       # the new sand can bring a few more cells at the edge under the rule
    sandy = uniform_filter(part[..., SAND].astype(np.float32), 61) / 255
    on = (part[..., ROCK] > 70) & (part[..., RED] == 0) & (part[..., SNOW] == 0) & (sandy > 0.3)
    if not on.any():
        break
    done += int(on.sum())
    w = part[on].astype(np.int32)
    rock = w[:, ROCK].copy()
    w[:, ROCK] = rock * 30 // 100
    w[:, RED] = rock * 38 // 100
    w[:, SAND] += rock - w[:, ROCK] - w[:, RED]
    part[on] = np.clip(w, 0, 255).astype(np.uint8)
if done:
    open(path, "wb").write(zlib.compress(S.tobytes(), 9))
print("desert stone: %d cells of gray rock turned to tan sandstone" % done)
