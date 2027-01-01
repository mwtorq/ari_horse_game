"""The farm sky without its wall of glare (B1984, build 3748: world-ridge-air and world-ridge-vineyard-over showed a
flat gray-white sky, 206,209,204 from top to horizon, in every view toward the sun's side).

The sky picture (Assets/Ranch/Art/Sky/sky_farm_2k.hdr) is two to three times out of range in a sector about 90
degrees wide around the sun: blue sky there holds 1.3 to 3.4 where the rest of the sky holds 0.5 to 1.1, so on
screen it is one white sheet. This rolls that halo off: blue sky within 80 degrees of the sun is dimmed toward the
level of the sky beside it (most at 14 to 35 degrees off the sun), while the sun itself and its near glow (inside 3
degrees), the clouds (little color: left alone below 0.35 saturation) and the haze at the horizon keep their
values. What the halo loses is put back into the sun's own disc, channel by channel, so the picture's average
light stays where it was (printed; the ranch thread asked for within 5%).

Works in place:  python3 -I soften_sky_glare.py <sky_farm_2k.hdr> [--check]
A softened picture is recognized by its halo (a second run changes nothing, and says so).
"""
import sys
import numpy as np


def read_hdr(path):
    f = open(path, "rb")
    head = []
    while True:
        line = f.readline()
        head.append(line)
        if line.strip() == b"":
            break
    res = f.readline()
    parts = res.decode().split()
    h, w = int(parts[1]), int(parts[3])
    data = f.read()
    out = np.zeros((h, w, 4), np.uint8)
    i = 0
    for y in range(h):
        if data[i] == 2 and data[i + 1] == 2:
            i += 4
            for c in range(4):
                x = 0
                while x < w:
                    n = data[i]; i += 1
                    if n > 128:
                        n -= 128
                        out[y, x:x + n, c] = data[i]; i += 1
                    else:
                        out[y, x:x + n, c] = np.frombuffer(data[i:i + n], np.uint8); i += n
                    x += n
        else:
            out[y] = np.frombuffer(data[i:i + w * 4], np.uint8).reshape(w, 4); i += w * 4
    e = out[..., 3].astype(np.int32)
    m = np.where(e > 0, np.ldexp(1.0, e - 136), 0).astype(np.float64)
    return out[..., :3].astype(np.float64) * m[..., None], b"".join(head), res


def to_rgbe(rgb):
    m = rgb.max(-1)
    e = np.where(m > 1e-32, np.floor(np.log2(np.maximum(m, 1e-32))) + 1, 0).astype(np.int32)
    scale = np.where(m > 1e-32, np.ldexp(1.0, 8 - e), 0)
    out = np.zeros(rgb.shape[:2] + (4,), np.uint8)
    out[..., :3] = np.clip(np.floor(rgb * scale[..., None]), 0, 255).astype(np.uint8)
    out[..., 3] = np.where(m > 1e-32, e + 128, 0).astype(np.uint8)
    return out


def rle_row(row):
    """One channel of one scanline, Radiance run-length coded."""
    out = bytearray()
    n = len(row)
    change = np.flatnonzero(np.diff(row)) + 1
    starts = np.concatenate(([0], change))
    lens = np.diff(np.concatenate((starts, [n])))
    lit_from = None
    for s, ln in zip(starts.tolist(), lens.tolist()):
        if ln >= 3:
            if lit_from is not None:
                _flush(out, row, lit_from, s); lit_from = None
            v = int(row[s])
            while ln > 0:
                k = min(127, ln)
                out += bytes((128 + k, v)); ln -= k
        elif lit_from is None:
            lit_from = s
    if lit_from is not None:
        _flush(out, row, lit_from, n)
    return out


def _flush(out, row, a, b):
    while a < b:
        k = min(128, b - a)
        out.append(k); out += row[a:a + k].tobytes(); a += k


def write_hdr(path, rgb, head, res):
    px = to_rgbe(rgb)
    h, w = px.shape[:2]
    f = open(path, "wb")
    f.write(head); f.write(res)
    for y in range(h):
        f.write(bytes((2, 2, w >> 8, w & 255)))
        for c in range(4):
            f.write(rle_row(px[y, :, c]))
    f.close()


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def soften(a):
    h, w = a.shape[:2]
    el = np.radians(90 - (np.arange(h) + 0.5) / h * 180)[:, None]
    az = np.radians((np.arange(w) + 0.5) / w * 360)[None, :]
    d = np.stack([np.cos(el) * np.cos(az), np.cos(el) * np.sin(az), np.sin(el) * np.ones_like(az)], -1)
    area = np.cos(el) * np.ones_like(az)                       # each pixel's share of the sphere
    m = a.max(-1)
    sy, sx = np.unravel_index(np.argmax(m), m.shape)
    theta = np.degrees(np.arccos(np.clip(d @ d[sy, sx], -1, 1)))
    sat = 1 - a.min(-1) / np.maximum(m, 1e-9)
    # how far blue sky at this angle from the sun comes down: nothing at the sun, most at 14 to 35 degrees
    down = smooth(3, 14, theta) * (1 - smooth(35, 80, theta))
    factor = 1 - 0.58 * down
    colored = smooth(0.35, 0.62, sat)                          # blue sky yes, white cloud and gray haze no
    above = smooth(-2, 6, np.degrees(el)) * np.ones_like(az)   # the ground half stays as it is
    g = 1 - (1 - factor) * colored * above
    out = a * g[..., None]
    core = theta < 2.5
    lost = ((a - out) * area[..., None]).sum((0, 1))
    have = (out * area[..., None])[core].sum(0)
    gain = 1 + lost / np.maximum(have, 1e-9)
    out[core] *= gain
    before = (a * area[..., None]).sum((0, 1)) / area.sum()
    after = (out * area[..., None]).sum((0, 1)) / area.sum()
    return out, dict(sun=(int(sx), int(sy)), before=before, after=after, gain=gain,
                     halo=float(np.median(m[(theta > 20) & (theta < 35) & (sat > 0.62) & (np.degrees(el) > 10) * np.ones_like(az, bool)])))


if __name__ == "__main__":
    path = sys.argv[1]
    a, head, res = read_hdr(path)
    out, info = soften(a)
    print("sun at column %d, row %d" % info["sun"])
    print("blue sky 20 to 35 degrees off the sun, median of its strongest channel: %.2f" % info["halo"])
    if info["halo"] < 1.6:
        print("RESULT already softened: nothing changed")
        sys.exit(0)
    print("average light before", np.round(info["before"], 4), "after", np.round(info["after"], 4),
          "ratio", np.round(info["after"] / info["before"], 4), "sun disc gain", np.round(info["gain"], 3))
    if "--check" not in sys.argv:
        write_hdr(path, out, head, res)
        back, _, _ = read_hdr(path)
        print("RESULT written; read back, largest relative error %.4f" % float(np.abs(back - out).max() / out.max()))
