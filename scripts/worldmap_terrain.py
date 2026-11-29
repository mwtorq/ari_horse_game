"""Python mirror of HorseGame/WorldMapLayout3D.swift `WorldMapTerrain` (keep formulas in sync)."""
import math

HALF = 3600.0

def clamp(v, a, b):
    return a if v < a else b if v > b else v

def smoothstep(e0, e1, x):
    t = clamp((x - e0) / (e1 - e0), 0.0, 1.0)
    return t * t * (3 - 2 * t)

def fract(v):
    return v - math.floor(v)

def hash2(i, j):
    return fract(math.sin(i * 127.1 + j * 311.7) * 43758.5453)

def vnoise(x, z):
    i = math.floor(x); j = math.floor(z)
    fx = x - i; fz = z - j
    ux = fx * fx * (3 - 2 * fx); uz = fz * fz * (3 - 2 * fz)
    a = hash2(i, j); b = hash2(i + 1, j); c = hash2(i, j + 1); d = hash2(i + 1, j + 1)
    return a + (b - a) * ux + (c - a) * uz + (a - b - c + d) * ux * uz

def fbm(x, z):
    s = 0.0; amp = 0.5; f = 1.0
    for _ in range(4):
        s += amp * vnoise(x * f, z * f)
        f *= 2.03; amp *= 0.5
    return s / 0.9375

def dist(x, z, cx, cz):
    return math.hypot(x - cx, z - cz)

def coast_x(z):
    return (-3080 + 150 * math.sin(z / 520) + 90 * math.sin(z / 233 + 1.3)
            + 250 * math.exp(-((z + 3050) / 420) ** 2))

BAY = (-640.0, 1290.0, 380.0, 200.0)
BASIN = (-2550.0, -3000.0, 72.0)
PONDS = [(-30, 42, 7), (520, -700, 38), (700, 120, 22), (-80, 900, 26),
         (-980, -400, 20), (1200, 980, 28), (-1200, 560, 22)]

def water_signed(x, z):
    s = sea_signed(x, z)
    for px, pz, pr in PONDS:
        s = min(s, dist(x, z, px, pz) - pr)
    return s

def sea_signed(x, z):
    s = x - coast_x(z)
    bx, bz, rx, rz = BAY
    e = math.hypot((x - bx) / rx, (z - bz) / rz)
    s = min(s, (e - 1) * min(rx, rz))
    if x < bx:
        hw = 120 + 40 * math.sin(x / 300)
        s = min(s, abs(z - bz) - hw)
    cx, cz, r = BASIN
    s = min(s, dist(x, z, cx, cz) - r)
    if x < cx:
        s = min(s, abs(z - cz) - 30)
    return s

def desert_mask(x, z):
    cx, cz, r = -2100.0, 2000.0, 560.0
    a = math.atan2(z - cz, x - cx)
    rr = r * 1.45 * (1 + 0.16 * math.sin(3 * a + 1.0) + 0.10 * math.sin(5 * a + 2.2)
                     + 0.10 * (fbm(x / 260, z / 260) - 0.5))
    return smoothstep(rr, rr - 160, dist(x, z, cx, cz))

def tundra_mask(x, z):
    cx, cz = 2500.0, 2300.0
    a = math.atan2(z - cz, x - cx)
    rr = 480 * 2.0 * (1 + 0.14 * math.sin(4 * a + 0.4) + 0.12 * (fbm(x / 300, z / 300) - 0.5))
    return smoothstep(rr, rr - 220, dist(x, z, cx, cz))

def city_mask(x, z):
    return smoothstep(400, 330, dist(x, z, 2800, -2550))

FLATS = [(0, 0, 70), (118, 12, 80), (736, -36, 50), (-160, 590, 80), (-80, -720, 60),
         (920, -640, 60), (-120, 820, 60), (980, 760, 60), (2100, -1950, 50), (-420, 1100, 40)]

def flat_factor(x, z):
    f = 1.0
    for cx, cz, r in FLATS:
        f *= smoothstep(r, r + 140, dist(x, z, cx, cz))
    return f

def forest_mask(x, z):
    return smoothstep(340, 280, dist(x, z, -180, -1280) * (1 + 0.15 * (fbm(x / 140, z / 140) - 0.5)))

def dark_mask(x, z):
    return smoothstep(300, 250, dist(x, z, 1180, -980) * (1 + 0.12 * (fbm(x / 120, z / 120) - 0.5)))

def land_height(x, z):
    roll = 9 * fbm(x / 650, z / 650) + 4 * (1 + math.sin(x / 410) * math.cos(z / 360))
    roll *= flat_factor(x, z)
    north = smoothstep(-2650, -3450, z) * (140 + 240 * fbm(x / 480, z / 480))
    ridge = 110 * math.exp(-(dist(x, z, 40, -2330) / 330) ** 2)
    tm = tundra_mask(x, z)
    peaks = tm * (40 + 300 * (1 - abs(2 * fbm(x / 380, z / 380) - 1)) ** 2)
    dm = desert_mask(x, z)
    dunes = dm * (5 + 10 * (0.5 + 0.5 * math.sin((x * 0.55 + z * 0.83) / 34
                                                    + 3 * math.sin(x / 160) + 2 * math.cos(z / 210))))
    d = dist(x, z, BASIN[0], BASIN[1])
    cliff = 60 * smoothstep(300, 110, d)
    h = roll + north + ridge + peaks + dunes + cliff
    cm = city_mask(x, z)
    return h * (1 - cm) + 4 * cm

def height(x, z):
    s = water_signed(x, z)
    if s >= 0:
        return 1.2 + land_height(x, z) * smoothstep(0, 220, s)
    return max(-38.0, s * 0.14) - 1.0

def mix(a, b, t):
    return tuple(a[i] + (b[i] - a[i]) * t for i in range(3))

GRASS = (0.42, 0.62, 0.26); GRASS_LIT = (0.60, 0.72, 0.30); GRASS_DARK = (0.30, 0.50, 0.22)
SAND = (0.92, 0.84, 0.64); DUNE = (0.88, 0.72, 0.46); DUNE_LIT = (0.96, 0.84, 0.60)
SNOW = (0.95, 0.96, 0.98); ROCK = (0.50, 0.50, 0.53); PAVE = (0.56, 0.56, 0.57)
SEA_SHALLOW = (0.20, 0.70, 0.72); SEA_DEEP = (0.05, 0.30, 0.48)
FOREST_FLOOR = (0.38, 0.48, 0.20); DARK_FLOOR = (0.10, 0.20, 0.12)

def color(x, z, h):
    s = water_signed(x, z)
    if s < 0:
        return mix(SEA_SHALLOW, SEA_DEEP, smoothstep(0, -260, s))
    n = fbm(x / 220, z / 220)
    c = mix(GRASS_DARK, GRASS_LIT, n)
    c = mix(c, FOREST_FLOOR, forest_mask(x, z) * 0.8)
    c = mix(c, DARK_FLOOR, dark_mask(x, z) * 0.9)
    dm = desert_mask(x, z)
    if dm > 0:
        crest = 0.5 + 0.5 * math.sin((x * 0.55 + z * 0.83) / 34 + 3 * math.sin(x / 160) + 2 * math.cos(z / 210))
        c = mix(c, mix(DUNE, DUNE_LIT, crest), dm)
    tm = tundra_mask(x, z)
    if tm > 0:
        rocky = smoothstep(0.55, 0.8, fbm(x / 90, z / 90))
        c = mix(c, mix(SNOW, ROCK, rocky * 0.7), tm)
    if h > 160:
        c = mix(c, ROCK, smoothstep(160, 240, h))
    if h > 280:
        c = mix(c, SNOW, smoothstep(280, 360, h))
    c = mix(c, PAVE, city_mask(x, z))
    beach = smoothstep(70, 30, s) * (1 - city_mask(x, z)) * (1 - tm)
    c = mix(c, SAND, beach)
    return c
