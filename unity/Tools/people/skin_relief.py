"""Surface relief for the named townsfolk's skin (realism pass, Dec 30, 2026: "Bring it all up to at least 85%").

Their MakeHuman skin had a color texture only, so in the game a face was perfectly smooth and read as wax. This
writes a normal map beside each skin color texture (<name>_nor.png, 512): the creases and pores already painted into
the color (its fine detail, taken as height) plus a faint grain of pores, and points the townsfolk's skin materials in
people_unity.json at it. The color textures are not changed.

Usage: python3 -I unity/Tools/people/skin_relief.py unity/Assets/People
Needs numpy and pillow.
"""
import json
import os
import sys

import numpy as np
from PIL import Image, ImageFilter


def relief(col_path, seed):
    im = Image.open(col_path).convert("L").resize((512, 512), Image.LANCZOS)
    g = np.asarray(im).astype(np.float32) / 255.0
    fine = g - np.asarray(im.filter(ImageFilter.GaussianBlur(3))).astype(np.float32) / 255.0      # creases, pores
    mid = (np.asarray(im.filter(ImageFilter.GaussianBlur(2))).astype(np.float32)
           - np.asarray(im.filter(ImageFilter.GaussianBlur(10))).astype(np.float32)) / 255.0      # folds, lips, lids
    rng = np.random.default_rng(seed)
    grain = Image.fromarray((rng.random((512, 512)) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.8))
    grain = np.asarray(grain).astype(np.float32) / 255.0 - 0.5
    # Pores and the finest creases only, and faintly: with the broader folds in, freckles became bumps and foreheads
    # went lumpy (build 3711).
    h = fine * 1.2 + mid * 0.25 + grain * 0.03
    gy, gx = np.gradient(h)
    # Flat at the edge of every island: the step from skin to the map's plain fill is not a ridge on the body, and
    # would show as a raised line along each seam.
    rgb = np.asarray(Image.open(col_path).convert("RGB").resize((512, 512), Image.LANCZOS)).astype(np.int16)
    vals, counts = np.unique(rgb.reshape(-1, 3) // 4, axis=0, return_counts=True)
    fill = vals[counts.argmax()] * 4 + 2
    plain = (np.abs(rgb - fill).max(axis=2) <= 6).astype(np.uint8) * 255
    plain = Image.fromarray(plain).filter(ImageFilter.MinFilter(7)).filter(ImageFilter.MaxFilter(7))    # no specks
    near = np.asarray(plain.filter(ImageFilter.MaxFilter(13)).filter(ImageFilter.GaussianBlur(3))).astype(np.float32) / 255.0
    keep = np.clip(1.0 - near * 1.6, 0.0, 1.0)
    k = 1.6
    nx, ny, nz = -gx * k * keep, gy * k * keep, np.ones_like(h)          # image rows run down the map, v runs up
    ln = np.sqrt(nx * nx + ny * ny + nz * nz)
    out = np.dstack([nx / ln, ny / ln, nz / ln]) * 0.5 + 0.5
    return Image.fromarray((out * 255.0 + 0.5).astype(np.uint8), "RGB"), float(np.degrees(np.arccos(nz / ln)).mean())


def main():
    people = sys.argv[1]
    data_path = os.path.join(people, "Data", "people_unity.json")
    text = open(data_path, encoding="utf-8").read()
    data = json.loads(text)
    done = {}
    for i, m in enumerate(data["materials"]):
        if not (m["model"].startswith("Townsfolk_") and m["name"].endswith("_Skin")):
            continue
        base = m["baseMap"]
        nor = os.path.splitext(base)[0].replace("_col", "") + "_nor.png"
        if base not in done:
            img, tilt = relief(os.path.join(people, "Art", "Textures", base), 8500 + len(done))
            img.save(os.path.join(people, "Art", "Textures", nor))
            done[base] = nor
            print(f"{nor}: mean tilt {tilt:.1f} deg")
        m["normalMap"] = nor
    return data_path, text, data


if __name__ == "__main__":
    path, old, new = main()
    indent = 2 if old.startswith("{\n  \"") else (1 if old.startswith("{\n \"") else None)
    with open(path, "w", encoding="utf-8") as f:
        f.write(json.dumps(new, indent=indent) + ("\n" if old.endswith("\n") else ""))
