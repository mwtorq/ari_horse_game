"""The sea city's roof tiles (B1569): overlapping scale tiles on the domes, in place of the cobble texture.

    python3 -I mer_tiles.py -- <world_art_dir>            draws Textures/Town/mer_scale_{diff,nor}.jpg, lays the tiles on the
                                                          built Models/Town/MerDome*.fbx, and runs the stone round the curved
                                                          walls of the ROUND models (needs pip bpy, numpy, pillow)

build_town_art.py calls lay() and wrap() on what it builds, so a rebuild keeps both. The material is m_scale in
Assets/World/Editor/WorldTown.cs. The texture is original procedural work.
"""
import bpy
import glob
import math
import os
import sys

ROUND = ("MerDome", "MerSpire", "MerTheater", "MerPlaza")
ROW = 8                       # scales across the texture, and rows up it
AROUND = 10                   # texture repeats round a dome: 80 scales, about 0.38 m wide at its foot


def lay(ob, foot=3.65, r=4.9, h=4.2):
    """Give the outside of the dome (an ellipsoid of radius r and height h standing at z = foot) the scale tiles, with
    texture coordinates that run round it and up it. The scales keep their shape and get smaller toward the top."""
    me = ob.data
    if "m_scale" not in [m.name for m in me.materials]:
        me.materials.append(bpy.data.materials.get("m_scale") or bpy.data.materials.new("m_scale"))
    slot = [m.name for m in me.materials].index("m_scale")
    uv = me.uv_layers.active.data
    M = ob.matrix_world

    def up(z):                                            # tile rows from the foot to height z: height over radius, summed
        a, n, s = math.asin(min(1.0, max(0.0, (z - foot) / h))), 48, 0.0
        for k in range(n):
            b = a * (k + 0.5) / n
            s += math.hypot(r * math.sin(b), h * math.cos(b)) * a / n / max(1.0, r * math.cos(b))
        return s / math.tau * AROUND
    laid = 0
    for f in me.polygons:
        P = [M @ me.vertices[i].co for i in f.vertices]
        if any(p.z < foot - 0.01 or abs(math.hypot(p.x, p.y) / r - math.sqrt(max(0.0, 1 - min(1.0, (p.z - foot) / h) ** 2))) > 0.012 for p in P):
            continue
        f.material_index = slot
        c = sum((p.x for p in P)) / len(P), sum((p.y for p in P)) / len(P)
        a0 = math.atan2(c[1], c[0])
        for li, p in zip(f.loop_indices, P):
            a = math.atan2(p.y, p.x) if math.hypot(p.x, p.y) > 0.01 else a0
            a = a0 + (a - a0 + math.pi) % math.tau - math.pi
            uv[li].uv = (a / math.tau * AROUND, up(p.z))
        laid += 1
    return laid


def wrap(ob, scale={"m_stone": 3.0, "m_shell": 2.5, "m_mosaic": 3.0, "m_mosaic_old": 3.0}):
    """Run the stone round the building's curved walls in one piece. The flat mapping of build_town_art.py starts again
    on every facet, so each facet of a round wall showed the same strip of stones. `scale` is meters per repeat (UVS)."""
    me = ob.data
    uv = me.uv_layers.active.data
    M, N = ob.matrix_world, ob.matrix_world.to_3x3()
    names = [m.name.split(".")[0] for m in me.materials]
    done = 0
    for f in me.polygons:
        s = scale.get(names[f.material_index])
        if s is None:
            continue
        P = [M @ me.vertices[i].co for i in f.vertices]
        x, y = sum(p.x for p in P) / len(P), sum(p.y for p in P) / len(P)
        R, n = math.hypot(x, y), (N @ f.normal).normalized()
        if R < 1.2 or abs(n.z) > 0.6 or abs(n.x * x + n.y * y) / R < 0.985 * math.hypot(n.x, n.y):
            continue                                      # not a wall that faces straight out from the middle, or in to it
        if max(p.z for p in P) - min(p.z for p in P) < 0.02 or max(math.dist((p.x, p.y), (x, y)) for p in P) > 0.6 * R:
            continue
        a0, repeats = math.atan2(y, x), max(1, round(math.tau * round(R * 2) / 2 / s))
        for li, p in zip(f.loop_indices, P):
            a = a0 + (math.atan2(p.y, p.x) - a0 + math.pi) % math.tau - math.pi
            uv[li].uv = (a / math.tau * repeats, p.z / s)
        done += 1
    return done


def texture(folder, n=1024):
    import numpy as np
    from PIL import Image, ImageFilter
    rng = np.random.default_rng(5)

    def wavy(cells, seed):                                # soft noise that repeats at the edges
        a = np.random.default_rng(seed).random((cells, cells), dtype=np.float32)
        t = np.pad(a, 2, mode="wrap")
        k = n // cells
        im = Image.fromarray(t).resize(((cells + 4) * k,) * 2, Image.BICUBIC)
        return np.asarray(im)[2 * k:2 * k + n, 2 * k:2 * k + n]
    y, x = np.mgrid[0:n, 0:n].astype(np.float32) / n * ROW
    y = ROW - y                                           # rows count up the roof; each scale's round tip points down
    tones = rng.random((ROW, ROW)).astype(np.float32)
    height, tone, rim = (np.zeros((n, n), np.float32) for _ in range(3))
    for back in (1, 0):                                   # the scale of the row below shows wherever the row over it has ended
        row = np.floor(y) - back
        xx = x + 0.5 * (row % 2)
        u, v = xx - np.floor(xx) - 0.5, y - row
        d = v - 0.55 * (1 - np.sqrt(np.clip(1 - (2 * u) ** 2, 0, 1)))        # how far in from the round lower edge
        take = (d > 0) | (back == 1)
        height = np.where(take, (1 - 0.62 * v / 1.55) * np.clip(d / 0.07, 0.25, 1) ** 0.5 + 0.10 * (1 - (2 * u) ** 2), height)
        tone = np.where(take, tones[(row % ROW).astype(int), (np.floor(xx) % ROW).astype(int)], tone)
        rim = np.where(take, np.clip(1 - d / 0.10, 0, 1), rim)
    cloud, grime = wavy(8, 1) * 0.6 + wavy(32, 2) * 0.4, wavy(16, 3) * 0.5 + wavy(64, 4) * 0.5
    shade = 0.60 + 0.16 * tone + 0.20 * (cloud - 0.5) + 0.10 * rim
    low = np.clip((np.asarray(Image.fromarray((height * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(9))) / 255.0 - height) * 2.2, 0, 1)
    shade = shade * (1 - 0.65 * low)
    hue = np.stack([0.80 + 0.12 * (tone - 0.5) + 0.12 * (cloud - 0.5), np.full_like(tone, 0.97), 0.94 - 0.10 * (tone - 0.5)], -1)
    rgb = shade[..., None] * hue
    # Build 3770: smooth blue-green tiles in broad daylight colors. Old tiles: duller, each worn its own way, an olive film
    # caught under every row and spread over whole patches of roof, fine grit, and here and there a pale chipped edge.
    fine = rng.random((n, n)).astype(np.float32)
    fine = np.asarray(Image.fromarray((fine * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(1.1))) / 255.0
    fine = (fine - fine.mean()) / fine.std()
    rgb = (rgb * 0.72 + rgb.mean(-1, keepdims=True) * 0.28 * np.array([1.04, 1.0, 0.94])) * (0.94 + 0.05 * fine[..., None])
    patch = wavy(8, 6) * 0.55 + wavy(16, 7) * 0.3 + wavy(64, 8) * 0.15
    moss = np.clip((grime - 0.56) * 3, 0, 1) * 0.45 + np.clip((patch - 0.48) * 3.2, 0, 1) * 0.5 + 0.5 * low * (0.4 + patch)
    moss = np.clip(moss + 0.05 * fine * (moss > 0.05), 0, 0.85)[..., None]
    rgb = rgb * (1 - moss) + np.array([0.27, 0.32, 0.19]) * moss * (0.7 + 0.6 * shade[..., None])
    Image.fromarray((np.clip(rgb, 0, 1) * 255).astype(np.uint8)).save(os.path.join(folder, "mer_scale_diff.jpg"), quality=90)
    e = height + 0.05 * grime
    gx, gy = (np.roll(e, -1, 1) - np.roll(e, 1, 1)) * 6, (np.roll(e, 1, 0) - np.roll(e, -1, 0)) * 6
    nrm = np.stack([-gx, -gy, np.ones_like(gx)], -1)
    nrm /= np.linalg.norm(nrm, axis=-1, keepdims=True)
    Image.fromarray(((nrm * 0.5 + 0.5) * 255).astype(np.uint8)).save(os.path.join(folder, "mer_scale_nor.jpg"), quality=92)


if __name__ == "__main__":
    ART = sys.argv[sys.argv.index("--") + 1]
    texture(os.path.join(ART, "Textures", "Town"))
    for path in sorted(q for n in ROUND for q in glob.glob(os.path.join(ART, "Models", "Town", n + "*.fbx"))):
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=path)
        obs = list(bpy.context.scene.objects)
        before = sum(len(o.data.polygons) for o in obs if o.type == 'MESH')
        bpy.ops.object.select_all(action='SELECT')
        bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)
        body = [o for o in obs if o.type == 'MESH' and "Goods" not in o.name]
        wrapped = sum(wrap(o) for o in body)
        laid = sum(lay(o) for o in body) if "MerDome" in path else 0
        bpy.context.view_layer.objects.active = obs[0]
        bpy.ops.export_scene.fbx(filepath=path, use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                                 object_types={'MESH', 'EMPTY'}, mesh_smooth_type='EDGE', use_mesh_modifiers=True, path_mode='STRIP',
                                 embed_textures=False, add_leaf_bones=False)
        print("RESULT", os.path.basename(path), "tiles on", laid, "stone round", wrapped, "of", before, "faces", [o.name for o in obs])
