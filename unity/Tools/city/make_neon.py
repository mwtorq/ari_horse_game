"""The neon signs in the city's shop windows (B2493): a horseshoe, a boot, a hat and a coffee cup, bent from glass tubes.

    python3 -I unity/Tools/city/make_neon.py        (about a second)

Writes unity/Assets/CityLife/Art/Neon_Signs.png, four cells of 256: color = the light of the tubes and the halo around them,
alpha = how much the glass tube itself hides of the shop behind it (CityLife/Neon).
Cells, from the top left: horseshoe, boot; hat, cup. CityLifeBuild.Neon picks them by what the shop sells.
"""
import math, os
import numpy as np
from PIL import Image, ImageDraw
from scipy.ndimage import gaussian_filter, distance_transform_edt

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/CityLife/Art/Neon_Signs.png")
N, S = 256, 4                                                                # a cell, and how much finer it is drawn
AMBER, PINK, TEAL, GOLD, WHITE, BLUE = (1.0, .20, .035), (1.0, .07, .22), (.04, .80, .62), (1.0, .46, .05), (1.0, .74, .46), (.08, .30, 1.0)


def curve(pts, close=False, n=24):
    """A smooth line through the points, as a bent tube."""
    P = [np.array(p, float) for p in pts]
    if close: P = [P[-1]] + P + [P[0], P[1]]
    else: P = [2 * P[0] - P[1]] + P + [2 * P[-1] - P[-2]]
    out = []
    for a, b, c, d in zip(P, P[1:], P[2:], P[3:]):
        for k in range(n):
            t = k / n; out.append(0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t ** 3))
    return out + [P[-2]]


def cell(tubes):
    light, cover = np.zeros((N, N, 3)), np.zeros((N, N))
    for pts, color, wide in tubes:
        im = Image.new("L", (N * S, N * S), 0); d = ImageDraw.Draw(im); q = [(x * N * S, y * N * S) for x, y in pts]
        r = wide * N * S / 2; d.line(q, fill=255, width=max(1, int(2 * r)), joint="curve")
        for x, y in q[::3] + [q[0], q[-1]]: d.ellipse((x - r, y - r, x + r, y + r), fill=255)
        on = np.asarray(im) > 127
        deep = np.clip(distance_transform_edt(on) / r, 0, 1).reshape(N, S, N, S).mean((1, 3)); tube = on.reshape(N, S, N, S).mean((1, 3))
        c = np.array(color)
        # paler down the middle of the tube, where you look through the most glowing gas
        core = c[None, None] * (0.62 + 0.38 * deep[..., None]) + (1 - c)[None, None] * (0.50 * deep[..., None] ** 3)
        light = light * (1 - tube[..., None]) + core * tube[..., None]; cover = cover * (1 - tube) + tube
        light += c * (0.55 * gaussian_filter(tube, 4)[..., None] + 0.50 * gaussian_filter(tube, 13)[..., None]) * (1 - 0.7 * tube[..., None])
    y, x = np.mgrid[0:N, 0:N] / (N - 1) * 2 - 1
    light *= (np.clip((1 - np.maximum(abs(x), abs(y))) / 0.16, 0, 1) ** 1.5)[..., None]          # nothing at the cell's rim
    return light, cover


def arc(cx, cy, rx, ry, a0, a1, n=60):
    return [(cx + rx * math.cos(math.radians(a0 + (a1 - a0) * i / n)), cy + ry * math.sin(math.radians(a0 + (a1 - a0) * i / n))) for i in range(n + 1)]


shoe = curve([(.30, .82), (.235, .62), (.20, .44), (.27, .26), (.50, .165), (.73, .26), (.80, .44), (.765, .62), (.70, .82)])
inner = curve([(.395, .80), (.345, .61), (.315, .45), (.36, .335), (.50, .275), (.64, .335), (.685, .45), (.655, .61), (.605, .80)])
nails = [[(x, y), (x + .001, y + .001)] for x, y in ((.262, .50), (.288, .62), (.738, .50), (.712, .62), (.325, .275), (.675, .275))]
boot = curve([(.34, .17), (.345, .36), (.33, .55), (.29, .72), (.29, .83)], n=12) + [(.40, .83), (.405, .775)] + curve([(.405, .775), (.55, .82), (.72, .835), (.80, .80), (.77, .72), (.64, .65), (.575, .54), (.58, .36), (.60, .17)], n=12) + curve([(.60, .17), (.53, .195), (.47, .245), (.41, .195), (.34, .17)], n=12)
star = [(.465 + r * math.sin(math.radians(36 * k)), .43 - r * math.cos(math.radians(36 * k))) for k, r in ((k, .075 if k % 2 == 0 else .032) for k in range(11))]
brim = curve([(.13, .56), (.22, .64), (.50, .70), (.78, .64), (.87, .56), (.76, .595), (.50, .615), (.24, .595)], True)
crown = curve([(.30, .595), (.325, .42), (.385, .315), (.455, .325), (.50, .36), (.545, .325), (.615, .315), (.675, .42), (.70, .595)])
band = curve([(.312, .52), (.50, .548), (.688, .52)])
cup = curve([(.27, .47), (.28, .62), (.34, .745), (.47, .785), (.60, .745), (.66, .62), (.67, .47)]) + [(.27, .47)]
ear = curve([(.665, .52), (.755, .505), (.785, .58), (.735, .665), (.645, .675)])
plate = curve([(.20, .835), (.47, .865), (.74, .835)])
steam = [curve([(x, .405), (x - .035, .345), (x + .03, .275), (x - .005, .20)]) for x in (.375, .475, .575)]
T = .021
cells = [cell([(shoe, AMBER, T), (inner, AMBER, T)] + [(n, WHITE, .017) for n in nails]), cell([(boot, PINK, T), (star, TEAL, .016)]),
         cell([(brim, GOLD, T), (crown, GOLD, T), (band, BLUE, T)]), cell([(cup, WHITE, T), (ear, WHITE, T), (plate, WHITE, T)] + [(s, TEAL, .016) for s in steam])]
light = np.vstack([np.hstack([cells[0][0], cells[1][0]]), np.hstack([cells[2][0], cells[3][0]])]); cover = np.vstack([np.hstack([cells[0][1], cells[1][1]]), np.hstack([cells[2][1], cells[3][1]])])
v = np.clip(light, 0, 1); rgb = np.where(v <= .0031308, v * 12.92, 1.055 * v ** (1 / 2.4) - .055)
Image.fromarray((np.dstack([rgb, cover]) * 255 + .5).clip(0, 255).astype(np.uint8), "RGBA").save(OUT, optimize=True)
print("RESULT", OUT, os.path.getsize(OUT) // 1024, "KB")
