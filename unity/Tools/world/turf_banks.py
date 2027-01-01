"""Turf broken into the bare river bluffs (B1984, build 3748's view of the coast from the air: the bluffs along the
rivers were one even gray band each, as if drawn with a marker). In the low green country rock now shows only where the
bluff is steepest, in ragged outcrops, with tongues of turf and brush between them. It only ever takes rock away, down to
a fixed cap for each cell, so a second run changes nothing. Splat.bin only: python3 -I turf_banks.py <Assets/World/Data>
"""
import os, sys, zlib
import numpy as np

OUT = sys.argv[1]
GRASS, MEADOW, FOREST, SAND, ROCK, SNOW, RED, L = 0, 1, 4, 5, 7, 8, 9, 10
HALF, N = 4500.0, 3841
at = lambda name: os.path.join(OUT, name)
sp = np.frombuffer(zlib.decompress(open(at("splat.bin"), "rb").read()), np.uint8)
S = int(round((len(sp) / L) ** 0.5))
sp = sp.reshape(S, S, L).copy()
D = 2 * HALF / S
q = np.cumsum(np.frombuffer(zlib.decompress(open(at("height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
c = lambda v: int((v + HALF) / D)
LOW = (slice(c(-1900), c(3250)), slice(c(-3300), c(3850)))         # the low country: no mountains, desert, tundra or quarry
h = q[LOW[0].start:LOW[0].stop + 1, LOW[1].start:LOW[1].stop + 1] / 65535.0 * 700.0
gz, gx = np.gradient(h, D)
slope = np.hypot(gx, gz)[:-1, :-1]
w = sp[LOW].astype(np.int64)
K, M = w.shape[:2]
I, J = np.mgrid[0:K, 0:M]


def noise(wave, seed):
    rs = np.random.RandomState(seed)
    g = rs.uniform(-1, 1, (int(K * D / wave) + 3, int(M * D / wave) + 3)).astype(np.float32)
    v, u = I * D / wave, J * D / wave
    a, b = v.astype(int), u.astype(int)
    fv, fu = v - a, u - b
    fv, fu = fv * fv * (3 - 2 * fv), fu * fu * (3 - 2 * fu)
    return (g[a, b] * (1 - fu) + g[a, b + 1] * fu) * (1 - fv) + (g[a + 1, b] * (1 - fu) + g[a + 1, b + 1] * fu) * fv


n = 0.5 * noise(31, 71) + 0.33 * noise(13, 72) + 0.17 * noise(6, 73)
bare = np.clip((slope - 0.80 + 1.15 * n) / 0.28, 0, 1)
cap = np.round(255 * bare * bare * (3 - 2 * bare)).astype(np.int64)
green = (w[..., SAND] + w[..., SNOW] + w[..., RED] < 30) & (slope > 0.25)
off = np.where(green, np.maximum(w[..., ROCK] - cap, 0), 0)
brush = np.clip(0.45 + 0.8 * noise(17, 74), 0.1, 0.8)
f = np.round(off * brush * 0.45).astype(np.int64)
m = np.round(off * (1 - brush) * 0.6).astype(np.int64)
w[..., ROCK] -= off
w[..., FOREST] += f
w[..., MEADOW] += m
w[..., GRASS] += off - f - m
sp[LOW] = w.astype(np.uint8)
if off.any():
    open(at("splat.bin"), "wb").write(zlib.compress(sp.tobytes(), 9))
print("turf banks: rock taken back to turf on %d cells of river bluff" % int((off > 0).sum()))
