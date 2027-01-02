"""Dry sand (B1984, build 3765: the sand at the Stone Arch and on the Lighthouse's shore drew olive). A tenth to a quarter
of grass paint was mixed evenly into it, left by the soft edges of other paint, and that much green over pale sand tints all
of it. Grass now stands in the sand as patches with ragged edges or not at all. Changes splat.bin; safe to run twice.
Runs after the other sand paint in make_world.py, before lane_edges.py:
python3 -I dry_sand.py <Assets/World/Data>
"""
import os, sys, zlib
import numpy as np

AT = os.path.join(sys.argv[1], "splat.bin")
n = 3840
S = np.frombuffer(zlib.decompress(open(AT, "rb").read()), np.uint8).reshape(n, n, 10).copy()
GRASS, MEADOW, SAND, BEACH, RED = 0, 1, 5, 6, 9


def soft(size, seed):
    """Even noise about `size` cells across, 0 to 1."""
    g = np.random.default_rng(seed).random((n // size + 3, n // size + 3)).astype(np.float32)
    q = np.arange(n, dtype=np.float32) / size
    i = q.astype(int); f = q - i; f = f * f * (3 - 2 * f)
    rows = g[i] * (1 - f)[:, None] + g[i + 1] * f[:, None]
    return rows[:, i] * (1 - f) + rows[:, i + 1] * f


lump = 0.6 * soft(9, 1) + 0.4 * soft(3, 2)
at = np.arange(n) * 9000.0 / n - 4500.0
sea = ((at[None, :] < -1250) & (at[:, None] > 1250)).astype(np.int32)
hn = 3841
raw = zlib.decompress(open(os.path.join(sys.argv[1], "height.bin"), "rb").read())
H = (-60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(hn, hn).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0)[:n, :n].astype(np.float32)
done = 0
for r in range(0, n, 384):
    w = S[r:r + 384].astype(np.int32)
    strand = w[..., BEACH] * sea[r:r + 384]                               # the sea's shore alone: river and lake banks keep their turf
    dry = w[..., SAND] + strand + w[..., RED]
    green = w[..., GRASS] + w[..., MEADOW]
    low = 58 + 52 * lump[r:r + 384]                                       # under this share (a quarter to two fifths) the grass goes
    gone = (dry >= 140) & (green > 2) & (green < low)
    # and nothing but sand where the sea's waves and spray reach, up to 1.5 to 4 m over it
    gone |= (strand >= 40) & (green > 2) & (H[r:r + 384] < 1.5 + 2.5 * lump[r:r + 384]) & (H[r:r + 384] > -2)
    to = np.where(strand >= np.maximum(w[..., SAND], w[..., RED]), BEACH, np.where(w[..., SAND] >= w[..., RED], SAND, RED))
    for k in (SAND, BEACH, RED):
        w[..., k] += np.where(gone & (to == k), green, 0)
    for k in (GRASS, MEADOW):
        w[..., k] = np.where(gone, 0, w[..., k])
    S[r:r + 384] = w.clip(0, 255).astype(np.uint8)
    done += int(gone.sum())
if done:
    open(AT, "wb").write(zlib.compress(S.tobytes(), 9))
print("dry sand: %d cells cleared of thin grass" % done)
