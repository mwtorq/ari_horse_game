"""Makes Assets/World/Art/Textures/Town/town_paddock_turf.jpg, the City Horse Market paddock ground (material t_turf).

A trodden paddock: dry, straw-toned grass worn through to dirt in patches. It is made from two of the ranch's own
ground textures (terrain_dry_src.jpg for the grass, terrain_path_diff.jpg for the dirt), so it carries their license.
The patch mask is wrapped noise, so the texture tiles without seams.

Run from unity/: python3 -I Tools/world/paddock_turf.py
"""
import numpy as np
from PIL import Image, ImageFilter

T = "Assets/Ranch/Art/Textures/"
OUT = "Assets/World/Art/Textures/Town/town_paddock_turf.jpg"


def main():
    dirt = np.asarray(Image.open(T + "terrain_path_diff.jpg").convert("RGB")).astype(np.float32)
    dry = np.asarray(Image.open(T + "terrain_dry_src.jpg").convert("RGB")).astype(np.float32)
    gray = dry.mean(axis=2, keepdims=True)
    # straw: most of the green taken out, toward a pale tan
    straw = np.clip(0.55 * gray * np.array([1.18, 1.05, 0.70]) + 0.45 * dry * np.array([1.05, 0.88, 0.75]), 0, 255)
    rng = np.random.default_rng(7)
    field = np.tile(rng.random((16, 16)).astype(np.float32), (3, 3))           # 3 x 3 copies: the blur wraps
    big = Image.fromarray((field * 255).astype(np.uint8)).resize((3072, 3072), Image.BICUBIC)
    a = np.asarray(big.filter(ImageFilter.GaussianBlur(30))).astype(np.float32)[1024:2048, 1024:2048] / 255
    a = (a - a.min()) / (a.max() - a.min())
    worn = (np.clip((a - 0.4) * 2.4, 0, 1) * 0.85 + 0.08)[..., None]           # share of bare dirt
    out = straw * (1 - worn) + dirt * 0.86 * worn
    Image.fromarray(out.astype(np.uint8)).save(OUT, quality=88)
    print("wrote", OUT, [round(x) for x in out.reshape(-1, 3).mean(0)])


if __name__ == "__main__":
    main()
