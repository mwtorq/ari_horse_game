"""Wear on the city's sidewalks and the soft shade where street furniture meets them (B2103). The paving was the same clean
slab from corner to corner, and benches, racks and hydrants met it with no shade at their feet, so in a street's shadow
they looked laid on top of the picture. One gray picture, drawn by the World/StreetWear shader (middle gray = no change):
  u 0 to 0.5    a strip of sidewalk, 5 m across (u 0 at the curb) and 16 m along, repeating along v: trodden gum, drips,
                spills, broad soft stains, and the line people walk, rubbed a little paler
  u 0.5 to 1    the shade at the foot of a solid thing (v 0 to 0.25), of a thing on legs at its two ends (0.25 to 0.5),
                and of a round foot (0.5 to 0.75); and the dirt along the foot of a building's wall (0.75 to 1, B2174): the
                wall is at u 0.5, 0.9 m of paving runs out from it, and 6.8 m along, its two ends alike so pieces join up
Run from unity/: python3 -I Tools/city/make_sidewalk_wear.py        (a few seconds)
"""
import math, os
import numpy as np
from PIL import Image
from scipy.ndimage import gaussian_filter

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/CityLife/Art/Sidewalk_Wear.png")
W, H = 512, 2048
ACROSS, ALONG = 5.0, 16.0
PX, PY = W / ACROSS, H / ALONG
PALE = 0.10                                 # an even light spot at u 0.5, v 0.5, in the gap between the halves: the squares poured later (B2253)


def noise(rng, sy, sx):
    a = gaussian_filter(rng.standard_normal((H, W)), (sy, sx), mode=("wrap", "nearest"))
    return (a - a.mean()) / a.std()


def blot(out, x, y, rx, ry, depth, hard):
    """An oval spot at x, y in meters; the picture wraps along y. hard: 0 soft to 1 sharp-edged."""
    r = int(max(rx * PX, ry * PY) * 2) + 2
    yy, xx = np.mgrid[-r:r + 1, -r:r + 1].astype(float)
    d = np.hypot(xx / (rx * PX), yy / (ry * PY))
    p = depth * np.clip((1.25 - d) / (1.25 - 0.9 * hard), 0, 1)
    ys, xs = (int(y * PY) + np.arange(-r, r + 1)) % H, int(x * PX) + np.arange(-r, r + 1)
    ok = (xs >= 0) & (xs < W)
    out[np.ix_(ys, xs[ok])] += p[:, ok]


def strip():
    rng = np.random.default_rng(2103)
    x = (np.arange(W) + 0.5) / PX
    broad, mid, fine = noise(rng, 120, 60), noise(rng, 26, 18), noise(rng, 3, 3)
    out = -0.055 * np.clip(broad, -0.6, 2) - 0.042 * np.clip(mid, 0, 2.5) + 0.010 * fine
    out += 0.035 * np.exp(-((x - 0.75) / 0.45) ** 2)[None, :]                    # where people walk
    out -= 0.075 * np.exp(-((x - 0.26) / 0.22) ** 2)[None, :] * (0.8 + 0.3 * np.clip(mid, -1, 1))          # grime along the curb
    for _ in range(190):                                                        # gum, trodden flat and gone black
        near = rng.random() < 0.65
        gx = abs(rng.normal(0.9, 0.7)) if near else rng.uniform(0.1, 4.9)
        r = 0.008 + 0.016 * rng.random() ** 2
        blot(out, gx, rng.uniform(0, ALONG), r, r * rng.uniform(0.8, 1.2), -0.04 - 0.13 * rng.random() ** 2, 0.7)
    for _ in range(14):                                                         # spills, with a darker rim, and a run of drips
        sx, sy, r = rng.uniform(0.5, 4.5), rng.uniform(0, ALONG), rng.uniform(0.09, 0.26)
        blot(out, sx, sy, r, r * rng.uniform(0.8, 1.5), -0.11, 0.6)
        blot(out, sx, sy, r * 0.82, r * 0.9, 0.045, 0.5)
        turn = rng.uniform(0, 2 * math.pi)
        for k in range(rng.integers(3, 9)):
            far = r + 0.12 + k * rng.uniform(0.07, 0.16)
            q = rng.uniform(0.008, 0.02)
            blot(out, sx + math.cos(turn) * far + rng.normal(0, 0.02), sy + math.sin(turn) * far + rng.normal(0, 0.02), q, q, -0.11, 0.8)
    edge = np.clip((ACROSS - x) / 1.0, 0, 1)                                    # fades out toward the walls
    return out * (edge * edge * (3 - 2 * edge))[None, :]


def feet():
    n = 512
    q = (np.arange(n) + 0.5) / n * 2 - 1
    X, Y = np.meshgrid(q, q)
    solid = np.clip((1 - np.maximum(np.hypot(np.clip(np.abs(X) - 0.45, 0, 1), np.clip(np.abs(Y) - 0.45, 0, 1)) / 0.55, 0)), 0, 1)
    solid = -0.36 * solid ** 1.25
    under = np.clip(1 - (np.abs(X) / 0.98) ** 4, 0, 1) * np.clip(1 - np.abs(Y) ** 2.2, 0, 1)
    ends = np.exp(-((np.abs(X) - 0.80) / 0.085) ** 2) * np.clip(1 - np.abs(Y) ** 3, 0, 1)
    legs = -0.23 * under - 0.12 * ends
    R = np.hypot(X, Y)
    foot = -0.15 * np.clip(1 - R, 0, 1) ** 0.8 - 0.22 * np.clip(1 - R / 0.5, 0, 1)
    rim = np.clip((1 - np.maximum(np.abs(X), np.abs(Y))) / 0.06, 0, 1)
    none = np.zeros((n, n))
    return np.concatenate([a * rim for a in (solid, legs, foot, none)], 0)


def wall():
    """What gathers where a wall meets the paving: a black line of dirt in the joint, damp and splash above it in patches,
    runs from the downspouts, and butts, gum and grit blown against the wall."""
    n = 512
    rng = np.random.default_rng(2174)
    far = (np.arange(n) + 0.5) / n * 0.9                                        # meters from the wall
    along = np.arange(n) / n * 2 * math.pi
    def wave(k0, k1):                                                           # uneven along the wall, the same at both ends
        w = sum(np.cos(along * k + rng.uniform(0, 7)) / math.sqrt(k) for k in range(k0, k1))
        return (w - w.min()) / (w.max() - w.min())
    grain = gaussian_filter(rng.standard_normal((n, n)), 2.2, mode=("wrap", "nearest"))
    grain /= grain.std()
    joint = np.exp(-far[None, :] / (0.02 + 0.035 * wave(2, 24)[:, None]))
    band = np.exp(-(far[None, :] / (0.14 + 0.3 * wave(1, 12)[:, None])) ** 1.5)
    out = -0.28 * joint - 0.19 * band * (0.75 + 0.25 * wave(3, 40)[:, None]) + 0.014 * grain * (0.4 + band)
    yy, xx = np.mgrid[0:n, 0:n].astype(float)
    def spot(x, y, rx, ry, depth):
        dy = (yy - y / 6.8 * n + n / 2) % n - n / 2
        d = np.hypot((xx - x / 0.9 * n) / (rx / 0.9 * n), dy / (ry / 6.8 * n))
        return depth * np.clip((1 - d) * 3, 0, 1)
    for y in (1.3, 5.2):                                                        # a run of damp out from a downspout
        for k in range(5):
            out += spot(0.08 + 0.1 * k, y + rng.normal(0, 0.05), 0.13 + 0.012 * k, 0.1 + 0.05 * k, -0.045)
    for _ in range(90):
        r = rng.uniform(0.008, 0.02)
        out += spot(min(abs(rng.normal(0, 0.28)) + 0.01, 0.85), rng.uniform(0, 6.8), r, r * rng.uniform(0.8, 2.2), -rng.uniform(0.08, 0.2) if rng.random() < 0.8 else 0.16)
    edge = np.clip((0.9 - far) / 0.3, 0, 1)
    return np.maximum(out, -0.42) * (edge * edge * (3 - 2 * edge))[None, :]


if __name__ == "__main__":
    right = feet()
    right[-512:] = wall()
    both = np.concatenate([strip(), right], 1)
    both[1016:1032, 508:516] = PALE
    # row 0 of a picture is its top; in the game v runs up from the bottom
    im = Image.fromarray(np.clip(np.round(128 + both * 255), 0, 255).astype(np.uint8), "L").transpose(Image.FLIP_TOP_BOTTOM)
    im.save(OUT, optimize=True)
    print("Sidewalk_Wear.png", im.size, both.min().round(2), both.max().round(2))
