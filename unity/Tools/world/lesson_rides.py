"""Checks the riding lessons of the riding instructor's assistant (Assets/Jobs/Scripts/JobLesson.cs, B1810): reads the
five rides from the C# file, rides the student's horse along her line the way TravelerHorse turns, and fails when your
line or her track comes too near a wall, rail, jump or trough of the Equestrian Center.

    python3 -I Tools/world/lesson_rides.py [--draw OUT.png]        (from unity/)
"""
import math
import re
import sys

SRC = "Assets/Jobs/Scripts/JobLesson.cs"
CLEAR = 0.9                    # m from the middle of the horse to anything solid
SPEED = {1: 1.4, 2: 3.2, 3: 5.6}

# What stands there at a horse's height, as x0, z0, x1, z1 (LmEquestrian at 2895, 3609 turned 180, its ring's fence from
# make_world.py, and the yard's kit from Jobs/Editor/JobsBuild.cs).
SOLID = {
    "stable wall": (2855, 3558, 2861.3, 3619), "arena front left": (2860, 3622, 2891, 3622.6), "arena front right": (2899, 3622, 2930, 3622.6),
    "rail south left": (2865, 3625.9, 2893, 3626.1), "rail south right": (2897, 3625.9, 2925, 3626.1), "rail north": (2865, 3651.9, 2925, 3652.1),
    "rail west": (2864.9, 3626, 2865.1, 3652), "rail east": (2924.9, 3626, 2925.1, 3652),
    "jump west": (2877.3, 3638.7, 2882.7, 3639.3), "jump middle": (2892.3, 3632.7, 2897.7, 3633.3), "jump east": (2907.3, 3642.7, 2912.7, 3643.3),
    "ring fence west": (2880.9, 3563, 2881.1, 3607), "ring fence north": (2881, 3606.9, 2945, 3607.1), "bench": (2895.8, 3607.8, 2898.3, 3608.4),
    "yard trough": (2874.4, 3599.5, 2875.7, 3602.6), "yard post": (2875.7, 3611.6, 2876.5, 3612.5),
    "porch post left": (2885.7, 3616.9, 2886.8, 3618), "porch post right": (2903.2, 3616.9, 2904.4, 3618),
    "porch tree left": (2884, 3619.8, 2885.1, 3621), "porch tree right": (2904.9, 3619.8, 2906, 3621),
    "hitching rails and horses": (2868.5, 3572.5, 2873.2, 3581.8), "hay": (2868, 3590.5, 2874.4, 3596.5), "wash rack": (2870.5, 3565.5, 2874.7, 3569.5),
}


def rides():
    text = open(SRC, encoding="utf-8").read()
    body = text[text.index("Rides ="):text.index("public static readonly Vector2 Poles")]
    out = []
    for part in body.split("new Ride {")[1:]:
        num = lambda k, d: float(m.group(1)) if (m := re.search(k + r" = (-?[\d.]+)", part)) else d
        c = re.search(r"way = Circle\(([\d.]+)f, ([\d.]+)f, ([\d.]+)f\)", part)
        if c:
            x, z, r = map(float, c.groups())
            way = [(x + math.cos(a) * r, z + math.sin(a) * r) for a in (math.radians(-90 - i * 15) for i in range(24))]
        else:
            way = [(float(a), float(b)) for a, b in re.findall(r"Vector2\(([\d.]+)f, ([\d.]+)f\)", part)]
        out.append(dict(name=re.search(r'doing = "([^"]+)"', part).group(1), gait=int(num("gait", 1)), lane=num("lane", 0.0),
                        loop="loop = true" in part, way=way))
    return out


def smooth(a, loop):
    for _ in range(3):
        if len(a) <= 2:
            break
        n, b = len(a), []
        if not loop:
            b.append(a[0])
        for i in range(n if loop else n - 1):
            u, v = a[i], a[(i + 1) % n]
            mix = lambda t: (u[0] + (v[0] - u[0]) * t, u[1] + (v[1] - u[1]) * t)
            if loop or i > 0:
                b.append(mix(0.25))
            if loop or i < n - 2:
                b.append(mix(0.75))
        if not loop:
            b.append(a[-1])
        a = b
    return a + [a[0]] if loop else a


def line(r, lane):
    p, n = smooth(r["way"], r["loop"]), 0
    n = len(p)
    out = []
    for i in range(n):
        a = p[i - 1] if i else (p[n - 2] if r["loop"] else p[0])
        b = p[i + 1] if i < n - 1 else (p[1] if r["loop"] else p[-1])
        d = math.hypot(b[0] - a[0], b[1] - a[1])
        out.append((p[i][0] + (b[1] - a[1]) / d * lane, p[i][1] - (b[0] - a[0]) / d * lane))
    fine = []
    for (ax, az), (bx, bz) in zip(out, out[1:]):
        k = max(1, round(math.hypot(bx - ax, bz - az) / 0.1))
        fine += [(ax + (bx - ax) * i / k, az + (bz - az) * i / k) for i in range(k)]
    return fine + [out[-1]]


def ridden(path, speed):
    """Her horse along the line: aims a little ahead of where she is, steering as TravelerHorse does in a race."""
    x, z = path[0]
    h = math.degrees(math.atan2(path[8][0] - x, path[8][1] - z))
    s, steer, track, dt, t = 0, 0.0, [], 1 / 30, 0.0
    while s < len(path) - 12 and t < 200:
        for i in range(s, min(len(path), s + 40)):
            if math.dist(path[i], (x, z)) < math.dist(path[s], (x, z)):
                s = i
        ax, az = path[min(len(path) - 1, s + int(min(5.0, max(2.2, speed * 0.8)) * 10))]
        want = (math.degrees(math.atan2(ax - x, az - z)) - h + 180) % 360 - 180
        want = max(-1.0, min(1.0, want / 18))
        steer += max(-5 * dt, min(5 * dt, want - steer))
        h += steer * 72 * dt
        x, z, t = x + math.sin(math.radians(h)) * speed * dt, z + math.cos(math.radians(h)) * speed * dt, t + dt
        track.append((x, z))
    return track, t


def nearest(track):
    best = (99.0, "")
    for x, z in track:
        for name, (x0, z0, x1, z1) in SOLID.items():
            best = min(best, (math.hypot(max(x0 - x, 0, x - x1), max(z0 - z, 0, z - z1)), name))
    return best


def main():
    bad, drawn = 0, []
    for r in rides():
        you, her = line(r, 0.0), line(r, r["lane"])
        track, took = ridden(her, SPEED[r["gait"]])
        for who, t in (("you", you), ("Lily", track)):
            d, what = nearest(t)
            ok = d >= CLEAR
            bad += not ok
            print(f"{'ok  ' if ok else 'FAIL'} {r['name']}, {who}: {len(you) / 10:.0f} m, nearest is the {what}, {d:.1f} m")
        if took >= 200:
            bad += 1
            print("FAIL she never gets to the end")
        print(f"     Lily takes {took:.0f} s")
        drawn.append((r, you, track))
    if "--draw" in sys.argv:
        from PIL import Image, ImageDraw
        s = 14
        im = Image.new("RGB", (75 * s, 100 * s), (226, 214, 190))
        d = ImageDraw.Draw(im)
        at = lambda p: ((p[0] - 2857) * s, (3656 - p[1]) * s)
        for x0, z0, x1, z1 in SOLID.values():
            (a, b), (c, e) = at((x0, z1)), at((x1, z0))
            d.rectangle((a, b, max(c, a + 2), max(e, b + 2)), fill=(110, 80, 55))
        for (r, you, track), c in zip(drawn, ((190, 40, 40), (30, 90, 190), (20, 130, 60), (150, 60, 170), (220, 120, 20))):
            d.line([at(p) for p in you], fill=c, width=5)
            d.line([at(p) for p in track], fill=tuple(v // 2 + 110 for v in c), width=3)
        im.save(sys.argv[sys.argv.index("--draw") + 1])
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
