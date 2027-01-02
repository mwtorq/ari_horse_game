#!/usr/bin/env python3
"""The city's pigeon (B2372): one low body of a rock dove, written as plain numbers for CityLifeBuild.Pigeons.

    python3 make_pigeon.py            writes Assets/CityLife/Data/pigeon.json

Unity axes, in meters: the beak points along +z, up is y, the ground is y = 0 under the hips. Every corner carries the
part it belongs to, which the shader CityLife/Pigeon moves: 0 body and tail, 1 neck and head, 2 and 3 the open wings,
4 legs, 5 the folded wings. Colors are as on a screen; alpha marks the neck's green and purple shine. Own work.
"""
import json, math, os
import numpy as np

V, N, C, P, T = [], [], [], [], []
GRAY, PALE, DARK, BAR = (.43, .46, .52), (.60, .63, .67), (.24, .26, .31), (.13, .14, .17)
RED, BEAK, CERE, EYE, WHITE = (.55, .25, .23), (.16, .15, .16), (.82, .80, .78), (.80, .34, .08), (.78, .79, .81)


def add(grid, part, color, closed=True):
    """A skin over rows of points; color(row, column) gives its paint. Normals are smooth."""
    g = np.array(grid, float); R, K = g.shape[:2]; at = len(V)
    du = np.roll(g, -1, 1) - np.roll(g, 1, 1) if closed else np.gradient(g, axis=1)
    dv = np.gradient(g, axis=0)
    n = np.cross(du, dv); n /= np.maximum(np.linalg.norm(n, axis=2, keepdims=True), 1e-9)
    mid = g.mean(1, keepdims=True)
    if closed and ((g - mid) * n).sum() < 0: n = -n
    for r in range(R):
        for k in range(K): V.append(g[r, k]); N.append(n[r, k]); C.append(color(r, k)); P.append(part)
    for r in range(R - 1):
        for k in range(K if closed else K - 1):
            a, b, c, d = at + r * K + k, at + r * K + (k + 1) % K, at + (r + 1) * K + (k + 1) % K, at + (r + 1) * K + k
            for t in ((a, b, c), (a, c, d)):
                f = np.cross(np.array(V[t[1]]) - V[t[0]], np.array(V[t[2]]) - V[t[0]])
                if np.linalg.norm(f) < 1e-12: continue
                T.extend(t if f @ (np.array(N[t[0]]) + N[t[1]] + N[t[2]]) < 0 else t[::-1])        # Unity: clockwise is the front


def ring(c, w, h, tilt, k=10):
    """An oval around c, w wide and h high, leaning back by tilt (0 = facing along z, 90 degrees = lying flat)."""
    a = np.arange(k) / k * 2 * math.pi
    return [(c[0] + w * math.cos(q), c[1] + h * math.sin(q) * math.cos(tilt), c[2] - h * math.sin(q) * math.sin(tilt)) for q in a]


# the body, from the root of the tail to the breast
body = [(-.108, .117, .008, .006), (-.085, .118, .029, .018), (-.05, .117, .046, .038), (-.01, .117, .055, .052), (.03, .121, .056, .057),
        (.06, .130, .050, .053), (.082, .143, .038, .041), (.094, .154, .020, .022)]
add([ring((0, y, z), w, h, 0) for z, y, w, h in body], 0, lambda r, k: (*(WHITE if r == 1 and 0 < k < 5 else PALE if r < 4 and k > 5 else GRAY), 0.7 if r > 5 else 0))
# neck and head
neck = [(.070, .140, .036, .040, .75), (.083, .163, .028, .031, 1.0), (.090, .186, .021, .023, 1.25), (.094, .203, .0172, .020, 1.45), (.099, .217, .0172, .0215, 1.55),
        (.102, .229, .0135, .0165, 1.55), (.103, .2365, .004, .005, 1.55)]
add([ring((0, y, z), w, h, t) for z, y, w, h, t in neck], 1, lambda r, k: (*(DARK if r > 2 else GRAY), (.7, 1, .8, .2, 0, 0, 0)[r]))
add([ring((0, .2185 - i * .0035, .117 + i * .0105), .0048 - i * .0019, .0045 - i * .0018, 0, 5) for i in range(3)], 1, lambda r, k: (*(CERE if r == 0 and 0 < k < 3 else BEAK), 0))
for s in (-1, 1):
    add([[(s * (.0168 + .0012 * (1 - q)), .2225 + .0034 * q * math.sin(a), .1045 + .0034 * q * math.cos(a)) for a in np.arange(6) / 6 * 2 * math.pi] for q in (0.05, 1)], 1,
        lambda r, k: (*((.03, .02, .02) if r == 0 else EYE), 0))
# the tail: a flat fan with its dark band
add([[(x * w, y + .004 * (1 - abs(x)) + s * .0022, z) for x, s in ((-1, 0), (-.5, 1), (0, 1), (.5, 1), (1, 0), (.5, -1), (0, -1), (-.5, -1))]
     for z, y, w in ((-.085, .118, .024), (-.125, .111, .029), (-.155, .105, .034), (-.172, .1015, .036), (-.186, .099, .035))], 0, lambda r, k: (*((GRAY, GRAY, GRAY, BAR, BAR)[r]), 0))
# folded wings along the sides, two dark bars across each, the long feathers crossing over the tail
for s in (-1, 1):
    fold = [(.062, .134, .040, .004, .010), (.045, .134, .047, .009, .030), (.015, .130, .050, .011, .040), (-.02, .125, .047, .011, .038), (-.045, .122, .042, .010, .033),
            (-.06, .120, .038, .009, .029), (-.085, .117, .030, .007, .022), (-.12, .112, .018, .005, .013), (-.16, .105, .006, .002, .004)]
    add([[(s * (x + w * math.cos(a)), y + h * math.sin(a) * .96 + .004, z - .012 * math.sin(a)) for a in np.arange(8) / 8 * 2 * math.pi] for z, y, x, w, h in fold], 5,
        lambda r, k: (*((GRAY, PALE, PALE, BAR, PALE, BAR, GRAY, DARK, BAR)[r]), 0))
# legs: a feathered thigh, a red shank, three toes ahead and one behind
for s in (-1, 1):
    add([ring((s * .020, y, z), w, w, math.pi / 2, 6) for y, z, w in ((.088, -.004, .015), (.066, -.004, .009), (.056, -.006, .0045))], 4, lambda r, k: (*PALE, 0))
    add([ring((s * .020, y, z), w, w, math.pi / 2, 5) for y, z, w in ((.060, -.006, .0036), (.03, -.002, .0031), (.006, .001, .0036))], 4, lambda r, k: (*RED, 0))
    for a, L in ((-.45, .026), (0, .030), (.45, .026), (math.pi, .014)):
        d, e = (math.sin(a), math.cos(a)), (math.cos(a), -math.sin(a))
        add([[(s * .020 + d[0] * q * L + e[0] * u * .0030, h, d[1] * q * L + .001 + e[1] * u * .0030) for u, h in ((-1, .0015), (0, .0065 - .004 * q), (1, .0015))] for q in (0, .6, 1)], 4,
            lambda r, k: (*RED, 0), closed=False)
# open wings, both faces: paler below, bars and dark tips above
for s in (-1, 1):
    rows = []
    for i in range(7):
        q = i / 6
        lead, chord = .062 + .020 * math.sin(q * math.pi * .9) - .075 * max(0, q - .55) / .45, (.115, .118, .116, .108, .092, .062, .012)[i]
        rows.append([(s * (.030 + .285 * q), .137 + .012 * math.sin(u * math.pi) * (1 - q), lead - chord * u) for u in (0, .3, .58, .72, .86, 1)])
    paint = lambda r, k: (*(DARK if r > 4 or k == 5 and r > 2 else BAR if k in (3, 5) and r < 4 else PALE), 0)
    for up in (1, -1):
        at, n0 = len(V), len(T)
        add(rows, 2 if s < 0 else 3, paint if up > 0 else (lambda r, k: (*(WHITE if r < 4 else GRAY), 0)), closed=False)
        ny = sum(N[i][1] for i in range(at, len(V)))
        if ny * up < 0:
            for i in range(at, len(V)): N[i] = -np.array(N[i])
            T[n0:] = [x for t in zip(T[n0::3], T[n0 + 1::3], T[n0 + 2::3]) for x in t[::-1]]

# a pigeon stands low: the body 18 mm down, on shorter legs
V = [np.array(v) * (1, .78, 1) if p == 4 else np.array(v) - (0, .018, 0) for v, p in zip(V, P)]
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'Assets', 'CityLife', 'Data', 'pigeon.json')
flat = lambda a, d: [round(float(x), d) for row in a for x in row]
json.dump({"about": "The city's pigeon, made by Tools/city/make_pigeon.py (B2372). Own work.", "v": flat(V, 4), "n": flat(N, 2), "c": flat(C, 2), "part": P, "t": [int(i) for i in T]},
          open(out, 'w'), separators=(',', ':'))
print(len(V), 'corners,', len(T) // 3, 'triangles, height', round(max(v[1] for v in V), 3), 'length', round(max(v[2] for v in V) - min(v[2] for v in V), 3), os.path.getsize(out), 'bytes')
