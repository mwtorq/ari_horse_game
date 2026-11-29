#!/usr/bin/env python3
"""Seed the `opening` densify stream shards for the NYC apartment opening.

Writes (overwrites) only this stream's files:
  HorseGame/DensifyData/soft_tips.opening.p00.json
  HorseGame/DensifyData/ranch_washers.opening.bin

Places / place_ids target OpeningAnchor (HorseGame/OpeningScene3D.swift).
Units are anchor units: meters / anchor.scale.
"""
import json
import math
import random
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "HorseGame" / "DensifyData"

# name: (washer place_id, scale, halfExtentX m, halfExtentZ m) — mirrors OpeningAnchor.
ANCHORS = {
    "windowSill": (32, 0.4, 2.05, 0.12),
    "coffeeTable": (33, 0.3, 0.5, 0.22),
    "sideTable": (34, 0.3, 0.2, 0.2),
    "floorCorner": (35, 0.9, 0.4, 0.4),
    "wallShelf": (36, 0.25, 0.08, 0.6),
    "kitchenCounter": (37, 0.3, 0.22, 0.7),
    "fireEscape": (38, 0.55, 1.15, 0.4),
    "rooftopGarden": (39, 1.4, 6.0, 3.0),
    "avenue": (40, 1.6, 40.0, 1.5),
    "skylineTerrace": (41, 2.4, 8.0, 2.5),
}

PALETTE = {"stone": 0, "bark": 1, "ochre": 2, "dirt": 3, "terracotta": 4, "cream": 5,
           "sageDeep": 6, "woodLight": 7, "sage": 8, "meadow": 9, "wood": 10, "sand": 11}
SATIN, MATTE, WOOD, FOLIAGE, HAY = 1, 2, 3, 4, 5

rng = random.Random(0x4F50454E)


def jitter(rgb, amt=0.04):
    return [round(max(0.0, min(1.0, c + rng.uniform(-amt, amt))), 3) for c in rgb] + [1.0]


def part(name, rgb, rough, radius, scale, amt=0.04):
    return {"name": name, "rgba": jitter(rgb, amt), "roughness": rough, "radius": radius, "scale": scale}


def grid(count, y, cx, cz, step, cols=4):
    """Layout centred on (cx, cz); cols=4 → 4-wide grid, else a row along x."""
    if count <= 1:
        return {"count": max(count, 0), "y": y, "ox0": round(cx, 3), "oxStep": 0, "oz0": round(cz, 3), "ozStep": 0, "cols": 1}
    if cols == 4:
        w = min(count, 4)
        rows = (count + 3) // 4
        return {"count": count, "y": y, "ox0": round(cx - step * (w - 1) / 2, 3), "oxStep": step,
                "oz0": round(cz - step * (rows - 1) / 2, 3), "ozStep": step, "cols": 4}
    return {"count": count, "y": y, "ox0": round(cx - step * (count - 1) / 2, 3), "oxStep": step,
            "oz0": round(cz, 3), "ozStep": 0, "cols": 1}


GREEN = (0.30, 0.50, 0.24)
DEEP_GREEN = (0.20, 0.38, 0.20)
STEM = (0.36, 0.46, 0.24)
SOIL = (0.24, 0.18, 0.13)

# species: bloom rgb (or None), bloom radius/scale, leaf rgb/radius/scale, plant height (units)
SPECIES = {
    "geranium": ((0.86, 0.22, 0.22), 0.05, [1.1, 0.8, 1.1], GREEN, 0.06, [1.4, 0.35, 1.2], 0.42),
    "lavender": ((0.58, 0.48, 0.80), 0.03, [0.6, 1.8, 0.6], (0.48, 0.58, 0.46), 0.035, [0.5, 1.6, 0.5], 0.5),
    "daisy": ((0.97, 0.96, 0.92), 0.04, [1.3, 0.45, 1.3], GREEN, 0.04, [1.4, 0.3, 0.9], 0.36),
    "marigold": ((0.96, 0.62, 0.16), 0.045, [1.1, 0.8, 1.1], DEEP_GREEN, 0.045, [1.3, 0.35, 1.0], 0.3),
    "petunia": ((0.86, 0.46, 0.70), 0.045, [1.2, 0.6, 1.2], GREEN, 0.045, [1.3, 0.3, 1.0], 0.3),
    "basil": (None, 0, None, (0.34, 0.62, 0.26), 0.06, [1.5, 0.45, 1.1], 0.4),
    "rosemary": (None, 0, None, (0.28, 0.40, 0.30), 0.03, [0.4, 2.2, 0.4], 0.45),
    "tomato": ((0.86, 0.18, 0.14), 0.05, [1, 1, 1], DEEP_GREEN, 0.07, [1.5, 0.5, 1.2], 0.7),
    "succulent": (None, 0, None, (0.50, 0.66, 0.56), 0.05, [1.2, 0.5, 1.2], 0.12),
    "fiddle": (None, 0, None, (0.16, 0.34, 0.16), 0.08, [1.6, 0.22, 1.2], 0.0),
    "pothos": (None, 0, None, (0.34, 0.56, 0.26), 0.05, [1.3, 0.25, 1.0], 0.0),
    "shrub": (None, 0, None, (0.26, 0.46, 0.22), 0.16, [2.2, 1.6, 2.2], 0.5),
    "grass": (None, 0, None, (0.52, 0.62, 0.32), 0.04, [0.4, 3.0, 0.4], 0.4),
}

tips = []
washers = []


def add_tip(anchor, species, cx, cz, y0=0.0, n_bloom=6, n_leaf=5, pot=None, soil=True, dew=True, stone=0, cloth=None):
    bloom, br, bs, leaf, lr, ls, height = SPECIES[species]
    idx = len(tips) + 1
    prefix = f"OPN{idx:03d}"
    parts = {}
    layout = {}
    if bloom is not None:
        parts["bloom"] = part(f"ht{prefix}Bloom", bloom, 0.7, br, bs, 0.05)
        parts["stem"] = part(f"ht{prefix}Stem", STEM, 0.85, 0.012, [1, 14 * height, 1], 0.03)
        layout["blooms"] = grid(n_bloom, round(y0 + height, 3), cx, cz, 0.07)
        layout["stems"] = grid(n_bloom, round(y0 + height / 2, 3), cx, cz, 0.07)
    parts["leaf"] = part(f"ht{prefix}Leaf", leaf, 0.82, lr, ls)
    layout["leaves"] = grid(n_leaf, round(y0 + max(height * 0.55, 0.03), 3), cx, cz, lr * 1.4)
    if dew:
        parts["dew"] = part(f"ht{prefix}Dew", (0.82, 0.90, 0.94), 0.15, 0.008, [1, 1, 1], 0.02)
        layout["dew"] = grid(3, round(y0 + max(height * 0.6, 0.04), 3), cx + 0.03, cz, 0.05, cols=1)
    if soil:
        parts["soil"] = part(f"ht{prefix}Soil", SOIL, 0.95, 0.06, [1.8, 0.25, 1.4], 0.02)
        layout["soil"] = grid(1, round(y0 + 0.005, 3), cx, cz, 0)
    if pot is not None:
        parts["base"] = part(f"ht{prefix}Base", pot[0], 0.8, pot[1], pot[2], 0.03)
        layout["base"] = grid(1, round(y0 - pot[1] * pot[2][1] * 0.6, 3), cx, cz, 0)
    if stone:
        parts["stone"] = part(f"ht{prefix}Stone", (0.60, 0.58, 0.55), 0.9, 0.025, [1.2, 0.6, 1.0], 0.05)
        layout["stone"] = grid(stone, round(y0 + 0.01, 3), cx, cz + 0.06, 0.05, cols=1)
    if cloth is not None:
        parts["cloth"] = part(f"ht{prefix}Cloth", cloth, 0.9, 0.08, [2.4, 0.3, 1.6], 0.02)
        layout["cloth"] = grid(1, round(y0 + 0.02, 3), cx, cz, 0)
    tips.append({"id": f"Opening{anchor[0].upper()}{anchor[1:]}{species.title()}{idx:03d}",
                 "place": anchor, "prefix": prefix, "parts": parts, "layout": layout})


def add_washer(anchor, mat, palette, ring, pipe, ox, oy, oz, rough=0.85, metal=0.0, shadow=False):
    pid = ANCHORS[anchor][0]
    washers.append(struct.pack("<BBBBfffffff", pid, mat, PALETTE[palette], 1 if shadow else 0,
                               rough, metal, ring, pipe, ox, oy, oz))


def u(anchor, meters):
    return meters / ANCHORS[anchor][1]


# Window sill planters: two boxes at x ±[0.65, 1.55] m.
sill_mix = ["geranium", "lavender", "daisy", "basil", "petunia", "rosemary", "marigold"]
for side in (-1, 1):
    for i in range(23):
        cx = side * u("windowSill", 0.68 + i * 0.038)
        cz = u("windowSill", rng.uniform(-0.04, 0.04))
        add_tip("windowSill", sill_mix[i % len(sill_mix)], cx, cz, n_bloom=rng.choice([4, 6, 8]), n_leaf=5)
    for i in range(20):
        add_washer("windowSill", MATTE, rng.choice(["stone", "sand"]), rng.uniform(0.04, 0.07), 0,
                   side * u("windowSill", rng.uniform(0.68, 1.52)), 0.01, u("windowSill", rng.uniform(-0.05, 0.05)))

# Coffee table bouquet in a ceramic vase + bowl of river stones.
vase = ((0.80, 0.84, 0.86), 0.22, [0.8, 1.7, 0.8])
for i, sp in enumerate(["daisy", "geranium", "lavender", "daisy", "petunia", "lavender", "daisy", "marigold", "geranium", "daisy"]):
    add_tip("coffeeTable", sp, u("coffeeTable", -0.12) + rng.uniform(-0.12, 0.12), u("coffeeTable", -0.1) + rng.uniform(-0.1, 0.1),
            y0=0.55, n_bloom=3, n_leaf=2, pot=vase if i == 0 else None, soil=False, dew=False)
add_washer("coffeeTable", SATIN, "cream", 0.33, 0.045, u("coffeeTable", 0.18), 0.05, u("coffeeTable", 0.02), rough=0.3)
for i in range(8):
    add_washer("coffeeTable", MATTE, rng.choice(["stone", "sand", "bark"]), rng.uniform(0.07, 0.1), 0,
               u("coffeeTable", 0.18 + rng.uniform(-0.06, 0.06)), 0.06, u("coffeeTable", 0.02 + rng.uniform(-0.06, 0.06)))

# Side table succulent pots.
pot_small = ((0.74, 0.50, 0.36), 0.15, [1.0, 1.0, 1.0])
for i in range(8):
    add_tip("sideTable", "succulent", rng.uniform(-0.4, 0.4), rng.uniform(-0.4, 0.4), y0=0.3,
            n_leaf=rng.choice([5, 6, 8]), pot=pot_small if i % 2 == 0 else None, dew=False, stone=2 if i % 3 == 0 else 0)
for i in range(4):
    add_washer("sideTable", MATTE, "stone", 0.05, 0, rng.uniform(-0.4, 0.4), 0.3, rng.uniform(-0.4, 0.4))

# Floor-corner fiddle-leaf fig, stacked leaf tiers.
for i in range(18):
    tier = 0.25 + i * 0.075
    ang = i * 2.4
    add_tip("floorCorner", "fiddle", 0.16 * (1 + (i % 3)) * math.cos(ang),
            0.16 * (1 + (i % 3)) * math.sin(ang), y0=tier, n_leaf=4, soil=(i == 0), dew=(i % 4 == 0))
add_washer("floorCorner", SATIN, "dirt", 0.22, 0.028, 0, 0.0, 0, rough=0.8, shadow=True)
for i in range(20):
    add_washer("floorCorner", MATTE, rng.choice(["stone", "sand"]), 0.03, 0, rng.uniform(-0.16, 0.16), 0.0, rng.uniform(-0.16, 0.16))

# Wall shelf: succulents on top, pothos trailing over the front edge.
for i in range(6):
    add_tip("wallShelf", "succulent", 0.0, u("wallShelf", -0.5 + i * 0.2), y0=0.25, n_leaf=6, pot=pot_small, dew=False)
for i in range(6):
    add_tip("wallShelf", "pothos", 0.3, u("wallShelf", -0.45 + i * 0.18), y0=-0.4 - i * 0.18, n_leaf=4, soil=False, dew=False)
for i in range(6):
    add_washer("wallShelf", MATTE, "sand", 0.06, 0, 0.0, 0.26, u("wallShelf", -0.5 + i * 0.2))

# Kitchen counter herb pots.
herb_pot = ((0.72, 0.46, 0.32), 0.2, [1.0, 1.1, 1.0])
for i, sp in enumerate(["basil", "rosemary", "basil", "rosemary", "basil", "marigold", "basil",
                        "rosemary", "basil", "daisy", "basil", "rosemary", "basil", "lavender"]):
    add_tip("kitchenCounter", sp, rng.uniform(-0.25, 0.25), u("kitchenCounter", -0.6 + (i // 2) * 0.18), y0=0.35,
            n_leaf=6, n_bloom=4, pot=herb_pot if i % 2 == 0 else None)
for i in range(7):
    add_washer("kitchenCounter", SATIN, "dirt", 0.2, 0.025, 0.0, 0.35, u("kitchenCounter", -0.6 + i * 0.18), rough=0.8)

# Fire escape planters: geraniums, tomatoes, trailing ivy.
for i in range(34):
    sp = ["geranium", "tomato", "petunia", "marigold", "basil"][i % 5]
    cx = u("fireEscape", -1.0 + i * 0.06)
    cz = u("fireEscape", rng.uniform(-0.2, 0.25))
    add_tip("fireEscape", sp, cx, cz, n_bloom=rng.choice([4, 6]), n_leaf=6, stone=1 if i % 6 == 0 else 0)
for i in range(30):
    add_washer("fireEscape", FOLIAGE, rng.choice(["sage", "meadow", "sageDeep"]), rng.uniform(0.12, 0.2), 0,
               u("fireEscape", rng.uniform(-1.05, 1.05)), 0.12, u("fireEscape", rng.uniform(-0.3, 0.32)), shadow=True)
for i in range(8):
    add_washer("fireEscape", SATIN, "dirt", 0.2, 0.03, u("fireEscape", -0.95 + i * 0.27), 0.05, u("fireEscape", 0.2), rough=0.8)

# Rooftop garden across the avenue: raised beds, shrubs, tomatoes, grass, cushions.
for i in range(60):
    sp = ["shrub", "tomato", "grass", "daisy", "lavender", "shrub"][i % 6]
    cx = u("rooftopGarden", rng.uniform(-5.2, 5.2))
    cz = u("rooftopGarden", rng.uniform(-2.6, 2.6))
    add_tip("rooftopGarden", sp, cx, cz, n_bloom=8, n_leaf=8 if sp == "shrub" else 6, dew=False,
            stone=3 if i % 5 == 0 else 0, cloth=(0.82, 0.30, 0.26) if i % 15 == 0 else None)
for i in range(90):
    r = rng.uniform(0.2, 0.42)
    add_washer("rooftopGarden", FOLIAGE, rng.choice(["sage", "meadow", "sageDeep"]), r, 0,
               u("rooftopGarden", rng.uniform(-5.5, 5.5)), r * 0.55, u("rooftopGarden", rng.uniform(-2.8, 2.8)), shadow=True)
for i in range(40):
    add_washer("rooftopGarden", MATTE, rng.choice(["stone", "sand"]), rng.uniform(0.08, 0.14), 0,
               u("rooftopGarden", -5 + i * 0.25), 0.02, u("rooftopGarden", 0.3 + rng.uniform(-0.1, 0.1)))

# Avenue: street-tree crowns rising above the far sidewalk + tree-pit flowers.
for i in range(28):
    add_tip("avenue", rng.choice(["marigold", "petunia", "daisy"]), u("avenue", -36 + i * 2.6), u("avenue", rng.uniform(-0.6, 0.6)),
            y0=0.12, n_bloom=8, n_leaf=6, dew=False)
for i in range(24):
    r = rng.uniform(1.6, 2.2)
    add_washer("avenue", FOLIAGE, rng.choice(["sageDeep", "sage", "meadow"]), r, 0,
               u("avenue", -36 + i * 3.1), rng.uniform(4.6, 5.4), u("avenue", rng.uniform(-0.4, 0.4)), shadow=True)

# Skyline terrace on the mid-rise podium.
for i in range(30):
    sp = ["shrub", "grass", "shrub", "lavender", "daisy"][i % 5]
    add_tip("skylineTerrace", sp, u("skylineTerrace", rng.uniform(-7, 7)), u("skylineTerrace", rng.uniform(-2, 2)),
            n_bloom=8, n_leaf=8, dew=False)
for i in range(40):
    r = rng.uniform(0.3, 0.5)
    add_washer("skylineTerrace", FOLIAGE, rng.choice(["sage", "meadow", "sageDeep"]), r, 0,
               u("skylineTerrace", rng.uniform(-7.5, 7.5)), r * 0.6, u("skylineTerrace", rng.uniform(-2.3, 2.3)), shadow=True)

OUT.mkdir(parents=True, exist_ok=True)
(OUT / "soft_tips.opening.p00.json").write_text(json.dumps(tips, separators=(",", ":")), encoding="utf-8")
blob = b"HTDW" + struct.pack("<HI", 1, len(washers)) + b"".join(washers)
(OUT / "ranch_washers.opening.bin").write_bytes(blob)
print(f"opening seed: {len(tips)} tips, {len(washers)} washers")
