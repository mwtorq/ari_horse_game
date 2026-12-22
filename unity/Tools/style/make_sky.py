"""Paints the sky for the bright style prototype (B440): a clean blue gradient with soft, hand-painted-looking
cumulus clouds, as a 360 degree panorama (2048 x 1024, longitude across, zenith at the top).

Made from noise only, no photo and no outside art. The clouds are sampled on the sphere, so the picture has no
seam where it wraps and no pinch at the top.

Run from unity/:  python3 -I Tools/style/make_sky.py Assets/Style/Resources/Style/style_sky.jpg
"""
import sys
import numpy as np
from PIL import Image

W, H = 2048, 1024
ZENITH = np.array([0.25, 0.53, 0.92], np.float32)
MID = np.array([0.38, 0.66, 0.96], np.float32)
HORIZON = np.array([0.74, 0.89, 0.99], np.float32)      # the game's distance haze is set to match this
BELOW = np.array([0.66, 0.84, 0.96], np.float32)
CLOUD_LIT = np.array([1.00, 0.985, 0.95], np.float32)   # warm white tops
CLOUD_MID = np.array([0.93, 0.94, 0.98], np.float32)
CLOUD_SHADE = np.array([0.70, 0.78, 0.93], np.float32)  # lavender-blue undersides


def hash3(ix, iy, iz, seed):
    n = (ix * 73856093) ^ (iy * 19349663) ^ (iz * 83492791) ^ (seed * 2654435761)
    n = (n ^ (n >> 13)) * 1274126177
    n = n ^ (n >> 16)
    return (n & 0xFFFF).astype(np.float32) / 65535.0


def noise3(p, seed):
    i = np.floor(p).astype(np.int64)
    f = (p - i).astype(np.float32)
    f = f * f * (3 - 2 * f)
    out = np.zeros(p.shape[:-1], np.float32)
    for dx in (0, 1):
        for dy in (0, 1):
            for dz in (0, 1):
                w = (f[..., 0] if dx else 1 - f[..., 0]) * (f[..., 1] if dy else 1 - f[..., 1]) * (f[..., 2] if dz else 1 - f[..., 2])
                out += w * hash3(i[..., 0] + dx, i[..., 1] + dy, i[..., 2] + dz, seed)
    return out


def fbm(p, seed, octaves, gain=0.5):
    total = np.zeros(p.shape[:-1], np.float32)
    amp, norm = 1.0, 0.0
    for o in range(octaves):
        total += amp * noise3(p * (2.0 ** o), seed + o * 17)
        norm += amp
        amp *= gain
    return total / norm


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def main(out):
    lon = (np.arange(W, dtype=np.float32) + 0.5) / W * 2 * np.pi
    lat = (0.5 - (np.arange(H, dtype=np.float32) + 0.5) / H) * np.pi          # +pi/2 at the top row
    lon, lat = np.meshgrid(lon, lat)
    d = np.stack([np.cos(lat) * np.cos(lon), np.sin(lat), np.cos(lat) * np.sin(lon)], -1)
    up = d[..., 1]

    # sky gradient: deep at the zenith, pale haze at the horizon
    t = np.clip(up, 0, 1)
    sky = HORIZON + (MID - HORIZON) * smooth(0.0, 0.28, t)[..., None]
    sky = sky + (ZENITH - MID) * smooth(0.22, 0.95, t)[..., None]
    sky = np.where((up < 0)[..., None], BELOW + (HORIZON - BELOW) * smooth(-0.12, 0.0, up)[..., None], sky)

    # clouds live on a flat layer overhead: project the view ray onto it so they bunch toward the horizon
    k = 1.0 / np.maximum(up + 0.42, 0.05)
    p = np.stack([d[..., 0] * k, np.zeros_like(up), d[..., 2] * k], -1) * 0.62
    warp = np.stack([fbm(p * 1.7 + 11.3, 5, 3), np.zeros_like(up), fbm(p * 1.7 - 4.1, 9, 3)], -1) - 0.5
    shape = fbm(p + warp * 0.45, 1, 5, 0.50)
    # billows: rounded lumps along the edges, so the clouds read as puffy cumulus and not as wisps
    lumps = 1.0 - np.abs(fbm(p * 2.6 + 3.7, 41, 3) * 2.0 - 1.0)
    shape = shape + (lumps - 0.5) * 0.10
    cover = 0.505 + 0.02 * smooth(0.5, 0.95, up)                              # a little more open sky overhead
    cloud = smooth(cover, cover + 0.014, shape)
    cloud *= smooth(0.015, 0.10, up)                                         # fade into the horizon haze
    # shading: tops catch the light, bases fall into soft blue; three broad tones like a painted backdrop
    thick = smooth(cover, cover + 0.22, shape)
    detail = fbm(p * 3.1 + warp, 23, 3)
    light = np.clip(thick * 0.9 + (detail - 0.5) * 0.5, 0, 1)
    tone = np.where(light[..., None] < 0.45,
                    CLOUD_LIT + (CLOUD_MID - CLOUD_LIT) * smooth(0.15, 0.45, light)[..., None],
                    CLOUD_MID + (CLOUD_SHADE - CLOUD_MID) * smooth(0.45, 0.85, light)[..., None])
    # distant clouds take on the haze color
    far = smooth(0.30, 0.03, up)[..., None] * 0.55
    tone = tone * (1 - far) + HORIZON * far
    rgb = sky * (1 - cloud[..., None]) + tone * cloud[..., None]

    img = Image.fromarray((np.clip(rgb, 0, 1) * 255 + 0.5).astype(np.uint8), "RGB")
    img.save(out, quality=93)
    print("sky ->", out, img.size)


if __name__ == "__main__":
    main(sys.argv[-1])
