"""The windows of the towns' wooden houses and stores (B2218; build 3765: every one was a flat black hole in the wall).

An old sash window by day shows the sky in its panes and, behind them, curtains and a roller shade. The houses' panes are laid
out at 1 m to a unit, with the middle of the wall at 0 and the ground at 0, and every house has its windows at the same places:
2.5 and 3 m either side of the middle (gable walls and fronts) and in the middle, 1.1 to 2.4 m up downstairs and 3.7 to 5 m
upstairs, with a small gable window from 6 m. So one picture 8 m wide and high holds the curtains of each of them, and no model
has to change. WorldTown puts it on the houses as t_houseglass in place of t_glass.

    town_house_glass_diff.jpg   the panes' pale coat (partly metal, so it mirrors the sky) and the curtains
    town_house_glass_mask.png   R metal, A smoothness
    town_house_glass_nor.jpg    the slight waves of old glass
    town_house_glass_glow.jpg   what lights up after dark: the lit room, softer through the curtains

Run from unity/:  python3 -I Tools/world/make_house_glass.py Assets/World/Art/Textures/Town
"""
import os, sys
import numpy as np
from PIL import Image

OUT, N, M = sys.argv[1], 2048, 8.0                 # pixels and meters a side
rng = np.random.default_rng(2217)
U, V = np.meshgrid((np.arange(N) + 0.5) / N * M, (N - np.arange(N) - 0.5) / N * M)      # meters; v up
U = (U + M / 2) % M - M / 2                         # -4 to 4, as the houses count


def soft(x, lo, hi):
    t = np.clip((x - lo) / (hi - lo), 0, 1)
    return t * t * (3 - 2 * t)


def noise(seed, sx, sy):
    f = np.fft.fft2(np.random.default_rng(seed).normal(size=(N, N)))
    w = np.exp(-2 * np.pi ** 2 * ((np.fft.fftfreq(N)[None, :] * sx * N / M) ** 2 + (np.fft.fftfreq(N)[:, None] * sy * N / M) ** 2))
    x = np.real(np.fft.ifft2(f * w))
    return x / x.std()


glass = np.stack([np.full((N, N), c) for c in (0.50, 0.565, 0.60)], -1)
glass *= (1 + 0.05 * noise(1, 0.5, 0.25) + 0.015 * noise(2, 0.03, 0.03))[..., None]          # rooms darker and lighter, a little dust
cloth, cover = np.zeros((N, N, 3)), np.zeros((N, N))
folds = noise(3, 0.018, 0.9)


def hang(mask, color, depth=0.16, thin=0.0):
    """Cloth where mask is, in upright folds. thin = how much of the glass still shows through (lace)."""
    global cloth, cover
    shade = np.clip(1 + depth * folds, 0.55, 1.25)
    c = np.array(color)[None, None, :] * shade[..., None]
    k = np.clip(mask, 0, 1) * (1 - thin)
    cloth = cloth * (1 - k[..., None]) + c * k[..., None]
    cover = np.maximum(cover * (1 - k), 0) + k


def side(u0, out, v0, v1, width, color, tied=True):
    """A drape at a window's edge u0, out = +1 when the window lies to its right. Tied back: widest at the top and foot."""
    h = np.clip((V - v0) / (v1 - v0), 0, 1)
    w = width * (1 - 0.55 * np.exp(-((h - 0.34) / 0.16) ** 2) if tied else np.ones_like(h)) + 0.008 * folds
    d = (U - u0) * out
    hang((1 - soft(d, w - 0.012, w + 0.012)) * (d > -0.1) * (V > v0 - 0.1) * (V < v1 + 0.1), color)


def rect(u0, u1, v0, v1, e=0.006):
    return soft(U, u0 - e, u0 + e) * (1 - soft(U, u1 - e, u1 + e)) * soft(V, v0 - e, v0 + e) * (1 - soft(V, v1 - e, v1 + e))


LINEN, BLUE, ROSE, SHADE = (0.80, 0.77, 0.70), (0.42, 0.50, 0.58), (0.62, 0.42, 0.38), (0.74, 0.68, 0.54)
for lo, hi, up in ((1.1, 2.42, 0), (3.7, 5.0, 1)):
    # the window 3 m out shows its far edge (3.45), the one 2.5 m out its near edge (2.05): each gets the drape on that side
    for s, color in ((1, LINEN if up else BLUE), (-1, ROSE if up else LINEN)):
        if s < 0:
            side(-3.45, 1, lo, hi, 0.21, color); side(-2.05, -1, lo, hi, 0.21, color)
        else:
            side(3.45, -1, lo, hi, 0.21, color); side(2.05, 1, lo, hi, 0.21, color)
    side(-0.45, 1, lo, hi, 0.20, BLUE if up else LINEN); side(0.45, -1, lo, hi, 0.20, BLUE if up else LINEN)
# roller shades: partly down upstairs on the right, in the middle downstairs
hang(rect(2.0, 3.5, 4.66, 5.1), SHADE, 0.02); hang(rect(2.0, 3.5, 4.645, 4.66), (0.5, 0.45, 0.35), 0.0)
hang(rect(-0.5, 0.5, 2.16, 2.5), SHADE, 0.02); hang(rect(-0.5, 0.5, 2.145, 2.16), (0.5, 0.45, 0.35), 0.0)
# lace across the lower sash downstairs on the left, scalloped along its top
top = 1.72 + 0.02 * np.abs(np.sin(U * np.pi / 0.09))
dots = 0.5 + 0.5 * np.sin(U * 2 * np.pi / 0.045) * np.sin(V * 2 * np.pi / 0.045)
hang(rect(-3.5, -2.0, 1.0, 1.9) * (V < top) * (0.72 + 0.28 * (dots > 0.35)), (0.84, 0.83, 0.79), 0.12, 0.25)
# a plant on the sill behind the right window downstairs, and a vase in the gable
for cu, cv, r, n in ((2.72, 1.42, 0.16, 46), (-2.72, 4.0, 0.12, 30)):
    hang(rect(cu - 0.07, cu + 0.07, cv - 0.36, cv - 0.14), (0.52, 0.30, 0.20), 0.0)
    for _ in range(n):
        a, d = rng.uniform(0, 2 * np.pi), r * rng.uniform(0.1, 1.0)
        x, y, t = cu + np.cos(a) * d, cv + np.sin(a) * d * 0.9, rng.uniform(0, np.pi)
        du, dv = (U - x) * np.cos(t) + (V - y) * np.sin(t), -(U - x) * np.sin(t) + (V - y) * np.cos(t)
        g = rng.uniform(0.75, 1.2)
        hang(((du / 0.05) ** 2 + (dv / 0.018) ** 2 < 1).astype(float), (0.20 * g, 0.31 * g, 0.15 * g), 0.0)

seen = cover[..., None]
behind = cloth / np.maximum(seen, 1e-3) * np.array([0.84, 0.87, 0.88])              # seen through the glass
img = glass * (1 - seen) + behind * seen
Image.fromarray(np.uint8(np.clip(img, 0, 1) * 255 + 0.5)).save(os.path.join(OUT, "town_house_glass_diff.jpg"), quality=90)
metal = np.uint8(255 * (0.80 - 0.52 * cover))
mask = Image.merge("RGBA", [Image.fromarray(metal), Image.new("L", (N, N)), Image.new("L", (N, N)), Image.new("L", (N, N), 236)])
mask.resize((1024, 1024), Image.BOX).save(os.path.join(OUT, "town_house_glass_mask.png"), optimize=True)
wave = noise(4, 0.16, 0.24) * 0.0016 + noise(5, 0.05, 0.07) * 0.00016                                # meters
px = M / N
gx = (np.roll(wave, -1, 1) - np.roll(wave, 1, 1)) / (2 * px)
gy = (np.roll(wave, 1, 0) - np.roll(wave, -1, 0)) / (2 * px)
nz = 1 / np.sqrt(1 + gx ** 2 + gy ** 2)
nor = np.stack([-gx * nz, -gy * nz, nz], -1) * 0.5 + 0.5
Image.fromarray(np.uint8(nor * 255 + 0.5)).resize((1024, 1024), Image.BOX).save(os.path.join(OUT, "town_house_glass_nor.jpg"), quality=93)
# After dark you look into the room behind each window (B2541: the glow was soft blotches, so a lit window read as a stain of light):
# papered walls that fall off from a lamp, the ceiling's edge, a framed picture, a shelf or the top of a chair, all a little out of focus.
tone = np.ones((N, N, 3)) * np.array([1.0, 0.93, 0.84])


def put(mask, value, color=(1.0, 0.93, 0.84)):
    """A thing in the room: its own brightness times the light that falls there."""
    global thing, hue
    thing = thing * (1 - mask) + value * mask
    hue = hue * (1 - mask[..., None]) + np.array(color) * mask[..., None]


thing, hue, light, own = np.ones((N, N)), tone.copy(), np.clip(0.66 + 0.10 * noise(6, 0.35, 0.25), 0.45, 0.9), np.zeros((N, N))
for up, (v0, v1) in enumerate(((1.05, 2.45), (3.65, 5.05))):
    for w_, (u0, u1) in enumerate(((-3.55, -1.95), (-0.55, 0.55), (1.95, 3.55))):
        here = rect(u0 - 0.1, u1 + 0.1, v0 - 0.1, v1 + 0.1, 0.02)
        k = up * 3 + w_
        wall = ((1.0, 0.92, 0.80), (0.93, 0.95, 0.84), (1.0, 0.88, 0.78), (0.90, 0.93, 0.95), (1.0, 0.94, 0.82), (0.98, 0.90, 0.84))[k]
        paper = 1 + 0.05 * np.sign(np.sin(U * 2 * np.pi / 0.16))                              # striped wallpaper
        put(here, 0.80 * paper, wall)
        top = v1 - (0.52 if up else 0.20)                                                    # the ceiling: you look up at it from the street
        put(here * soft(V, top - 0.008, top + 0.008), 0.98, (1.0, 0.95, 0.88))
        put(here * rect(u0 - 0.1, u1 + 0.1, top - 0.055, top, 0.006), 0.58)                  # its molding
        mid = (u0 + u1) / 2
        lu, lv = (mid - 0.42, 0.10, mid + 0.34, mid + 0.40, mid - 0.14, mid - 0.36)[k], v0 + (0.62, 0.70, 0.66, 0.50, 0.56, 0.48)[k]
        fu = (mid + 0.26, -0.20, mid - 0.30, mid - 0.22, mid + 0.24, mid + 0.20)[k]           # a picture on the wall
        fw, fh, fv = (0.19, 0.11, 0.15, 0.16, 0.10, 0.17)[k], (0.14, 0.15, 0.19, 0.12, 0.13, 0.13)[k], top - (0.38, 0.34, 0.42, 0.28, 0.27, 0.28)[k]
        put(rect(fu - fw, fu + fw, fv - fh, fv + fh), 0.24, (0.80, 0.60, 0.42))
        put(rect(fu - fw + 0.025, fu + fw - 0.025, fv - fh + 0.025, fv + fh - 0.025), 0.88, (1.0, 0.95, 0.85))
        put(rect(fu - fw + 0.06, fu + fw - 0.06, fv - fh + 0.05, fv + fh - 0.05), 0.42, ((0.62, 0.78, 0.66), (0.80, 0.68, 0.52), (0.58, 0.70, 0.84))[k % 3])
        if k in (0, 4):                                                                      # a shelf of books and jars
            sv, x = v0 + 0.40, mid + 0.02
            put(rect(mid, u1, sv - 0.03, sv), 0.30, (0.78, 0.58, 0.40))
            r2 = np.random.default_rng(40 + k)
            while x < u1 - 0.1:
                bw, bh = r2.uniform(0.025, 0.055), r2.uniform(0.13, 0.22)
                put(rect(x, x + bw, sv, sv + bh, 0.004), r2.uniform(0.25, 0.65), ((0.9, 0.45, 0.35), (0.5, 0.65, 0.55), (0.55, 0.6, 0.85), (0.95, 0.8, 0.55))[r2.integers(4)])
                x += bw + 0.006 + (0.07 if r2.random() < 0.2 else 0)
        elif k in (2, 3, 5):                                                                 # the back of a chair, or a bed's headboard
            cu = mid - 0.20 if k != 5 else mid + 0.30
            bw, bt = (0.20, v0 + 0.34) if k == 2 else (0.42, v0 + 0.30)
            arch = bt + 0.05 * np.cos(np.clip((U - cu) / bw, -1, 1) * np.pi / 2)
            put(rect(cu - bw, cu + bw, v0 - 0.1, bt + 0.2) * (1 - soft(V, arch - 0.006, arch + 0.006)), 0.28, (0.80, 0.56, 0.38))
        d2 = (U - lu) ** 2 + ((V - lv) * 1.1) ** 2
        light = np.where(here > 0.5, 0.34 + 0.50 * np.exp(-d2 / 0.30) + 0.25 * np.exp(-d2 / 0.045), light)
        sh = np.clip((lv + 0.10 - V) / 0.20, 0, 1)                                           # its shade, wider at the foot, and its stand
        shade = rect(lu - 0.3, lu + 0.3, lv - 0.10, lv + 0.10, 0.004) * (1 - soft(np.abs(U - lu), 0.075 + 0.06 * sh - 0.006, 0.075 + 0.06 * sh + 0.006))
        put(rect(lu - 0.016, lu + 0.016, v0 - 0.1, lv - 0.10, 0.004), 0.20, (0.9, 0.7, 0.4))
        own = own * (1 - shade) + shade * (0.80 + 0.20 * np.exp(-((V - lv + 0.02) / 0.06) ** 2))
room = (thing * light)[..., None] * hue
room = room * (1 - (own > 0)[..., None] * np.clip(own * 2, 0, 1)[..., None]) + own[..., None] * np.array([1.0, 0.95, 0.84])
blur = np.exp(-2 * np.pi ** 2 * 0.011 ** 2 * ((np.fft.fftfreq(N)[None, :] * N / M) ** 2 + (np.fft.fftfreq(N)[:, None] * N / M) ** 2))
room = np.stack([np.real(np.fft.ifft2(np.fft.fft2(room[..., c]) * blur)) for c in range(3)], -1)
lit = np.clip(0.55 + 0.5 * light, 0, 1)[..., None]                                          # the curtains, lit from behind, brightest beside the lamp
glow = np.clip(room, 0, 1) ** 0.62 * (1 - seen) + np.clip(cloth / np.maximum(seen, 1e-3) * 1.05, 0, 1) * seen * 0.9 * lit
Image.fromarray(np.uint8(np.clip(glow, 0, 1) * 255 + 0.5)).resize((1024, 1024), Image.BOX).save(os.path.join(OUT, "town_house_glass_glow.jpg"), quality=88)
print("RESULT house glass: tilt mean %.2f degrees" % np.degrees(np.arctan(np.hypot(gx, gy)).mean()), "cover %.2f" % cover.mean())
