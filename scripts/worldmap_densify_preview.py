#!/usr/bin/env python3
"""Top-down preview of how the 3D world map applies the `worldmap` densify stream.

Mirrors `HorseGame/DensifyWorldMapRuntime.swift` (place → region, FNV-1a pool scatter, LOD
budget) on top of `worldmap_terrain.py`, so the mapping can be checked without a Mac.

    python3 scripts/worldmap_densify_preview.py <shard_dir> <out.png> [pixels]
"""
import glob, json, math, os, struct, sys, zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from worldmap_terrain import (clamp, city_mask, color, desert_mask, forest_mask, height,  # noqa: E402
                              sea_signed, tundra_mask, water_signed)

M64 = (1 << 64) - 1
OFFSET_SCALE, TIP_SIZE, WASHER_SIZE, JITTER = 30.0, 30.0, 20.0, 14.0
BLOB_BUDGET, WASHER_BUDGET = 160_000, 140_000

PLACES = ["house", "barn", "pasture", "washRack", "lawn", "townPlaza", "maryTreats", "garyTack",
          "rayBoutique", "markEquipment", "frankGarden", "rosaHorses", "juanBreeding", "jumpArena",
          "dressageArena", "barrelArena", "raceTrack", "wildMeadow", "beach", "forest", "orchard",
          "gardenPlots", "well", "town", "plaza", "garden", "jumpCourse", "oliviaStable", "rosaStable",
          "juanStable", "frankStable", "cave"]
# region: (index, center, inner, outer)
REGIONS = {
    "seaBeaches": (0, (-1800, 0), 0, 3700), "prairie": (1, (1150, 1250), 0, 650),
    "townOutskirts": (2, (118, 12), 80, 480), "homeRanch": (3, (0, 0), 60, 220),
    "normalForest": (4, (-180, -1280), 0, 380), "caveRidge": (5, (40, -2200), 30, 160),
    "showsEast": (6, (736, -36), 30, 140), "trackWest": (7, (-160, 580), 70, 200),
}
KEEP_OUT = [((0, 0), 70), ((118, 12), 76), ((736, -36), 45), ((-160, 580), 90), ((980, 760), 70), ((920, -640), 70)]
TOWN = {"townPlaza", "maryTreats", "garyTack", "rayBoutique", "markEquipment", "frankGarden", "rosaHorses",
        "juanBreeding", "town", "plaza", "rosaStable", "juanStable", "frankStable"}
HOME = {"house", "barn", "pasture", "washRack", "lawn", "orchard", "gardenPlots", "well", "garden"}


def region_for(place):
    if place == "beach": return "seaBeaches"
    if place == "wildMeadow": return "prairie"
    if place == "forest": return "normalForest"
    if place == "cave": return "caveRidge"
    if place in ("jumpArena", "dressageArena", "jumpCourse", "oliviaStable"): return "showsEast"
    if place in ("barrelArena", "raceTrack"): return "trackWest"
    if place in TOWN: return "townOutskirts"
    if place in HOME: return "homeRanch"
    return None


def accepts(name, x, z):
    water = water_signed(x, z)
    if name == "seaBeaches":
        sea = sea_signed(x, z)
        return 4 < sea < 110 and water > 4 and x < 400 and city_mask(x, z) < 0.01 and tundra_mask(x, z) < 0.1
    if not (water > 12 and desert_mask(x, z) < 0.1 and tundra_mask(x, z) < 0.2 and city_mask(x, z) < 0.01):
        return False
    if name == "normalForest": return forest_mask(x, z) > 0.35
    if name in ("townOutskirts", "prairie"):
        return all(math.hypot(x - p[0], z - p[1]) > r for p, r in KEEP_OUT)
    return True


class RNG:
    def __init__(self, seed): self.s = ((seed * 0x9E3779B97F4A7C15) & M64) | 1
    def next(self):
        self.s = (self.s * 6364136223846793005 + 1442695040888963407) & M64
        return (self.s >> 40) / float(1 << 24)


POOLS = {}
def pool(name):
    if name not in POOLS:
        idx, (cx, cz), inner, outer = REGIONS[name]
        rng, pts, tries = RNG((idx + 1) * 104_729), [], 0
        while len(pts) < 2048 and tries < 400_000:
            tries += 1
            a = rng.next() * 2 * math.pi
            r = math.sqrt(inner * inner + (outer * outer - inner * inner) * rng.next())
            x, z = cx + math.cos(a) * r, cz + math.sin(a) * r
            if accepts(name, x, z): pts.append((x, z))
        POOLS[name] = pts
    return POOLS[name]


def fnv1a(text):
    h = 0xcbf29ce484222325
    for b in text.encode():
        h = ((h ^ b) * 0x100000001b3) & M64
    return h


def point(name, key):
    pts = pool(name)
    bx, bz = pts[key % len(pts)]
    a = ((key >> 20) & 0xFFFF) / 65535 * 2 * math.pi
    r = ((key >> 40) & 0xFFFF) / 65535 * JITTER
    return bx + math.cos(a) * r, bz + math.sin(a) * r


def main():
    shard_dir, out = sys.argv[1], sys.argv[2]
    n = int(sys.argv[3]) if len(sys.argv) > 3 else 900
    blobs, tips, seen, inst = [], 0, set(), 0
    for path in sorted(glob.glob(os.path.join(shard_dir, "soft_tips.worldmap*.json"))):
        for t in json.load(open(path)):
            reg = region_for(t["place"])
            key = fnv1a(t["id"] + "|" + (t.get("prefix") or ""))
            if reg is None or key in seen: continue
            seen.add(key); tips += 1
            w, cx, cz, rad, col = 0, 0.0, 0.0, 0.0, [0.0] * 3
            for lk, l in t["layout"].items():
                c = max(0, l.get("count", 0)); inst += c
                part = t["parts"].get({"blooms": "bloom", "stems": "stem", "leaves": "leaf", "bees": "bee"}.get(lk, lk))
                if not c or not part: continue
                cols = l.get("cols", 1) or 1
                sx, sz = l.get("oxStep", 0), l.get("ozStep", 0)
                for i in range(c):
                    if cols == 4 and (sx or sz) and c > 1: cx += l["ox0"] + (i % 4) * sx; cz += l["oz0"] + (i // 4) * sz
                    else: cx += l.get("ox0", 0) + i * sx; cz += l.get("oz0", 0) + i * sz
                w += c; rad += part.get("radius", 0.05) * part.get("scale", [1.2])[0] * c
                col = [col[k] + part["rgba"][k] * c for k in range(3)]
            if w:
                bx, bz = point(reg, key)
                px, pz = bx + cx / w * OFFSET_SCALE, bz + cz / w * OFFSET_SCALE
                if water_signed(px, pz) < 2: px, pz = bx, bz
                blobs.append((px, pz, rad / w * TIP_SIZE * math.sqrt(w) / 2.2, [v / w for v in col]))
    washers = 0
    for path in glob.glob(os.path.join(shard_dir, "ranch_washers.worldmap.bin")):
        data = open(path, "rb").read()
        count = struct.unpack_from("<I", data, 6)[0]
        stride = max(1, math.ceil(count / WASHER_BUDGET))
        for i in range(0, count, stride):
            pid, mk, pal, _, _, _, ring, pipe, ox, _, oz = struct.unpack_from("<BBBBfffffff", data, 10 + i * 32)
            reg = region_for(PLACES[pid]) if pid < len(PLACES) else None
            if reg is None: continue
            washers += 1
            bx, bz = point(reg, fnv1a(f"washer|{pid}|{i}"))
            px, pz = bx + ox * OFFSET_SCALE, bz + oz * OFFSET_SCALE
            if water_signed(px, pz) < 2: px, pz = bx, bz
            blobs.append((px, pz, (ring + pipe) * WASHER_SIZE, (0.84, 0.72, 0.38) if mk == 5 else (0.95, 0.30, 0.75)))
    lod = "instances" if inst <= BLOB_BUDGET else ("clumps" if tips <= BLOB_BUDGET else "clumps (strided)")
    print(f"tips={tips} instances={inst} lod={lod} washers={washers} blobs={len(blobs)}")

    span = 3800.0
    img = [[None] * n for _ in range(n)]
    for j in range(n):
        z = -span + 2 * span * (j + 0.5) / n
        for i in range(n):
            x = -span + 2 * span * (i + 0.5) / n
            img[j][i] = color(x, z, height(x, z))
    for px, pz, r, c in blobs:
        i, j = int((px + span) / (2 * span) * n), int((pz + span) / (2 * span) * n)
        if 0 <= i < n and 0 <= j < n:
            img[j][i] = (1.0, 0.15, 0.6)  # magenta = densify blob
    raw = b"".join(b"\x00" + bytes(int(clamp(v, 0, 1) * 255) for px in row for v in px[:3]) for row in img)
    def chunk(t, d): return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xFFFFFFFF)
    with open(out, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", n, n, 8, 2, 0, 0, 0))
                + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))


if __name__ == "__main__":
    main()
