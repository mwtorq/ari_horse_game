"""No ruler line where the grass drifts stop at the old sea floor's box (B1984). green_drifts.py and wood_shade.py stay out of
the ground that seabed_life.py sets (x -2562 to -1948, z -328 to 834), so their light and dark grass ended along dead
straight lines some 800 m long. The grass outside now takes the tone it meets at the line and lets it go over 50 to 130 m,
farther here and nearer there. Only the grass tones trade shares: paths, sand and rock stay. Changes splat.bin; a side with
no jump left is skipped, so a second run changes nothing: python3 -I soft_seams.py <Assets/World/Data>
"""
import os, sys, zlib
import numpy as np
from scipy.ndimage import gaussian_filter1d, median_filter

OUT = os.path.join(sys.argv[1], "splat.bin")
S, D = 3840, 9000.0 / 3840
sp = np.frombuffer(zlib.decompress(open(OUT, "rb").read()), np.uint8).reshape(S, S, 10).copy()
TONES = [0, 1, 3, 4]                                                          # grass, meadow, dry field, forest floor
X0, X1, Z0, Z1 = (int(np.ceil((v + 4500) / D - 0.5)) for v in (-2562.0, -1948.0, -328.0, 834.0))      # first cell in, first cell past
REACH = int(130 / D)
done = []
for name, a, b, line, way, flip in (("west", Z0, Z1, X0, -1, False), ("east", Z0, Z1, X1 - 1, 1, False), ("south", X0, X1, Z0, -1, True), ("north", X0, X1, Z1 - 1, 1, True)):
    m = sp.transpose(1, 0, 2) if flip else sp                                  # rows run along the line, columns away from it
    rows = np.arange(a, b)
    grass = lambda col: m[rows, col][:, TONES].astype(float)
    full = lambda c: np.minimum(c.sum(-1), 255) > 200
    smooth = lambda way_: gaussian_filter1d(median_filter(np.mean([grass(c) for c in way_], axis=0), size=(31, 1)), 6, axis=0)   # the tone along the line, without lanes or marks
    edge, outer = smooth([line - way * q for q in range(4)]), smooth([line + way * q for q in range(1, 5)])
    jump = np.abs(edge - outer).sum(-1).mean()
    if jump < 14:
        continue
    done.append("%s (%.0f)" % (name, jump))
    wave = gaussian_filter1d(np.random.default_rng(len(name)).standard_normal(b - a), 14)
    reach = np.clip(90 + 32 * wave / wave.std(), 50, 130) / D
    ends = np.clip(np.minimum(np.arange(b - a), np.arange(b - a)[::-1]) / 12.0, 0, 1)
    for t in range(1, REACH + 1):
        k = np.clip(1 - t / reach, 0, 1)
        k = k * k * (3 - 2 * k) * ends
        own, like = grass(line + way * t), edge
        k = np.where(full(own), k, 0)[:, None]
        new = own * (1 - k) + like * own.sum(-1, keepdims=True) / np.maximum(like.sum(-1, keepdims=True), 1) * k
        low = np.floor(new)
        short = np.rint(own.sum(-1) - low.sum(-1)).astype(int)
        order = np.argsort(low - new, axis=-1)
        for q in range(4):
            low[np.arange(len(rows)), order[:, q]] += short > q
        cells = m[rows, line + way * t]
        cells[:, TONES] = np.clip(low, 0, 255).astype(np.uint8)
        m[rows, line + way * t] = cells
if done:
    open(OUT, "wb").write(zlib.compress(sp.tobytes(), 9))
print("soft seams: " + (", ".join(done) if done else "nothing to do"))
