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
# Red rock country (the canyon lands and the rock spires' basin, east of the open desert) grows juniper and pinyon among
# low brush. At 0.26 to 0.39 of a 14 m tree its bushes still stood 4 to 5 m tall with a trunk and a round crown: toy
# oaks among the red rock (B1984, build 3743, the rock spires). On that country's sand and slickrock a little over
# half of them become small dark conifers 3 to 6 m high, and the rest low brush 1.3 to 2.3 m high.
dice2 = np.abs(np.sin(trees[:, 0] * 39.3468 + trees[:, 1] * 11.135) * 24634.6345) % 1.0
dice3 = np.abs(np.sin(trees[:, 0] * 7.1234 + trees[:, 1] * 93.9898) * 31758.1453) % 1.0
canyon = desert & (trees[:, 0] > -1150) & (trees[:, 1] < -2500) & (trees[:, 2] < 5) & (trees[:, 3] >= 0.19)
juniper = canyon & (dice2 < 0.55)
tall = juniper & (dice3 < 0.5)
trees[tall, 2], trees[tall, 3] = 5, 0.17 + 0.12 * dice[tall]                # PineA is 19 m at full size
short = juniper & ~tall
trees[short, 2], trees[short, 3] = 6, 0.22 + 0.16 * dice[short]             # PineB is 15 m
brush = canyon & ~juniper
trees[brush, 2] = np.where(dice3[brush] < 0.5, 1, 2)
trees[brush, 3] = 0.09 + 0.07 * dice[brush]
# Build 3738, from the air: the desert village was six houses and a street on empty sand. Clumps of low scrub now
# dot the ground round it, 25 to 150 m out, clear of the street, the lanes and everything that stands there.
import json, math
data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
cross = [p for p in data["props"] if p["m"] == "DesertStreetX"]
planted = 0
if len(cross) == 1:
    cx, cz = cross[0]["x"], cross[0]["z"]
    ring = np.hypot(trees[:, 0] - cx, trees[:, 1] - cz)
    if int(((ring > 25) & (ring < 150) & (trees[:, 3] < 0.4)).sum()) < 60:            # planted already: leave it
        rng = np.random.default_rng(3741)
        near = [(p["x"], p["z"]) for p in data["props"] if math.hypot(p["x"] - cx, p["z"] - cz) < 170]
        segs = []
        for rd in data.get("roads", []):
            f = rd.get("flat", []) if isinstance(rd, dict) else rd
            segs += [q for q in zip(f[0::2], f[1::2], f[2::2], f[3::2]) if math.hypot(q[0] - cx, q[1] - cz) < 400 or math.hypot(q[2] - cx, q[3] - cz) < 400]
        new = []
        for _ in range(40):                                                            # clumps of two to six bushes
            a_, d_ = rng.uniform(0, math.tau), rng.uniform(28, 150)
            for _ in range(int(rng.integers(2, 7))):
                x, z = cx + d_ * math.cos(a_) + rng.normal(0, 3.5), cz + d_ * math.sin(a_) + rng.normal(0, 3.5)
                if any(math.hypot(x - px, z - pz) < 9.0 for px, pz in near):
                    continue
                def off(q):
                    t = max(0.0, min(1.0, ((x - q[0]) * (q[2] - q[0]) + (z - q[1]) * (q[3] - q[1])) / max((q[2] - q[0]) ** 2 + (q[3] - q[1]) ** 2, 1e-6)))
                    return math.hypot(x - q[0] - t * (q[2] - q[0]), z - q[1] - t * (q[3] - q[1]))
                if any(off(q) < 7.0 for q in segs):
                    continue
                new.append((x, z, float(rng.integers(1, 3)), rng.uniform(0.16, 0.3), rng.uniform(0, 360)))
        if new:
            trees = np.concatenate([trees, np.array(new, "<f4")])
            planted = len(new)
# The open sand desert (B1984, build 3748, the desert village from the air): its scrub, and the clumps planted around
# the village, were bright green lollipop trees 2 to 4 m high on bare sand. Three in ten become small dark conifers
# 2 to 4 m high, and the rest low brush 1.1 to 2.1 m high. Runs after the planting, so new clumps are cut down too.
i = np.clip(((trees[:, 1] + HALF) / D).astype(int), 0, S - 1)
j = np.clip(((trees[:, 0] + HALF) / D).astype(int), 0, S - 1)
d1 = np.abs(np.sin(trees[:, 0] * 12.9898 + trees[:, 1] * 78.233) * 43758.5453) % 1.0
d2 = np.abs(np.sin(trees[:, 0] * 39.3468 + trees[:, 1] * 11.135) * 24634.6345) % 1.0
d3 = np.abs(np.sin(trees[:, 0] * 7.1234 + trees[:, 1] * 93.9898) * 31758.1453) % 1.0
sandy = (splat[i, j, SAND].astype(int) + splat[i, j, RED] >= 153) & (trees[:, 2] < 5) & (trees[:, 3] >= 0.165)
dark = sandy & (d2 < 0.3)
trees[dark, 2] = np.where(d3[dark] < 0.5, 5, 6)
trees[dark, 3] = np.where(d3[dark] < 0.5, 0.11 + 0.08 * d1[dark], 0.15 + 0.10 * d1[dark])
low = sandy & ~dark
trees[low, 2] = np.where(d3[low] < 0.5, 1, 2)
trees[low, 3] = 0.08 + 0.07 * d1[low]
changed = int(big.sum() + fall.sum() + canyon.sum() + sandy.sum()) + planted
if changed:
    open(os.path.join(OUT, "trees.bin"), "wb").write(zlib.compress(trees.astype("<f4").tobytes(), 9))
print("desert scrub: %d trees cut down to bushes, %d autumn trees turned green, %d junipers and %d low brush in red rock country, %d bushes planted around the desert village, %d cut down to brush and small conifers on the open sand" % (int(big.sum()), int(fall.sum()), int(juniper.sum()), int(brush.sum()), planted, int(sandy.sum())))
