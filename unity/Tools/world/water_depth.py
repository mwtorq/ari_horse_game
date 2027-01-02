"""The water's depth over the whole world, drawn again from the finished land (B1984): the sea, the brooks, the ponds and the
city's canal take their shade and their clear shallows from this picture, and make_world.py draws it before the shores of the
island, the cape, the beaches and the ponds get their shape. Runs after the last change to the ground:
python3 -I water_depth.py <Assets/World/Data>
"""
import json, os, sys, zlib
import numpy as np
from PIL import Image
from scipy import ndimage as ni

N, D, HALF, WD = 3841, 9000.0 / 3840, 4500.0, 1024


def surface(data):
    """How high the water of every brook, pond and canal stands at each point of the ground; -1000 where there is none."""
    top = np.full((N, N), -1e3, np.float32)
    for rv in data["rivers"]:
        f = np.array(rv["flat"], float).reshape(-1, 4)
        for (x0, y0, z0, w0), (x1, y1, z1, w1) in zip(f, f[1:]):
            m = max(w0, w1) + D
            i0, i1 = int((min(z0, z1) - m + HALF) / D), int((max(z0, z1) + m + HALF) / D) + 2
            j0, j1 = int((min(x0, x1) - m + HALF) / D), int((max(x0, x1) + m + HALF) / D) + 2
            i0, j0 = max(i0, 0), max(j0, 0)
            z, x = np.mgrid[i0:min(i1, N), j0:min(j1, N)] * D - HALF
            dx, dz = x1 - x0, z1 - z0
            l2 = dx * dx + dz * dz
            if l2 < 1e-6 or l2 > 200 ** 2:
                continue
            t = ((x - x0) * dx + (z - z0) * dz) / l2
            pond = f[0, 2] == f[-1, 2]
            side = np.abs((x - x0) * dz - (z - z0) * dx) / l2 ** 0.5
            on = (t >= -0.02) & (t <= 1.02) & (side <= w0 + (w1 - w0) * np.clip(t, 0, 1) + (0 if pond else D * 0.5))
            y = y0 + (y1 - y0) * np.clip(t, 0, 1)
            block = top[i0:i1, j0:j1]
            block[on] = np.maximum(block[on], y[on])
    return top


def main():
    OUT = sys.argv[1]
    h = np.cumsum(np.frombuffer(zlib.decompress(open(os.path.join(OUT, "height.bin"), "rb").read()), "<u2").reshape(N, N).astype(np.int64), axis=1) & 0xFFFF
    h = h / 65535 * 700.0 - 60
    data = json.load(open(os.path.join(OUT, "props.json"), encoding="utf-8"))
    top = surface(data)
    deep = np.maximum(np.clip(-h, 0, 40), np.clip(top - h, 0, 40)) / 40.0
    c = np.linspace(0, N - 1, WD)
    dep = ni.map_coordinates(deep, np.meshgrid(c, c, indexing="ij"), order=1)
    new = np.uint8(np.round(dep[::-1] * 255))
    path = os.path.join(OUT, "..", "Art", "Textures", "world_water_depth.png")
    old = np.asarray(Image.open(path).convert("L")).astype(int)
    diff = np.abs(new.astype(int) - old)
    if (diff > 1).sum() < 5:
        raise SystemExit("water depth: up to date")
    Image.fromarray(new).convert("RGB").save(path)
    print("water depth: %d of %d pixels changed, the most by %.1f m" % ((diff > 1).sum(), diff.size, diff.max() / 255 * 40))


if __name__ == "__main__":
    main()
