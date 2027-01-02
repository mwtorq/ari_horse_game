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
# The same gray rock in the middle of the red country (the redrock edge of the map) becomes red rock.
reds = (uniform_filter(S[..., RED].astype(np.float32), 45) > 45) & (S[..., SNOW] == 0)
for _ in range(3):                # out to the faint rim around each patch
    gray = S[..., ROCK] > 40
    on = gray & reds & (uniform_filter((S[..., ROCK] > 90).astype(np.float32), 9) > 0)
    w = S[on].astype(np.int32)
    w[:, RED], w[:, ROCK] = np.minimum(w[:, RED] + w[:, ROCK] - w[:, ROCK] // 8, 255), w[:, ROCK] // 8
    S[on] = w.astype(np.uint8)
    done += int(on.sum())
    if not on.any():
        break
# The gravel of the red canyons' washes was gray rock too: from the rim it read as lilac stains on the floor.
# It is pale sand with red grit now, palest in the middle of each wash, where the water ran last.
on = (S[..., RED] >= 90) & (S[..., ROCK] > 4) & (S[..., SNOW] == 0)
if on.any():
    w = S[on].astype(np.int32)
    red = w[:, ROCK] * 35 // 100
    w[:, RED] = np.minimum(w[:, RED] + red, 255)
    w[:, SAND] = np.minimum(w[:, SAND] + w[:, ROCK] - red, 255)
    H = (np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(sys.argv[1], "height.bin"), "rb").read()), "<u2").reshape(3841, 3841).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
    flat = np.hypot(H[1:, :-1] - H[:-1, :-1], H[:-1, 1:] - H[:-1, :-1])[on] < 0.45                  # meters in a cell of 2.3
    pale = np.where(flat, w[:, RED] * np.minimum(w[:, ROCK], 50) * 3 // 255, 0)
    w[:, RED] -= pale
    w[:, SAND] = np.minimum(w[:, SAND] + pale, 255)
    w[:, ROCK] = 0
    S[on] = w.astype(np.uint8)
    done += int(on.sum())
if done:
    open(path, "wb").write(zlib.compress(S.tobytes(), 9))
print("desert stone: %d cells of gray rock turned to tan or red sandstone" % done)
