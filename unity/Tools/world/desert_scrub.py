"""Scrub in place of forest trees on the desert's sand and red rock (B1984, build 3737: full-grown leafy and autumn
trees stood on bare slickrock at the Canyon Overlook). Every tree on desert ground becomes a low green bush 2 to 3.5 m
high, of the round-crowned kinds only. Patches trees.bin; runs at the end of make_world.py, after desert_drifts.py:
python3 -I desert_scrub.py <Assets/World/Data>
A tree already cut down to a bush is left alone, so a second run changes nothing.
"""
import os, sys, zlib
import numpy as np

OUT = sys.argv[1]
SAND, RED, LAYERS, HALF = 5, 9, 10, 4500.0
raw = zlib.decompress(open(os.path.join(OUT, "splat.bin"), "rb").read())
S = int(round((len(raw) / LAYERS) ** 0.5))
splat = np.frombuffer(raw, np.uint8).reshape(S, S, LAYERS)
trees = np.frombuffer(zlib.decompress(open(os.path.join(OUT, "trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
D = 2 * HALF / S
i = np.clip(((trees[:, 1] + HALF) / D).astype(int), 0, S - 1)
j = np.clip(((trees[:, 0] + HALF) / D).astype(int), 0, S - 1)
desert = splat[i, j, SAND].astype(int) + splat[i, j, RED] >= 153          # six tenths sand and red rock
dice = np.abs(np.sin(trees[:, 0] * 12.9898 + trees[:, 1] * 78.233) * 43758.5453) % 1.0    # the same for a tree every run
big = desert & (trees[:, 3] > 0.39)            # build 3738: at 0.30 to 0.55 they still stood as 5 m trees among the rock spires
trees[big, 3] = 0.20 + 0.18 * dice[big]
fall = desert & (trees[:, 2] == 7)                                        # no autumn colors on desert scrub
trees[fall, 2] = np.where(dice[fall] < 0.5, 1, 2)
changed = int(big.sum() + fall.sum())
if changed:
    open(os.path.join(OUT, "trees.bin"), "wb").write(zlib.compress(trees.astype("<f4").tobytes(), 9))
print("desert scrub: %d trees cut down to bushes, %d autumn trees turned green" % (int(big.sum()), int(fall.sum())))
