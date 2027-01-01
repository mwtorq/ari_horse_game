"""Mountain woods (B1984, build 3756, the mountain pass: round leafy trees grew on the summits and out of bare cliffs). High
ground belongs to pines: over 95 m most leafy trees become pines, all of them over 130 m, and nearly all in the snow country; nothing grows on a face
steeper than 45 degrees. Every choice comes from the tree's own place, so a second run changes nothing:
python3 -I mountain_trees.py <Assets/World/Data>   (after mountain_ravines.py)
"""
import os, sys, zlib
import numpy as np

OUT = sys.argv[1]
at = lambda name: os.path.join(OUT, name)
raw = zlib.decompress(open(at("height.bin"), "rb").read())
N = int(round((len(raw) / 2) ** 0.5))
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
D = 9000.0 / (N - 1)
T = np.frombuffer(zlib.decompress(open(at("trees.bin"), "rb").read()), "<f4").reshape(-1, 5).copy()
i = np.clip(((T[:, 1] + 4500) / D).round().astype(int), 1, N - 2)
j = np.clip(((T[:, 0] + 4500) / D).round().astype(int), 1, N - 2)
up = h[i, j]
steep = np.hypot(h[i, j + 1] - h[i, j - 1], h[i + 1, j] - h[i - 1, j]) / (2 * D)
red = (np.abs(T[:, 0] - 680) < 1000) & (np.abs(T[:, 1] + 3450) < 1100)                       # the red canyons have their own brush
S = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8).reshape(N - 1, N - 1, 10)
snow = S[np.minimum(i, N - 2), np.minimum(j, N - 2), 8] > 110
luck = np.abs(np.sin(T[:, 0].astype(np.float64) * 12.9898 + T[:, 1] * 78.233) * 43758.5453) % 1.0
pine = (T[:, 2] == 5) | (T[:, 2] == 6)
high = ~red & ~pine & (((up > 95) & (luck < np.clip((up - 95) / 35, 0, 1) * 0.5 + 0.5)) | (snow & (luck < 0.92)))
T[high, 2] = np.where((luck[high] * 1000).astype(int) % 2, 5, 6)
T[high, 3] *= 0.85
gone = ~red & (up > 60) & (steep > 1.0)
T = T[~gone]
if high.any() or gone.any():
    open(at("trees.bin"), "wb").write(zlib.compress(T.astype("<f4").tobytes(), 9))
print("mountain trees: %d leafy trees on high ground and snow now pines, %d trees taken off bare cliffs, %d stay" % (int(high.sum()), int(gone.sum()), len(T)))
