"""Makes Sky/sky_farm_reflect.hdr, the sky that surfaces mirror, from Sky/sky_farm_2k.hdr (B1757).

The sun in the sky picture is about 70,000 times as bright as the blue around it. Every shirt, coat and saddle in the
classic style mirrored it as white, wet-looking spots, although the Sun light already gives them their sunlight. Here
nothing is brighter than a sunlit cloud, and Unity blurs it for rough surfaces (RanchImportRules).

    python3 -I Tools/blender/prep_reflection.py Assets/Ranch/Art/Sky      (needs numpy)
"""
import os
import sys

import numpy as np

BRIGHTEST = 2.5     # a sunlit cloud
SHRINK = 2          # 2048 x 1024 down to 1024 x 512


def read_hdr(path):
    with open(path, "rb") as f:
        while f.readline().strip():
            pass
        size = f.readline().split()
        h, w = int(size[1]), int(size[3])
        b = np.frombuffer(f.read(), np.uint8)
    out = np.zeros((h, w, 4), np.uint8)
    i = 0
    for y in range(h):
        if b[i] != 2 or b[i + 1] != 2:
            raise ValueError("only run-length .hdr files are read")
        i += 4
        for c in range(4):
            x = 0
            while x < w:
                n = int(b[i])
                i += 1
                if n > 128:
                    out[y, x:x + n - 128, c] = b[i]
                    i += 1
                    x += n - 128
                else:
                    out[y, x:x + n, c] = b[i:i + n]
                    i += n
                    x += n
    e = out[..., 3].astype(int)
    return out[..., :3] * np.where(e > 0, np.ldexp(1.0, e - 136), 0.0)[..., None]


def write_hdr(path, a):
    h, w, _ = a.shape
    m, e = np.frexp(a.max(-1))
    rgbe = np.zeros((h, w, 4), np.uint8)
    rgbe[..., :3] = np.clip(a * np.ldexp(1.0, 8 - e)[..., None], 0, 255)
    rgbe[..., 3] = np.where(m > 0, e + 128, 0)
    with open(path, "wb") as f:
        f.write(b"#?RADIANCE\nFORMAT=32-bit_rle_rgbe\n\n-Y %d +X %d\n" % (h, w))
        for row in rgbe:
            f.write(bytes((2, 2, w >> 8, w & 255)))
            for c in range(4):
                line = row[:, c].tobytes()
                for x in range(0, w, 128):
                    part = line[x:x + 128]
                    f.write(bytes((len(part),)) + part)


def main():
    folder = sys.argv[1]
    a = read_hdr(os.path.join(folder, "sky_farm_2k.hdr"))
    top = a.max(-1, keepdims=True)
    a = a * np.minimum(1.0, BRIGHTEST / np.maximum(top, 1e-6))      # the whole color, so clouds keep their hue
    h, w, _ = a.shape
    a = a.reshape(h // SHRINK, SHRINK, w // SHRINK, SHRINK, 3).mean((1, 3))
    write_hdr(os.path.join(folder, "sky_farm_reflect.hdr"), a)


if __name__ == "__main__":
    main()
