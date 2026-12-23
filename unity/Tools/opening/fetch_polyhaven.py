"""Fetches the CC0 Poly Haven sources for build_apartment.py into <dir>/models and <dir>/tex, and the HDRI
used for the city view (make_backplate.py).  Run: python3 -I fetch_polyhaven.py <dir>"""
import json, os, sys, urllib.request
OUT = sys.argv[1]
op = urllib.request.build_opener(); op.addheaders = [("User-Agent", "asset-fetch/1.0")]; urllib.request.install_opener(op)
MODELS = ["side_table_01", "modern_coffee_table_01", "potted_plant_02", "potted_plant_04", "hanging_picture_frame_01",
          "standing_picture_frame_01", "cardboard_box_01", "wooden_display_shelves_01",
          "horse_statue_01", "modern_arm_chair_01"]
TEXTURES = ["herringbone_parquet", "red_brick_03", "beige_wall_001", "rough_linen"]

def get(url, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    if not os.path.exists(path): urllib.request.urlretrieve(url, path)

for a in MODELS:
    g = json.load(urllib.request.urlopen(f"https://api.polyhaven.com/files/{a}"))["gltf"]["1k"]["gltf"]
    d = os.path.join(OUT, "models", a)
    get(g["url"], os.path.join(d, os.path.basename(g["url"])))
    for p, inc in g.get("include", {}).items(): get(inc["url"], os.path.join(d, p))
for t in TEXTURES:
    f = json.load(urllib.request.urlopen(f"https://api.polyhaven.com/files/{t}"))
    for m in ("Diffuse", "nor_gl", "Rough"):
        u = f[m]["2k"]["jpg"]["url"]; get(u, os.path.join(OUT, "tex", os.path.basename(u)))
u = json.load(urllib.request.urlopen("https://api.polyhaven.com/files/sunset_jhbcentral"))["tonemapped"]["url"]
get(u, os.path.join(OUT, "sunset_jhbcentral.jpg"))
print("done")
