"""Undersides of the hooves (B1984). Each was one flat dark oval, which showed whenever a horse lay down, lifted a foot or had
its hooves picked. This paints what a picked-out bare hoof has: the wall's edge, the pale white line inside it, a dusty,
flaking sole, the bars, and the rubbery frog between two dark grooves, lying on the relief already in horse_coat_nor.jpg.
Each sole takes its tint from its own hoof wall. A finished picture carries "+soles" in its note and is skipped.
Run last, after coat_points.py, from unity/: python3 Tools/blender/coat_soles.py [--try] [picture ...]"""
import glob, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as nd

# Middle of each sole and the way its toe points, in thousandths of the picture, and a spot on the wall of the same hoof.
SOLES = [((41.5, 791.5), (1, 0), (923, 985)), ((53.5, 845), (-1, 0), (926, 406)), ((39, 902.5), (0, -1), (671, 96)), ((40, 964.5), (0, -1), (337, 86))]
R = 25.5                                                  # sole's half length; paint_hooves.py had paired soles and walls wrongly


def step(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1); return t * t * (3 - 2 * t)


def noise(rng, s, shape):
    q = nd.gaussian_filter(rng.standard_normal(shape), s, mode="wrap"); return q / q.std()


def sole(a, seed, c, toe, wall):
    N = len(a); K = N / 1000
    """Color and cover of one sole over the whole left strip of the picture."""
    yy, xx = np.mgrid[0:N, 0:int(92 * K)]; x, y = (xx + .5) / K - c[0], (yy + .5) / K - c[1]; rng = np.random.default_rng(seed)
    u, v = (x * toe[0] + y * toe[1]) / R, (x * toe[1] - y * toe[0]) / R          # toe ahead, across
    shape = u.shape; fine, mid, big = (noise(rng, s, shape) for s in (.6 * N / 1024, 1.6 * N / 1024, 5 * N / 1024)); r = np.hypot(u, v) + .012 * mid
    wx, wy = int(wall[0] * K), int(wall[1] * K); horn = np.median(a[wy - 3:wy + 4, wx - 3:wx + 4].reshape(-1, 3), 0)
    gray = horn.mean()
    base = np.array([.40, .35, .285]) * (.72 + .55 * np.clip(gray, .15, .6)) + .12 * (horn - gray)
    col = base * (1 + .07 * mid + .08 * big + .05 * fine)[..., None]
    flake = step(noise(rng, 1.1, shape) + .5 * big, 1.1, 1.9)[..., None]; col = col * (1 - .30 * flake)        # where sole has flaked off
    col *= (1 - .16 * step(r, .45, .05))[..., None]
    line = np.exp(-((r - .80) / .035) ** 2)[..., None]; line = line * (.30 + .12 * np.clip(big, -2, 2))[..., None]; col = col * (1 - line) + np.array([.52, .455, .35]) * line
    edge = step(r, .84, .89)[..., None]; rim = (horn * .85 + .05) * (1 + .03 * fine + .05 * mid)[..., None]; col = col * (1 - edge) + rim * edge
    # The frog: a wedge from the heel to a little ahead of the middle, a groove down each side and a cleft in its own middle.
    back = np.clip((.27 - u) / 1.1, 0, 1); half = .30 * back ** .75 * (1 - .25 * step(back, .85, 1)) + .012 * big; inside = half - np.abs(v) + .012 * mid
    frog = step(inside, -.01, .03) * step(u, .29, .22) * step(np.hypot(u / .98, v / 1.2), 1.0, .88)
    rubber = np.array([.270, .240, .208]) * (.85 + .5 * np.clip(gray, .15, .6)) * (1 + .09 * mid + .06 * big + .05 * fine)[..., None]
    col = col * (1 - frog[..., None]) + rubber * frog[..., None]
    groove = np.exp(-((np.abs(v) - half - .035) / .038) ** 2) * step(u, .30, .10) * step(u, -1.0, -.8)
    cleft = np.exp(-(v / .035) ** 2) * step(u, -.25, -.5) * step(u, -1.02, -.9)
    bar = np.exp(-((np.abs(v) - half - .125) / .035) ** 2) * step(u, -.15, -.4) * step(r, .9, .8)
    col = col * (1 + .22 * bar - .60 * np.clip(groove * (1 + .2 * mid), 0, 1) - .50 * cleft)[..., None]
    dust = step(big + .6 * mid, .2, 1.8)[..., None] * .22; col = col * (1 - dust) + np.array([.43, .37, .29]) * dust
    return np.clip(col, 0, 1), (1 - step(np.hypot(x / 30, y / 31), .99, 1.06))[..., None]


def main(only):
    done = 0
    for p in sorted(glob.glob("Assets/Breeds/Art/Textures/horse_coat_*.jpg") + glob.glob("Assets/Ranch/Art/Textures/horse_coat_*.jpg")):
        b = os.path.basename(p); im = Image.open(p); note = im.info.get("comment", b"")
        if only and b not in only or not note.startswith((b"life", b"hair")) or b"+soles" in note: continue
        N = im.size[0]; K = N / 1000
        a = np.asarray(im.convert("RGB"), np.float32) / 255; out = a.copy(); near = np.full((N, int(92 * K)), 9.)
        yy, xx = np.mgrid[0:N, 0:int(92 * K)]
        for i, (c, toe, wall) in enumerate(SOLES):
            col, m = sole(a, 11 + i, c, toe, wall); d = np.hypot((xx + .5) / K - c[0], (yy + .5) / K - c[1]); mine = (d < near)[..., None]; near = np.minimum(near if i else d, d)
            m = m * mine if i else m; box = out[:, :m.shape[1]]; box[:] = box * (1 - m) + col * m
        Image.fromarray((out * 255 + .5).clip(0, 255).astype(np.uint8)).save("/tmp/bn/" + p[7:] if "--try" in sys.argv else p, quality=93, comment=note + b"+soles"); done += 1
    print(done, "pictures")


if __name__ == "__main__":
    main([x for x in sys.argv[1:] if x != "--try"])
