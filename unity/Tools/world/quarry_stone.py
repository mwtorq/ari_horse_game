"""Puts the Old Quarry's cut benches (QuarryBench1 to 4, quarry_bench.py) in the world and lays stone dust on its floors, which were
bare mountain rubble (B1984). A second run finds both: python3 -I quarry_stone.py <Assets/World/Data>"""
import json, os, sys, zlib
import numpy as np

path = os.path.join(sys.argv[1], "props.json")
data = json.load(open(path, encoding="utf-8"))
if any(p["m"] == "QuarryBench1" for p in data["props"]):
    print("quarry stone: already there")
    sys.exit()
data["props"] += [{"m": "QuarryBench%d" % q, "x": 1705.0, "y": 42.0, "z": 3752.0, "r": 0.0, "s": [1.0, 1.0, 1.0], "col": 2, "c": -1} for q in range(1, 5)]
raw = zlib.decompress(open(os.path.join(sys.argv[1], "height.bin"), "rb").read())
N = 3841
h = -60.0 + (np.cumsum(np.frombuffer(raw, "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF) / 65535.0 * 700.0
S = np.frombuffer(zlib.decompress(open(os.path.join(sys.argv[1], "splat.bin"), "rb").read()), np.uint8).reshape(3840, 3840, 10).copy()
c = (np.arange(3840) + 0.5) / 3840 * 9000 - 4500
i0, i1 = np.searchsorted(c, (3660, 3850))
j0, j1 = np.searchsorted(c, (1595, 1800))
part = S[i0:i1, j0:j1].astype(np.int32)
gz, gx = np.gradient(h[i0:i1 + 1, j0:j1 + 1], 9000.0 / 3840)
slope = np.hypot(gx, gz)[:-1, :-1]
x, z = np.meshgrid(c[j0:j1], c[i0:i1])
wave = 0.5 + 0.22 * np.sin(x * 0.11 + 1.3 * np.sin(z * 0.07)) + 0.2 * np.sin(z * 0.17 + 1.1 * np.sin(x * 0.13)) + 0.1 * np.sin(x * 0.41 + z * 0.37)
dust = np.clip(0.62 + 0.38 * wave, 0.45, 0.92) * np.clip((0.75 - slope) / 0.35, 0, 1)
move = (part[..., 7] * dust).astype(np.int32)                     # rock to worn stone dust (path)
part[..., 7] -= move
part[..., 2] += move
S[i0:i1, j0:j1] = np.clip(part, 0, 255).astype(np.uint8)
open(os.path.join(sys.argv[1], "splat.bin"), "wb").write(zlib.compress(S.tobytes(), 9))
json.dump(data, open(path, "w", encoding="utf-8"))
print("quarry stone: four quarters of cut benches placed, dust on %d cells" % int((move > 20).sum()))
