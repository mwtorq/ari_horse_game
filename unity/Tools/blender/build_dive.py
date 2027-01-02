"""Things to find on the sea bed with the scuba set, and the dive buoys that mark where to go down (B1524).

Run (pip bpy 4.2 works):  python3 -I Tools/blender/build_dive.py -- Assets [--icons] [--preview out.png]

Writes Assets/Economy/Art/Models/Dive*.fbx, their textures (Assets/Economy/Art/Textures/dive_*.jpg) and
Assets/Economy/Art/dive_materials.json, which Economy/Editor/DiveBuild.cs reads; with --icons also the bag pictures in
Assets/Economy/Resources/Icons. Everything is modeled and painted here from noise: no outside art.
Sea gems are their own kinds, not the gem mine's: a white pearl and a black pearl in open oysters, aquamarine, sea opal
and red coral. Axes: Blender z up; the origin is on the sand.
"""
import json
import math
import os
import random
import sys

import bpy
import bmesh
import numpy as np
from mathutils import Matrix, Vector, noise

argv = sys.argv[sys.argv.index("--") + 1:]
ASSETS = os.path.abspath(argv[0])
ICONS = "--icons" in argv
PREVIEW = os.path.abspath(argv[argv.index("--preview") + 1]) if "--preview" in argv else ""
MODELS = os.path.join(ASSETS, "Economy", "Art", "Models")
TEX = os.path.join(ASSETS, "Economy", "Art", "Textures")
ICON_DIR = os.path.join(ASSETS, "Economy", "Resources", "Icons")
bpy.ops.wm.read_factory_settings(use_empty=True)
rnd = random.Random(1520)
SPECS, MATS = [], {}


# ------------------------------------------------------------------ textures

def field(n, cells, seed, octaves=4, sx=1.0, sy=1.0):
    """Tiling smooth noise in 0..1."""
    r = np.random.default_rng(seed)
    out = np.zeros((n, n), np.float32)
    amp, tot = 1.0, 0.0
    for o in range(octaves):
        cx, cy = max(1, int(cells * sx * 2 ** o)), max(1, int(cells * sy * 2 ** o))
        g = r.random((cy, cx), dtype=np.float32)
        u, v = np.arange(n) / n * cx, np.arange(n) / n * cy
        iu, iv = u.astype(int), v.astype(int)
        fu, fv = u - iu, v - iv
        fu, fv = fu * fu * (3 - 2 * fu), (fv * fv * (3 - 2 * fv))[:, None]
        a = g[iv % cy][:, iu % cx] * (1 - fu) + g[iv % cy][:, (iu + 1) % cx] * fu
        b = g[(iv + 1) % cy][:, iu % cx] * (1 - fu) + g[(iv + 1) % cy][:, (iu + 1) % cx] * fu
        out += amp * (a * (1 - fv) + b * fv)
        tot += amp
        amp *= 0.5
    out /= tot
    return (out - out.min()) / (out.max() - out.min())


def mix(a, b, t):
    return np.asarray(a, np.float32) * (1 - t[..., None]) + np.asarray(b, np.float32) * t[..., None]


def save(name, rgb):
    n = rgb.shape[0]
    im = bpy.data.images.new(name, n, n)
    px = np.ones((n, n, 4), np.float32)
    px[..., :3] = np.clip(rgb, 0, 1)
    im.pixels.foreach_set(px.ravel())
    path = os.path.join(TEX, name + ".jpg")
    im.filepath_raw = path
    im.file_format = 'JPEG'
    bpy.context.scene.render.image_settings.quality = 88
    im.save(quality=88)
    return name


def normal_of(h, k):
    dx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * k
    dy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * k
    v = np.stack([-dx, -dy, np.ones_like(h)], -1)
    return v / np.linalg.norm(v, axis=-1, keepdims=True) * 0.5 + 0.5


def textures():
    n = 512
    u = np.tile(np.arange(n) / n, (n, 1)).astype(np.float32)
    v = u.T
    f, g = field(n, 6, 1), field(n, 24, 2)
    # a seaweed blade: deep green at the foot (v 0), yellow-green at the tip, a pale midrib and faint side veins
    rib = np.exp(-((u - 0.5) / 0.035) ** 2)
    vein = 0.5 + 0.5 * np.sin((v * 34 + np.abs(u - 0.5) * 16) * math.tau)
    c = mix((0.13, 0.25, 0.06), (0.50, 0.58, 0.16), np.clip(v * 0.9 + (f - 0.5) * 0.7, 0, 1))
    c = c * (0.86 + 0.2 * g + 0.10 * vein)[..., None]
    save("dive_weed_diff", mix(c, (0.52, 0.56, 0.2), rib * 0.6))
    # oyster outside: gray and brown growth bands; the black-lipped one is darkened by its material color
    band = 0.5 + 0.5 * np.sin((v * 15 + f * 2.2) * math.tau)
    save("dive_shell_diff", mix((0.33, 0.29, 0.25), (0.74, 0.68, 0.58), np.clip(band * 0.55 + g * 0.5, 0, 1)) * (0.75 + 0.35 * f)[..., None])
    save("dive_shell_nor", normal_of(band * 0.6 + g * 0.7, 3.0))
    # mother of pearl: cream with soft pink and green bands
    a = (f * 1.4 + v * 0.8) * math.tau
    save("dive_nacre_diff", np.stack([0.87 + 0.05 * np.sin(a), 0.85 + 0.035 * np.sin(a + 2.3), 0.83 + 0.05 * np.sin(a + 4.2)], -1))
    # opal: milky white-blue with soft glowing patches of green, fire orange and violet
    milk = mix((0.66, 0.78, 0.84), (0.93, 0.95, 0.95), f * 0.7 + 0.15)
    for tint, seed in (((0.20, 0.72, 0.52), 31), ((0.98, 0.50, 0.24), 32), ((0.45, 0.40, 0.88), 33)):
        glow = np.clip((field(n, 6, seed, 3) - 0.54) * 5, 0, 1)
        milk = milk * (1 - 0.75 * glow[..., None]) + np.array(tint, np.float32) * 0.75 * glow[..., None]
    save("dive_opal_diff", milk)
    # aquamarine: clear blue-green with paler veils
    save("dive_aqua_diff", mix((0.16, 0.62, 0.70), (0.66, 0.95, 0.95), np.clip(f * 0.8 + g * 0.25, 0, 1)))
    # red coral skin: fine pores
    save("dive_redcoral_diff", mix((0.52, 0.03, 0.03), (0.90, 0.20, 0.13), np.clip(f * 0.6 + g * 0.4, 0, 1)))
    # Reef coral skin: small cups, pale at the rims, scattered and of uneven size (B1984: even rows of equal cups read as
    # a printed dot pattern on the sea city's coral, build 3748). One cup a cell, moved off its middle; the nearest wins.
    N = 24
    r = np.random.default_rng(1984)
    jx, jy, size = r.uniform(-0.34, 0.34, (N, N)), r.uniform(-0.34, 0.34, (N, N)), r.uniform(0.62, 1.15, (N, N))
    gone = r.random((N, N)) < 0.08                              # a bare patch here and there
    au, av = u * N, v * N
    iu, iv = np.floor(au).astype(int), np.floor(av).astype(int)
    near = np.full_like(u, 9.0)
    for oy in (-1, 0, 1):
        for ox in (-1, 0, 1):
            a, b = (iv + oy) % N, (iu + ox) % N
            d = np.hypot(au - (iu + ox + 0.5 + jx[a, b]), av - (iv + oy + 0.5 + jy[a, b])) / size[a, b]
            near = np.minimum(near, np.where(gone[a, b], 9.0, d))
    hole = np.clip(1 - near / 0.34, 0, 1) ** 0.7                # the dark middle of a cup
    rim = np.exp(-((near - 0.42) / 0.12) ** 2)                  # and its raised lip
    tone = np.clip(0.52 + 0.28 * rim - 0.42 * hole + (f - 0.5) * 0.5 + (g - 0.5) * 0.28, 0, 1)
    save("dive_reef_diff", mix((0.52, 0.46, 0.41), (0.97, 0.93, 0.86), tone).astype(np.float32))
    save("dive_reef_nor", normal_of(rim * 0.45 - hole * 0.5 + g * 0.5, 2.2))
    # brain coral: long winding grooves between pale ridges
    # (white noise with all but one band of wavelengths taken out: that leaves winding ridges of one width)
    fx, fy = np.meshgrid(np.fft.fftfreq(n) * n, np.fft.fftfreq(n) * n)
    band = np.exp(-((np.hypot(fx, fy) - 26) / 3.0) ** 2)
    maze = np.fft.ifft2(np.fft.fft2(np.random.default_rng(61).standard_normal((n, n))) * band).real
    maze = 0.5 + 0.5 * np.tanh(maze / maze.std() * 1.6)
    save("dive_brain_diff", mix((0.50, 0.45, 0.37), (0.94, 0.88, 0.77), np.clip(maze * 0.85 + g * 0.2, 0, 1)))
    save("dive_brain_nor", normal_of(maze * 1.2 + g * 0.2, 2.6))
    # sponge: soft walls with pits of all sizes
    pits = np.clip(field(n, 22, 71, 2) * 1.5 - 0.35, 0, 1) * 0.6 + field(n, 60, 72, 2) * 0.4
    save("dive_sponge_diff", mix((0.45, 0.38, 0.32), (0.95, 0.90, 0.82), pits))
    save("dive_sponge_nor", normal_of(pits, 2.4))
    # sand dollar: bone white disc with the five petals (planar map, center 0.5)
    x, y = u - 0.5, v - 0.5
    r, th = np.hypot(x, y) * 2, np.arctan2(y, x)
    k = np.cos(5 * (th - math.pi / 2))
    petal = np.clip((0.56 * np.clip(k, 0, 1) ** 0.6 - r) * 14, 0, 1) * np.clip((r - 0.07) * 20, 0, 1)
    edge = np.clip((0.44 * np.clip(k, 0, 1) ** 0.75 - r) * 14, 0, 1)
    line = np.clip(petal - edge, 0, 1)
    c = mix((0.74, 0.68, 0.57), (0.90, 0.86, 0.77), f * 0.6 + g * 0.4)
    save("dive_dollar_diff", mix(c, (0.40, 0.34, 0.27), line * 0.75))
    # worn gold: a crowned shield-less coin face in relief (rings, cross and dots), with sea crust in the low parts
    ring = np.exp(-((r - 0.88) / 0.03) ** 2) + np.exp(-((r - 0.62) / 0.02) ** 2)
    cross = np.where(r < 0.56, np.maximum(np.exp(-(x / 0.025) ** 2), np.exp(-(y / 0.025) ** 2)), 0)
    dots = np.where(np.abs(r - 0.75) < 0.05, np.clip(np.cos(th * 22) * 2 - 1, 0, 1), 0)
    h = np.clip(ring + cross + dots, 0, 1)
    c = mix((0.52, 0.34, 0.08), (0.98, 0.76, 0.28), np.clip(h * 0.6 + f * 0.5, 0, 1))
    save("dive_gold_diff", mix(c, (0.30, 0.36, 0.28), np.clip((g - 0.62) * 4, 0, 1) * (1 - h) * 0.7))
    save("dive_gold_nor", normal_of(h + g * 0.15, 5.0))
    # sea stone: gray-green, speckled, with pale crust
    save("dive_rock_diff", mix(mix((0.20, 0.23, 0.21), (0.46, 0.47, 0.41), f * 0.55 + g * 0.45), (0.70, 0.66, 0.55), np.clip((field(n, 14, 31) - 0.62) * 5, 0, 1) * 0.7))
    save("dive_rock_nor", normal_of(f * 0.7 + g * 0.5, 3.5))
    # old concrete in the sea: gravel showing where the face has worn off, pits, a brown-green film, mauve and rusty crusts
    fine, mid, film = field(n, 90, 41, 2), field(n, 46, 42, 1), field(n, 5, 43, 5)
    gravel, bare = np.clip((mid - 0.60) * 7, 0, 1), np.clip((field(n, 7, 44, 4) - 0.46) * 5, 0, 1)
    pit = np.clip((0.27 - field(n, 64, 45, 1)) * 8, 0, 1)
    c = mix((0.33, 0.33, 0.29), (0.52, 0.51, 0.45), fine * 0.6 + f * 0.4)
    c = mix(c, mix((0.26, 0.25, 0.23), (0.62, 0.58, 0.50), field(n, 30, 46, 1)), gravel * bare * 0.85)
    c = mix(c, (0.10, 0.11, 0.08), pit * 0.8)
    c = mix(c, (0.17, 0.20, 0.09), np.clip((film - 0.34) * 3.2, 0, 1) * (0.55 + 0.35 * fine))
    for tint, seed, cut in (((0.47, 0.25, 0.33), 47, 0.64), ((0.50, 0.27, 0.10), 48, 0.71), ((0.60, 0.57, 0.47), 49, 0.68)):
        c = mix(c, np.array(tint, np.float32) * (0.75 + 0.5 * fine[..., None]), np.clip((field(n, 9, seed, 5) - cut) * 11, 0, 1) * 0.85)
    save("dive_concrete_diff", c)
    save("dive_concrete_nor", normal_of(gravel * bare * 0.6 - pit * 0.9 + fine * 0.5 + f * 0.4, 3.0))
    # the buoy: weathered red and white bands (v), the flag: red with a white slash
    red, white = np.array((0.72, 0.07, 0.04)), np.array((0.88, 0.87, 0.83))
    c = np.where(((v > 0.34) & (v < 0.62))[..., None], white, red) * (0.84 + 0.2 * f)[..., None]
    save("dive_buoy_diff", mix(c, (0.24, 0.27, 0.15), np.clip(0.26 - v, 0, 1) * 3.0 * g))
    slash = np.abs((u + v) - 1.0) < 0.17
    save("dive_flag_diff", np.where(slash[..., None], white, red) * (0.88 + 0.14 * f)[..., None])


# ------------------------------------------------------------------ materials

def spec(name, base="", normal="", color=(1, 1, 1), smooth=0.2, metal=0.0, cull="back", emit=0.0):
    p = "Economy/Art/Textures/"
    SPECS.append(dict(name=name, base=p + base + ".jpg" if base else "", normal=p + normal + ".jpg" if normal else "", color=list(color),
                      smoothness=smooth, metallic=metal, cull=cull, alphaClip=0.0, emission=emit))
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Roughness"].default_value = 1 - smooth
    b.inputs["Metallic"].default_value = metal
    b.inputs["Base Color"].default_value = (*color, 1)
    if base:
        t = m.node_tree.nodes.new("ShaderNodeTexImage")
        t.image = bpy.data.images.load(os.path.join(TEX, base + ".jpg"))
        x = m.node_tree.nodes.new("ShaderNodeMix")
        x.data_type, x.blend_type = 'RGBA', 'MULTIPLY'
        x.inputs[0].default_value = 1
        x.inputs[7].default_value = (*color, 1)
        m.node_tree.links.new(t.outputs[0], x.inputs[6])
        m.node_tree.links.new(x.outputs[2], b.inputs["Base Color"])
    MATS[name] = m


def materials():
    spec("dive_weed", "dive_weed_diff", smooth=0.3, cull="off")
    spec("dive_shell", "dive_shell_diff", "dive_shell_nor", smooth=0.15, cull="off")
    spec("dive_shell_dark", "dive_shell_diff", "dive_shell_nor", (0.34, 0.35, 0.36), 0.25, cull="off")
    spec("dive_nacre", "dive_nacre_diff", smooth=0.72, cull="off")
    spec("dive_nacre_dark", "dive_nacre_diff", color=(0.55, 0.60, 0.62), smooth=0.72, cull="off")
    spec("dive_pearl", "dive_nacre_diff", color=(1.0, 0.97, 0.94), smooth=0.88, emit=0.12)
    spec("dive_blackpearl", "dive_nacre_diff", color=(0.10, 0.13, 0.15), smooth=0.92)
    spec("dive_aqua", "dive_aqua_diff", smooth=0.88, emit=0.25)
    spec("dive_opal", "dive_opal_diff", smooth=0.9, emit=0.12)
    spec("dive_redcoral", "dive_redcoral_diff", smooth=0.3, emit=0.32)              # blue water swallows red, so it glows a little
    spec("dive_reef_ochre", "dive_reef_diff", "dive_reef_nor", (0.86, 0.62, 0.32), 0.12, emit=0.10)
    spec("dive_reef_violet", "dive_reef_diff", "dive_reef_nor", (0.74, 0.56, 0.50), 0.12, emit=0.08)
    spec("dive_reef_rose", "dive_reef_diff", "dive_reef_nor", (0.92, 0.45, 0.42), 0.12, emit=0.18)
    spec("dive_brain", "dive_brain_diff", "dive_brain_nor", (0.78, 0.66, 0.44), 0.12, emit=0.08)
    spec("dive_brain_green", "dive_brain_diff", "dive_brain_nor", (0.52, 0.64, 0.40), 0.12, emit=0.08)
    spec("dive_sponge", "dive_sponge_diff", "dive_sponge_nor", (0.94, 0.74, 0.36), 0.08, emit=0.16, cull="off")
    spec("dive_fan", "dive_redcoral_diff", color=(0.80, 0.42, 0.95), smooth=0.2, emit=0.20, cull="off")
    spec("dive_grass", "dive_weed_diff", color=(0.75, 0.82, 0.55), smooth=0.25, cull="off", emit=0.04)
    spec("dive_kelp", "dive_weed_diff", color=(1.45, 0.92, 0.42), smooth=0.3, cull="off", emit=0.05)
    spec("dive_stipe", color=(0.52, 0.44, 0.17), smooth=0.3)
    spec("dive_dollar", "dive_dollar_diff", smooth=0.1)
    spec("dive_gold", "dive_gold_diff", "dive_gold_nor", smooth=0.6, metal=0.8)
    spec("dive_glass_green", color=(0.20, 0.55, 0.40), smooth=0.45, emit=0.05)
    spec("dive_glass_blue", color=(0.16, 0.36, 0.62), smooth=0.45, emit=0.05)
    spec("dive_glass_white", color=(0.74, 0.86, 0.84), smooth=0.45)
    spec("dive_rock", "dive_rock_diff", "dive_rock_nor", smooth=0.12)
    spec("dive_buoy", "dive_buoy_diff", smooth=0.35)
    spec("dive_flag", "dive_flag_diff", smooth=0.1, cull="off")
    spec("dive_pole", color=(0.55, 0.56, 0.56), smooth=0.45, metal=0.6)
    spec("dive_rope", color=(0.42, 0.37, 0.27), smooth=0.05)
    spec("dive_concrete", "dive_concrete_diff", "dive_concrete_nor", smooth=0.08)
    spec("dive_rust", "dive_rock_diff", "dive_rock_nor", (0.95, 0.52, 0.30), 0.1)


# ------------------------------------------------------------------ mesh helpers

def obj(name, bm, material, smooth=True):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    me.materials.append(MATS[material])
    for p in me.polygons:
        p.use_smooth = smooth
    o = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(o)
    return o


def put(o, at=(0, 0, 0), rot=(0, 0, 0), s=1.0):
    from mathutils import Euler
    o.data.transform(Matrix.Translation(at) @ Euler(rot).to_matrix().to_4x4() @ Matrix.Diagonal((s, s, s, 1)))
    return o


def join(objs, name):
    bpy.ops.object.select_all(action='DESELECT')
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    if len(objs) > 1:
        bpy.ops.object.join()
    o = bpy.context.view_layer.objects.active
    o.name = o.data.name = name
    return o


def grid(bm, P, UV, wrap=False):
    """Quads between rows of points, with texture coordinates per point."""
    uv = bm.loops.layers.uv.verify()
    V = [[bm.verts.new(p) for p in row] for row in P]
    m = len(P[0])
    for i in range(len(P) - 1):
        for j in range(m if wrap else m - 1):
            k = (j + 1) % m
            idx = ((i, j), (i, k), (i + 1, k), (i + 1, j))
            f = bm.faces.new([V[a][b] for a, b in idx])
            for l, (a, b) in zip(f.loops, idx):
                t = UV[a][b]
                l[uv].uv = (t[0] + (1.0 if wrap and k == 0 and b == 0 else 0.0), t[1])
    return V


def rock(name, r, seed, squash=0.55, material="dive_rock", detail=3):
    bm = bmesh.new()
    bm.loops.layers.uv.verify()
    bmesh.ops.create_icosphere(bm, subdivisions=detail, radius=r, calc_uvs=True)
    off = Vector((seed * 3.1, seed * 1.7, 0))
    for v in bm.verts:
        d = v.co.normalized()
        v.co += d * r * (noise.noise(d * 1.6 + off) * 0.45 + noise.noise(d * 4.5 + off) * 0.16)
        v.co.z *= squash
    return obj(name, bm, material)


def crystal(base, d, length, radius, material):
    """A six-sided crystal with a slightly uneven point."""
    bm = bmesh.new()
    P, UV = [], []
    for z, k in ((-0.05, 1.0), (length * 0.74, 0.93), (length, 0.07)):
        P.append([(math.cos(i * math.pi / 3) * radius * k + (radius * 0.12 if z == length else 0), math.sin(i * math.pi / 3) * radius * k, z) for i in range(6)])
        UV.append([(i / 6, z / max(length, 0.01)) for i in range(6)])
    V = grid(bm, P, UV, wrap=True)
    bm.faces.new(V[-1])
    o = obj("crystal", bm, material, smooth=False)
    o.data.transform(Matrix.Translation(base) @ Vector((0, 0, 1)).rotation_difference(Vector(d).normalized()).to_matrix().to_4x4())
    return o


# ------------------------------------------------------------------ the finds

def seaweed():
    """A clump of young sugar kelp, about 90 cm tall: olive ribbons two fingers wide with frilled edges, each on a short
    stalk from one holdfast, rising, then bending over with the water at their own heights (B1984, build 3770: twenty
    broad green leaves read as a garden hosta)."""
    for _ in range(120):
        rnd.random()                                        # the dice the old clump took, so everything made after it stays as it was
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "world"))
    from leaves_up import leaves_up
    r = random.Random(1984)
    bm = bmesh.new()
    n = 15
    for b in range(34):
        a, young = b * 2.4 + r.uniform(-0.4, 0.4), b % 4 == 3
        L, W = r.uniform(0.25, 0.42) if young else r.uniform(0.62, 1.15), r.uniform(0.010, 0.016) if young else r.uniform(0.019, 0.032)
        tilt, bend = r.uniform(0.10, 0.55), r.uniform(0.9, 1.9)                  # how far it leans at its foot, and how much more by its tip
        flow, ph, tw = math.atan2(0.3, 1) + r.uniform(-0.9, 0.9), r.uniform(0, 6.3), r.uniform(-1.4, 1.4)
        c, P, UV = Vector((math.cos(a), math.sin(a), 0)) * 0.07 * r.random() + Vector((0, 0, -0.03)), [], []
        for k in range(n + 1):
            t = k / n
            way = a + (flow - a + math.pi) % math.tau * min(1, 1.3 * t) - math.pi * min(1, 1.3 * t)      # turns to the current on its way up
            lean = tilt + bend * t * t + 0.28 * math.sin(6 * t + ph) * t
            d = Vector((math.cos(way) * math.sin(lean), math.sin(way) * math.sin(lean), math.cos(lean)))
            if k:
                c = c + d * L / n
            turn = way + math.pi / 2 + tw * t
            side = Vector((math.cos(turn), math.sin(turn), 0))
            side = (side - d * side.dot(d)).normalized()
            up = side.cross(d)
            w = W * (0.16 + 0.84 * min(1, max(0, t - 0.06) * 7) ** 0.8) * (1 - max(0, t - 0.55) / 0.45 * 0.8)
            frill = [up * w * 0.75 * math.sin(k * 2.2 + ph + z) * min(1, 4 * t) for z in (0, 2.6)]
            P.append([c - side * w + frill[0], c, c + side * w + frill[1]])
            UV.append([(0.1, t), (0.5, t), (0.9, t)])
        grid(bm, P, UV)
    o = obj("blades", bm, "dive_kelp")
    bm = bmesh.new()
    bm.from_mesh(o.data)
    leaves_up(bm, bm.faces)                                 # a single sheet whose face looks down is drawn near black
    bm.to_mesh(o.data)
    bm.free()
    return join([o], "DiveSeaweed")


def kelp(name, seed):
    """Giant kelp: four stipes 6 to 8 m tall that rise from one holdfast and bend with the water, a long strap of a blade on a
    gas bladder at every joint (B1984, build 3769: four straight dark poles with short leaves and loose black balls read
    as bamboo). The sea city's own, taller kelp is build_mer_life.py's."""
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "world"))
    from leaves_up import leaves_up
    r = random.Random(seed)
    leaves, stems = bmesh.new(), bmesh.new()
    for q in range(4):
        a0 = q * 1.7 + r.uniform(0, 1)
        x0, y0, H, ph = math.cos(a0) * 0.36, math.sin(a0) * 0.36, r.uniform(5.8, 8.0), r.uniform(0, 6.3)

        def at(z):
            t = z / H
            part, bend = 0.22 + 0.78 * min(1.0, z / 2.2) ** 0.8, 0.05 + 0.24 * t
            return Vector((x0 * part + 0.95 * t * t + bend * math.sin(z * 1.15 + ph), y0 * part + 0.30 * t * t + bend * math.cos(z * 0.95 + ph), z - 0.08))
        P, UV = [], []
        for k in range(17):
            z = H * k / 16
            rad = 0.019 * (1 - 0.55 * k / 16)
            c = at(z)
            P.append([c + Vector((math.cos(j / 4 * math.tau) * rad, math.sin(j / 4 * math.tau) * rad, 0)) for j in range(4)])
            UV.append([(j / 4, z) for j in range(4)])
        grid(stems, P, UV, wrap=True)
        z, k = 0.45, 0
        while z < H:
            t = z / H
            a = k * 2.4 + q + r.uniform(-0.5, 0.5)
            out = Vector((math.cos(a), math.sin(a), 0))
            side = Vector((-out.y, out.x, 0))
            L, W, base = r.uniform(1.05, 1.65) * (1.05 - 0.35 * t), r.uniform(0.065, 0.10), at(z)
            rise, sweep, tw = r.uniform(0.3, 0.62) + 0.35 * max(0, 0.3 - t), r.uniform(-0.25, 0.25), r.uniform(-1.3, 1.3)
            droop, wave, roll = r.uniform(0.10, 0.34), r.uniform(0.05, 0.10), r.uniform(0, 6.3)
            P, UV = [], []
            for i in range(7):
                e = i / 6
                c = base + out * (0.09 + L * (0.84 * e - 0.30 * e * e)) + side * (sweep * L * e * e + wave * L * math.sin(5.2 * e + roll) * e) + Vector((0.46, 0.15, 0)) * L * e * e
                c += Vector((0, 0, L * (rise * e - (rise * 0.72 + 0.06) * e * e - droop * e ** 4 + 0.6 * wave * math.sin(6.5 * e + roll * 1.7) * e)))
                w = W * (math.sin(math.pi * min(1, e * 0.90 + 0.07)) ** 0.62 * (1 - 0.25 * e) + 0.02)
                turn = tw * e + 0.5 * math.sin(4.0 * e + roll)
                d = side * math.cos(turn) + Vector((0, 0, math.sin(turn)))
                P.append([c + d * w * j + Vector((0, 0, (0.020 * math.sin(e * 24 + j * 2.1 + k) * (1 - 0.5 * e) + 0.009) * abs(j))) for j in (-1, 0, 1)])
                UV.append([(j / 2 + 0.5, e) for j in (-1, 0, 1)])
            grid(leaves, P, UV)
            # the bladder: a drop as long as a finger, from the stipe to the foot of the blade
            P = [[base + out * x + (side * math.cos(j / 4 * math.tau) + Vector((0, 0, 1)) * math.sin(j / 4 * math.tau)) * w for j in range(4)] for x, w in ((0.0, 0.006), (0.045, 0.024), (0.10, 0.010))]
            grid(stems, P, [[(j / 4, e) for j in range(4)] for e in (0, 0.5, 1)], wrap=True)
            z += r.uniform(0.26, 0.37) * (1.25 - 0.45 * t)
            k += 1
    for q in range(22):                                     # the holdfast: a knot of little roots gripping the bottom
        a, reach, h = q * 2.4 + r.uniform(-0.3, 0.3), r.uniform(0.15, 0.38), r.uniform(0.08, 0.26)
        o, s_ = Vector((math.cos(a), math.sin(a), 0)), Vector((-math.sin(a), math.cos(a), 0))
        P = []
        for i in range(5):
            e = i / 4
            c = o * (0.04 + reach * e ** 1.2) + s_ * (0.04 * math.sin(5 * e + q)) + Vector((0, 0, h * (1 - e) ** 1.4 + 0.04 * math.sin(math.pi * e) - 0.05 * e))
            w = 0.020 * (1 - 0.5 * e)
            P.append([c + s_ * math.cos(j / 3 * math.tau) * w + Vector((0, 0, math.sin(j / 3 * math.tau) * w)) for j in range(3)])
        grid(stems, P, [[(j / 3, i) for j in range(3)] for i in range(5)], wrap=True)
    blades = obj("blades", leaves, "dive_kelp")
    bm = bmesh.new()
    bm.from_mesh(blades.data)
    leaves_up(bm, bm.faces)                                 # a single sheet whose face looks down is drawn near black
    bm.to_mesh(blades.data)
    bm.free()
    return join([blades, obj("stems", stems, "dive_stipe")], name)


def staghorn():
    """Branching coral: rounded antlers from one foot."""
    r = random.Random(41)
    bm = bmesh.new()
    uv = bm.loops.layers.uv.verify()

    def limb(p, d, length, rad, left):
        P, UV = [], []
        s = d.orthogonal().normalized()
        n = 3 if left else 4
        for i in range(n):
            t = i / (n - 1)
            c = p + d * length * t + Vector((0, 0, 0.10 * length * t * t))
            q = rad * (1 - 0.28 * t) if left or i < n - 1 else rad * 0.25
            P.append([c + (s * math.cos(j / 5 * math.tau) + d.cross(s) * math.sin(j / 5 * math.tau)) * q for j in range(5)])
            UV.append([(j / 5 * 0.5 + 0.1, (t * length + left) * 1.6) for j in range(5)])
        grid(bm, P, UV, wrap=True)
        if left:
            for _ in range(r.randint(2, 3)):
                v = Vector((d.x + r.uniform(-1, 1), d.y + r.uniform(-1, 1), d.z + r.uniform(0.0, 0.7))).normalized()
                limb(p + d * length * 0.94 + Vector((0, 0, 0.09 * length)), v, length * r.uniform(0.62, 0.86), rad * 0.74, left - 1)
    for k in range(6):
        a = k * 1.05
        limb(Vector((math.cos(a) * 0.12, math.sin(a) * 0.12, -0.08)), Vector((math.cos(a) * 0.75, math.sin(a) * 0.75, 0.9)).normalized(), 0.30, 0.050, 3)
    return join([obj("limbs", bm, "dive_reef_ochre"), rock("foot", 0.30, 6)], "DiveStaghorn")


def braincoral():
    """Domes of boulder coral, grown together."""
    parts = []
    for k, (x, y, q) in enumerate(((0, 0, 0.42), (0.44, 0.16, 0.26), (-0.32, 0.30, 0.22), (0.12, -0.42, 0.19))):
        P, UV = [], []
        for i in range(13):
            ph = 0.02 + i / 12 * 1.72
            P.append([Vector((x, y, -0.03)) + Vector((math.sin(ph) * math.cos(j / 26 * math.tau), math.sin(ph) * math.sin(j / 26 * math.tau), math.cos(ph) * 0.80)) * q
                      * (1 + 0.13 * noise.noise(Vector((math.sin(ph) * math.cos(j / 26 * math.tau) * 1.8, math.sin(ph) * math.sin(j / 26 * math.tau) * 1.8, k * 3 + math.cos(ph))))) for j in range(26)])
            UV.append([(0.5 + 0.62 * ph * q / 0.42 * math.cos(j / 26 * math.tau), 0.5 + 0.62 * ph * q / 0.42 * math.sin(j / 26 * math.tau)) for j in range(26)])
        bm = bmesh.new()
        uv = bm.loops.layers.uv.verify()
        V = [[bm.verts.new(p) for p in row] for row in P]
        for i in range(12):
            for j in range(26):
                m = (j + 1) % 26
                f = bm.faces.new((V[i][j], V[i][m], V[i + 1][m], V[i + 1][j]))
                for l, (a, b) in zip(f.loops, ((i, j), (i, m), (i + 1, m), (i + 1, j))):
                    l[uv].uv = UV[a][b]
        parts.append(obj("dome", bm, "dive_brain" if k != 1 else "dive_brain_green"))
    return join(parts, "DiveBrainCoral")


def tablecoral():
    """A table coral, one colony of three tiers: thin dished plates on trumpet stalks, their rims broken into short fingers,
    with little upright branches all over the top (B1984: the plates were smooth slabs on posts, with polyps as big as plums; then
    their rims were torn like slate and the pits still a finger wide). The edge grows in a fringe of fingers, close set and turned up."""
    parts = []
    rnd, FINE = random.Random(429), 6.2                                              # the picture's repeats a meter: pits of under a centimeter
    for k, (x, y, z, q) in enumerate(((0, 0, 0.46, 0.62), (0.36, 0.28, 0.27, 0.42), (-0.38, 0.10, 0.18, 0.38))):
        N, off = 52, Vector((k * 7.3, 2.1, 0.4))
        foot = Vector((x * 0.45, y * 0.45, -0.06))                                          # the stalks lean out from one foot
        finger = [rnd.uniform(-0.035, 0.025) for j in range(N)]
        def rim(a):
            return 1 + 0.34 * noise.noise(Vector((math.cos(a) * 1.1, math.sin(a) * 1.1, 0)) + off) + 0.14 * noise.noise(Vector((math.cos(a) * 3.1, math.sin(a) * 3.1, 0)) + off)
        def top(ex, ey, rr):
            """Height of the upper face: a shallow dish that waves a little."""
            return z + q * (0.13 * rr ** 2.2 + 0.11 * noise.noise(Vector((ex * 2.6, ey * 2.6, 1.0)) + off))
        P, UV = [], []
        prof = [(0.02, 0), (0.30, 0), (0.58, 0), (0.82, 0), (1.0, 0), (0.985, -0.011), (0.72, -0.032), (0.40, -0.055), (0.17, -0.12), (0.10, -0.5), (0.13, -1.0)]
        for n, (rr, h) in enumerate(prof):
            row, uvs = [], []
            for j in range(N):
                a = j / N * math.tau
                e = q * rr * (rim(a) if rr > 0.2 else 1) * (1 + (finger[j] if rr > 0.95 else 0.25 * finger[j] if rr > 0.8 else 0))
                ex, ey = math.cos(a) * e, math.sin(a) * e
                if h > -0.1:
                    at = Vector((x + ex, y + ey, top(ex, ey, rr) + h * (1 if n > 4 else 0)))
                else:
                    t = (-h - 0.12) / 0.88                                                   # down the stalk to the foot
                    at = Vector((x + ex, y + ey, z - 0.12 * q)).lerp(foot + Vector((ex, ey, 0)), max(0.0, t))
                row.append(tuple(at))
                uvs.append((ex * FINE + k * 0.37, ey * FINE) if h > -0.1 else (j / N * 0.8 * FINE / 2.6, at.z * FINE))
            P.append(row)
            UV.append(uvs)
        bm = bmesh.new()
        uv = bm.loops.layers.uv.verify()
        V = [[bm.verts.new(p) for p in row] for row in P]
        for i in range(len(P) - 1):
            for j in range(N):
                m = (j + 1) % N
                f = bm.faces.new((V[i][j], V[i][m], V[i + 1][m], V[i + 1][j]))
                for l, (a, b) in zip(f.loops, ((i, j), (i, m), (i + 1, m), (i + 1, j))):
                    l[uv].uv = UV[a][b]
        bm.faces.new(V[0])
        def branch(c, tip, r, turn):
            """One small branch, three-sided and blunt."""
            ring = []
            for t in range(3):
                w = turn + t * math.tau / 3
                o = Vector((math.cos(w), math.sin(w), 0))
                ring.append((bm.verts.new(c + o * r), bm.verts.new(tip + o * r * 0.55)))
            fs = [bm.faces.new((ring[t][0], ring[(t + 1) % 3][0], ring[(t + 1) % 3][1], ring[t][1])) for t in range(3)] + [bm.faces.new([w[1] for w in ring])]
            for f in fs:
                for l in f.loops:
                    l[uv].uv = (c.x * FINE + k * 0.37 + (l.vert.co.z - c.z) * 3.0, c.y * FINE + (l.vert.co - c).dot(o) * 3.0)
        for _ in range(int(160 * q)):                                                        # the small branches on top, leaning outward, thicker toward the edge
            a, rr = rnd.uniform(0, math.tau), rnd.uniform(0.04, 0.93) ** 0.42
            e = q * rr * rim(a)
            c = Vector((x + math.cos(a) * e, y + math.sin(a) * e, top(math.cos(a) * e, math.sin(a) * e, rr) - 0.006))
            branch(c, c + Vector((math.cos(a) * 0.020 * rr, math.sin(a) * 0.020 * rr, rnd.uniform(0.018, 0.038))), rnd.uniform(0.0065, 0.0105), a)
        for j in range(int(92 * q ** 0.7)):                                                 # the fringe: fingers off the edge, outward and up
            a = (j + rnd.uniform(-0.3, 0.3)) / int(92 * q ** 0.7) * math.tau
            e = q * rim(a) * 0.975
            out = Vector((math.cos(a), math.sin(a), 0))
            c = Vector((x, y, 0)) + out * e + Vector((0, 0, top(out.x * e, out.y * e, 1.0) - 0.008))
            branch(c, c + out * rnd.uniform(0.022, 0.050) + Vector((-out.y, out.x, 0)) * rnd.uniform(-0.012, 0.012) + Vector((0, 0, rnd.uniform(0.004, 0.024))), rnd.uniform(0.009, 0.014), a)
        parts.append(obj("plate", bm, "dive_reef_violet"))
    return join(parts, "DiveTableCoral")


def valve(inside, material, r=0.17):
    """Half an oyster shell, hinge at the origin and opening toward -y, cup up. Rough and scalloped at the lip."""
    bm = bmesh.new()
    P, UV = [], []
    n, m = 9, 28
    for i in range(n + 1):
        t = max(0.02, i / n)
        row, uvs = [], []
        for j in range(m):
            th = j / m * math.tau
            lip = 1 + 0.05 * math.sin(th * 7 + 1) * t + 0.035 * math.sin(th * 13) * t
            x, y = math.cos(th) * r * t * lip, -r * 0.95 + math.sin(th) * r * t * lip * 0.98
            x *= 1 - 0.30 * max(0.0, (y + r * 0.95) / r)
            z = 0.065 * (t ** 2.2) + (0.006 * math.sin(t * 20 + math.sin(th * 3)) * t if not inside else 0.013 + 0.002 * math.sin(th * 5) * t)
            if t > 0.95:
                z = 0.068
            row.append((x, y, z))
            uvs.append((0.5 + 0.5 * t * math.cos(th), 0.5 + 0.5 * t * math.sin(th)) if inside else (j / m * 2, t))
        P.append(row)
        UV.append(uvs)
    V = grid(bm, P, UV, wrap=True)
    bm.faces.new(V[0])
    return obj("valve", bm, material)


def oyster(name, shell, nacre, pearl, radius):
    parts = []
    for ins, m in ((False, shell), (True, nacre)):
        parts.append(put(valve(ins, m), (0, 0.10, 0.035), (0.10, 0, 0)))
        lid = put(valve(ins, m), rot=(0, math.pi, 0))                       # the lid: cup down, then opened back
        parts.append(put(lid, (0, 0.10, 0.06), (-math.radians(108), 0, 0)))
    bm = bmesh.new()
    bm.loops.layers.uv.verify()
    bmesh.ops.create_uvsphere(bm, u_segments=24, v_segments=14, radius=radius, calc_uvs=True)
    parts.append(put(obj("pearl", bm, pearl), (0.01, -0.065, 0.066 + radius)))
    parts.append(put(rock("bed", 0.21, 4, 0.22), (0.02, 0.05, -0.015)))
    return join(parts, name)


def aquamarine():
    parts = [put(rock("r", 0.27, 11, 0.5), (0, 0, 0.03))]
    for k in range(11):
        a, rr = k * 2.4 + rnd.uniform(-0.3, 0.3), 0.02 + 0.018 * k
        L = (0.38 - 0.022 * k) * rnd.uniform(0.85, 1.1)
        parts.append(crystal(Vector((math.cos(a) * rr, math.sin(a) * rr, top_at(parts[0], math.cos(a) * rr, math.sin(a) * rr) - 0.02)), (math.cos(a) * rr * 3, math.sin(a) * rr * 3, 1), L, rnd.uniform(0.024, 0.042), "dive_aqua"))
    return join(parts, "DiveAquamarine")


def top_at(o, x, y):
    """Height of a stone's top at (x, y)."""
    return max((v.co.z for v in o.data.vertices if (v.co.x - x) ** 2 + (v.co.y - y) ** 2 < 0.05 ** 2), default=0.0)


def opal():
    """A split sea stone with a hollow full of rounded opal."""
    parts = [put(rock("r", 0.26, 21, 0.62), (0, 0, 0.05))]
    parts.append(put(rock("lid", 0.17, 23, 0.6), (0.23, 0.17, 0.03), (0.4, 0.5, 0)))
    for k in range(15):
        a, rr = k * 2.4, 0.042 * math.sqrt(k)
        bm = bmesh.new()
        r = rnd.uniform(0.032, 0.055)
        bm.loops.layers.uv.verify()
        bmesh.ops.create_uvsphere(bm, u_segments=14, v_segments=9, radius=r, calc_uvs=True)
        for v in bm.verts:
            v.co *= 1 + 0.16 * noise.noise(v.co * 22 + Vector((k, 0, 0)))
        parts.append(put(obj("node", bm, "dive_opal"), (math.cos(a) * rr - 0.01, math.sin(a) * rr - 0.03, top_at(parts[0], math.cos(a) * rr - 0.01, math.sin(a) * rr - 0.03) + 0.008)))
    return join(parts, "DiveOpal")


def redcoral():
    """A little tree of precious red coral on a stone."""
    parts = [put(rock("r", 0.2, 31, 0.5), (0, 0, 0.0))]

    def limb(p, d, r, depth):
        n = 5
        bm = bmesh.new()
        P, UV = [], []
        L = 0.085 * (0.8 + 0.25 * depth) * rnd.uniform(0.85, 1.15)
        q = Vector(p)
        dirs = Vector(d).normalized()
        for i in range(n + 1):
            t = i / n
            dirs = (dirs + Vector((rnd.uniform(-1, 1), rnd.uniform(-1, 1), 0.2)) * 0.10).normalized()
            side = dirs.cross(Vector((0.3, 1, 0.1))).normalized()
            up = side.cross(dirs)
            rad = r * (1 - 0.28 * t) if depth or i < n else r * 0.35
            P.append([q + side * math.cos(j / 8 * math.tau) * rad + up * math.sin(j / 8 * math.tau) * rad for j in range(8)])
            UV.append([(j / 8, t) for j in range(8)])
            if i < n:
                q = q + dirs * L / n
        V = grid(bm, P, UV, wrap=True)
        bm.faces.new(V[-1])
        parts.append(obj("limb", bm, "dive_redcoral"))
        if depth:
            for s in (-1, 1) if depth != 2 else (-1, 0.1, 1):
                b = Vector((dirs.x + s * rnd.uniform(0.5, 0.9), dirs.y + rnd.uniform(-0.5, 0.5), dirs.z + 0.15))
                limb(q - dirs * r * 0.6, b, r * 0.74, depth - 1)
    limb((0, 0, 0.05), (0.1, 0, 1), 0.026, 4)
    return join(parts, "DiveRedCoral")


def sanddollar():
    parts = []
    for x, y, a, tilt, r in ((0, 0, 0.3, 0.12, 0.13), (0.21, 0.13, 1.9, -0.25, 0.10), (-0.16, 0.18, 4.0, 0.3, 0.085)):
        bm = bmesh.new()
        P, UV = [], []
        for i in range(9):
            t = i / 8
            ph = t * math.pi
            rad, z = r * min(1.0, math.sin(ph) ** 0.45 if 0 < t < 1 else 0.02), r * 0.13 * math.cos(ph) + (r * 0.09 * (1 - math.sin(ph)) if t < 0.5 else 0)
            P.append([(math.cos(j / 24 * math.tau) * rad, math.sin(j / 24 * math.tau) * rad, z) for j in range(24)])
            UV.append([(0.5 + 0.5 * rad / r * math.cos(j / 24 * math.tau), 0.5 + 0.5 * rad / r * math.sin(j / 24 * math.tau)) for j in range(24)])
        V = grid(bm, P, UV)
        uv = bm.loops.layers.uv.verify()
        for i in range(8):                                   # close the ring with its own texture places
            f = bm.faces.new((V[i][23], V[i][0], V[i + 1][0], V[i + 1][23]))
            for l, (q, w) in zip(f.loops, ((i, 23), (i, 0), (i + 1, 0), (i + 1, 23))):
                l[uv].uv = UV[q][w]
        parts.append(put(obj("dollar", bm, "dive_dollar"), (x, y, r * 0.13), (tilt, tilt * 0.5, a)))
    return join(parts, "DiveSandDollar")


def seaglass():
    parts = []
    for k in range(13):
        bm = bmesh.new()
        bm.loops.layers.uv.verify()
        bmesh.ops.create_icosphere(bm, subdivisions=2, radius=rnd.uniform(0.028, 0.055), calc_uvs=True)
        for v in bm.verts:
            v.co *= 1 + 0.35 * noise.noise(v.co * 16 + Vector((k * 5, 0, 0)))
            v.co.z *= 0.42
        a, rr = k * 2.4, 0.055 * math.sqrt(k)
        parts.append(put(obj("glass", bm, ("dive_glass_green", "dive_glass_blue", "dive_glass_white")[k % 3]),
                         (math.cos(a) * rr, math.sin(a) * rr, 0.016), (rnd.uniform(-0.3, 0.3), rnd.uniform(-0.3, 0.3), a)))
    return join(parts, "DiveSeaGlass")


def coins():
    """Old gold coins, part heaped and part in the sand, by a broken pot."""
    parts = []

    def coin(at, rot, r=0.042):
        bm = bmesh.new()
        P, UV = [], []
        for rad, z in ((0.002, 0.0034), (r * 0.93, 0.0048), (r, 0.0042), (r, -0.0042), (r * 0.93, -0.0048), (0.002, -0.0034)):
            P.append([(math.cos(j / 12 * math.tau) * rad, math.sin(j / 12 * math.tau) * rad, z) for j in range(12)])
            UV.append([(0.5 + 0.5 * rad / r * math.cos(j / 12 * math.tau), 0.5 + 0.5 * rad / r * math.sin(j / 12 * math.tau)) for j in range(12)])
        V = grid(bm, P, UV)
        uv = bm.loops.layers.uv.verify()
        for i in range(len(P) - 1):
            f = bm.faces.new((V[i][11], V[i][0], V[i + 1][0], V[i + 1][11]))
            for l, (q, w) in zip(f.loops, ((i, 11), (i, 0), (i + 1, 0), (i + 1, 11))):
                l[uv].uv = UV[q][w]
        parts.append(put(obj("coin", bm, "dive_gold"), at, rot))
    for k in range(22):
        a, rr = k * 2.4, 0.027 * math.sqrt(k)
        coin((math.cos(a) * rr, math.sin(a) * rr, max(0.008, 0.075 - rr * 0.6)), (rnd.uniform(-0.45, 0.45), rnd.uniform(-0.45, 0.45), a))
    for k in range(5):
        a = k * 1.3 + 0.4
        coin((math.cos(a) * 0.24, math.sin(a) * 0.22, 0.012), (rnd.uniform(-0.3, 0.3) + (1.0 if k == 2 else 0), rnd.uniform(-0.2, 0.2), a))
    # half of a clay pot, lying open toward the coins
    bm = bmesh.new()
    P, UV = [], []
    prof = ((0.0, 0.05), (0.03, 0.09), (0.09, 0.125), (0.16, 0.12), (0.21, 0.08), (0.235, 0.065), (0.26, 0.08))
    for skin in (0, -0.011):
        rows = prof if skin == 0 else prof[::-1]
        for h, r in rows:
            jag = 0.05 * noise.noise(Vector((h * 40, 3, 0)))
            P.append([(h, math.cos(math.pi * (0.08 + jag + 1.22 * j / 14)) * (r + skin), math.sin(math.pi * (0.08 + jag + 1.22 * j / 14) + math.pi) * (r + skin)) for j in range(15)])
            UV.append([(j / 14, h * 3) for j in range(15)])
    grid(bm, P, UV)
    SPECS_POT = "dive_pot"
    if SPECS_POT not in MATS:
        spec(SPECS_POT, "econ_stone_diff", "econ_stone_nor", (0.86, 0.52, 0.36), 0.1, cull="off")
    parts.append(put(obj("pot", bm, SPECS_POT), (-0.16, 0.13, 0.085), (0.2, -0.12, 2.6)))
    return join(parts, "DiveCoins")


def buoy():
    """A dive buoy: a round red and white float with a short mast and the diver's flag, about 1.9 m above the water.
    The origin is at the water line; DiveBuild hangs the rope under it down to the sea bed."""
    parts = []
    bm = bmesh.new()
    P, UV = [], []
    for i in range(17):
        ph = i / 16 * math.pi
        P.append([(math.sin(ph) * 0.42 * math.cos(j / 28 * math.tau), math.sin(ph) * 0.42 * math.sin(j / 28 * math.tau), 0.12 - 0.40 * math.cos(ph)) for j in range(28)])
        UV.append([(j / 28, i / 16) for j in range(28)])
    grid(bm, P, UV, wrap=True)
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-4)
    parts.append(obj("float", bm, "dive_buoy"))

    def tube(r, z0, z1, m, n=14):
        bm = bmesh.new()
        P = [[(math.cos(j / n * math.tau) * rr, math.sin(j / n * math.tau) * rr, z) for j in range(n)] for rr, z in ((0.001, z0), (r, z0), (r, z1), (0.001, z1))]
        grid(bm, P, [[(j / n, i / 3) for j in range(n)] for i in range(4)], wrap=True)
        return obj("tube", bm, m)
    parts += [tube(0.10, 0.46, 0.56, "dive_pole"), tube(0.020, 0.5, 1.92, "dive_pole"), tube(0.03, 1.90, 1.95, "dive_pole"), tube(0.07, -0.42, -0.26, "dive_pole")]
    bm = bmesh.new()
    P, UV = [], []
    for i in range(6):
        P.append([(0.02 + 0.72 * j / 14, 0.05 * math.sin(j / 14 * 6.5 + i * 0.15) * (j / 14), 1.36 + 0.52 * i / 5 - 0.05 * (j / 14) ** 2) for j in range(15)])
        UV.append([(j / 14, i / 5) for j in range(15)])
    grid(bm, P, UV)
    parts.append(obj("flag", bm, "dive_flag"))
    return join(parts, "DiveBuoy")


def rope():
    """A meter of buoy rope, hanging down from the origin; DiveBuild stretches it to the sea bed."""
    bm = bmesh.new()
    grid(bm, [[(math.cos(j / 8 * math.tau) * 0.014, math.sin(j / 8 * math.tau) * 0.014, z) for j in range(8)] for z in (0, -1)], [[(j / 8, z) for j in range(8)] for z in (0, 1)], wrap=True)
    return join([obj("rope", bm, "dive_rope")], "DiveRope")


def mooring():
    """The block that holds a dive buoy: old cast concrete, its edges worn round and one corner broken off, sunk crooked into
    the sand and grown over, with a rusty ring on top and a few links of chain down its side (B1984: the rope ran into a bare
    boulder). The origin is on the sand, under the ring."""
    parts = []
    bm = bmesh.new()
    bm.loops.layers.uv.verify()
    bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.subdivide_edges(bm, edges=bm.edges, cuts=17, use_grid_fill=True)
    half = Vector((0.52, 0.47, 0.34))
    for v in bm.verts:
        q = Vector([v.co[k] * 2 for k in range(3)])
        q = Vector([q[k] * (half[k] * (1 + (0.05 * (1 - q.z) if k < 2 else 0))) for k in range(3)])        # a mold leaves it wider below
        r = 0.085 + 0.04 * noise.noise(q * 2.1)                                        # round the edges: clamp to the core, then out by r
        core = Vector([max(-half[k] + r, min(half[k] - r, q[k])) for k in range(3)])
        d = q - core
        q = core + d.normalized() * r if d.length > r else q
        chip = (q.x / half.x + q.y / half.y + q.z / half.z) - 2.15 + 0.25 * noise.noise(q * 6.0)
        if chip > 0:                                                                    # the broken corner
            q -= Vector((1, 1, 1)).normalized() * chip * 0.34
        n = q.normalized()
        q += n * (0.016 * noise.noise(q * 4.0 + Vector((3, 0, 0))) + 0.011 * noise.noise(q * 13.0) + 0.02 * max(0.0, noise.noise(q * 5.0 + Vector((0, 7, 0)))))
        v.co = q
    uv = bm.loops.layers.uv.active
    bm.normal_update()
    for f in bm.faces:
        ax = max(range(3), key=lambda k: abs(f.normal[k]))
        for l in f.loops:
            c = l.vert.co
            l[uv].uv = ((c.y if ax == 0 else c.x) / 1.5 + 0.31 * ax, (c.y if ax == 2 else c.z) / 1.5 + 0.17 * ax)
    parts.append(put(obj("block", bm, "dive_concrete"), (0, 0, 0.17), (0.09, -0.06, 0.2)))

    def link(at, rot, long=0.055, wide=0.034, thick=0.0095, n=18, m=7):
        """One oval link of chain, or a ring when it is as long as it is wide."""
        P, UV = [], []
        for i in range(n + 1):
            a = i / n * math.tau
            c, o = Vector((math.cos(a) * wide, 0, math.sin(a) * long)), Vector((math.cos(a), 0, math.sin(a)))
            k = thick * (1 + 0.25 * noise.noise(Vector((math.cos(a) * 2, math.sin(a) * 2, at[0] * 30))))
            P.append([c + (o * math.cos(j / m * math.tau) + Vector((0, 1, 0)) * math.sin(j / m * math.tau)) * k for j in range(m)])
            UV.append([(j / m * 0.1, i / n * 0.6) for j in range(m)])
        bm = bmesh.new()
        grid(bm, P, UV, wrap=True)
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
        parts.append(put(obj("link", bm, "dive_rust"), at, rot))
    link((0.0, 0.0, 0.575), (0.12, 0.0, 0.5), 0.095, 0.095, 0.014, 24, 8)
    top = [(0.06, -0.05, 0.535), (0.10, -0.13, 0.527), (0.14, -0.215, 0.520), (0.175, -0.30, 0.510), (0.21, -0.385, 0.497)]
    side = [(0.243, -0.475, 0.455), (0.262, -0.515, 0.375), (0.275, -0.53, 0.285), (0.285, -0.54, 0.195), (0.30, -0.56, 0.105)]
    flat = [(0.33, -0.63, 0.03), (0.39, -0.70, 0.015), (0.47, -0.745, 0.008), (0.56, -0.765, -0.004)]
    run = [Vector(p) for p in top + side + flat]
    for k, p in enumerate(run):                                                        # each link lies along the run, every other one on edge
        d = (run[min(k + 1, len(run) - 1)] - run[max(k - 1, 0)]).normalized()
        q = d.to_track_quat('Z', 'Y').to_euler()
        from mathutils import Euler
        turned = (Euler(q).to_matrix() @ Euler((0, 0, math.pi / 2 * (k % 2) + 0.3)).to_matrix()).to_euler()
        link(tuple(p), tuple(turned))
    r = random.Random(1984)
    block = parts[0].data
    faces = [f for f in block.polygons if f.center.z > 0.1 and Vector((f.center.x - 0.2, f.center.y + 0.35)).length > 0.28]
    bm = bmesh.new()                                                                   # barnacles in clumps, and tufts of weed that took hold on it
    bm.loops.layers.uv.verify()
    for k in range(13):
        f = r.choice(faces)
        across = f.normal.orthogonal().normalized()
        for _ in range(r.randint(5, 16)):
            c = f.center + (across * r.gauss(0, 0.045) + f.normal.cross(across) * r.gauss(0, 0.045))
            g = min(faces, key=lambda e: (e.center - c).length_squared)
            c, n, q = c + g.normal * (g.center - c).dot(g.normal), g.normal, r.uniform(0.007, 0.017)
            a_ = n.orthogonal().normalized()
            ring = lambda w, h: [bm.verts.new(c + n * h * q + (a_ * math.cos(t / 7 * math.tau) + n.cross(a_) * math.sin(t / 7 * math.tau)) * q * w * (1 + 0.12 * (t % 2))) for t in range(7)]
            A, B, C = ring(1.0, -0.1), ring(0.5, 0.85), ring(0.34, 0.45)
            for U, W in ((A, B), (B, C)):
                for t in range(7):
                    bm.faces.new((U[t], U[(t + 1) % 7], W[(t + 1) % 7], W[t]))
    parts.append(obj("barnacles", bm, "dive_shell"))
    bm = bmesh.new()
    for k in range(17):
        f = faces[(k * 61 + r.randrange(40)) % len(faces)]
        across, size = f.normal.orthogonal().normalized(), r.uniform(0.7, 1.3)
        for b in range(r.randint(12, 24)):
            foot = f.center + (across * r.gauss(0, 0.028) + f.normal.cross(across) * r.gauss(0, 0.028)) * size - f.normal * 0.01
            H, yaw = r.uniform(0.05, 0.16) * size, r.uniform(0, math.tau)
            side = Vector((math.cos(yaw), math.sin(yaw), 0)) * 0.0045
            lean = f.normal * r.uniform(0.3, 0.8) + Vector((0.35 + r.uniform(-0.3, 0.3), 0.15 + r.uniform(-0.3, 0.3), 0.5))
            P = [[foot + lean * H * t + Vector((0, 0, -0.3 * H * t * t)) + side * w * (1 - 0.8 * t) for w in (-1, 1)] for t in (0, 0.4, 0.75, 1)]
            grid(bm, P, [[(0.3, t), (0.7, t)] for t in (0, 0.4, 0.75, 1)])
    parts.append(obj("weed", bm, "dive_grass"))
    return join(parts, "DiveMooring")


def seagrass():
    """A round patch of sea grass, thin at its edge, up to 45 cm tall."""
    r = random.Random(71)
    bm = bmesh.new()
    for k in range(180):
        a, d = r.uniform(0, math.tau), 0.95 * math.sqrt(r.random())
        H, w = r.uniform(0.22, 0.55) * (1.1 - 0.5 * d), r.uniform(0.0035, 0.0065)      # narrow ribbons (B1984: broad ones read as paper wedges)
        yaw, lean = r.uniform(0, math.tau), Vector((0.5 + r.uniform(-0.3, 0.3), 0.2 + r.uniform(-0.3, 0.3), 0))
        side = Vector((math.cos(yaw), math.sin(yaw), 0)) * w
        P, UV = [], []
        for i in range(4):
            t = i / 3
            c = Vector((math.cos(a) * d, math.sin(a) * d, -0.03)) + lean * H * 0.7 * t * t + Vector((0, 0, H * (t - 0.12 * t * t)))
            s = side * (1 - 0.75 * t * t)
            P.append([c - s, c + s])
            UV.append([(0.3, t), (0.7, t)])
        grid(bm, P, UV)
    return join([obj("grass", bm, "dive_grass")], "DiveSeaGrass")


def rubble():
    """Broken coral, pebbles and shell on the sand."""
    r = random.Random(81)
    parts = []
    for k in range(16):
        a, d = r.uniform(0, math.tau), 0.85 * r.random() ** 0.7
        at = (math.cos(a) * d, math.sin(a) * d, 0.0)
        if k % 3 == 0:                                    # a broken branch
            bm = bmesh.new()
            q, L = r.uniform(0.010, 0.020), r.uniform(0.10, 0.22)
            grid(bm, [[(x * L - L / 2, math.cos(j / 6 * math.tau) * q * s, math.sin(j / 6 * math.tau) * q * s + 0.03 * x * x) for j in range(6)] for x, s in ((0, 0.3), (0.05, 1), (0.5, 0.9), (0.95, 0.8), (1, 0.2))],
                 [[(j / 6, x) for j in range(6)] for x in (0, 0.05, 0.5, 0.95, 1)], wrap=True)
            parts.append(put(obj("twig", bm, "dive_reef_ochre"), (at[0], at[1], q * 0.7), (0, 0, a * 3)))
        elif k % 3 == 1:
            bm = bmesh.new()                               # half a clam shell, ribbed
            q = r.uniform(0.022, 0.045)
            P = [[(math.cos(j / 12 * math.pi - 0.0) * q * t, math.sin(j / 12 * math.pi) * q * 1.15 * t, q * 0.45 * (1 - t * t) + 0.0015 * (j % 2) * t) for j in range(13)] for t in (0.05, 0.4, 0.75, 1.0)]
            grid(bm, P, [[(j / 12, t) for j in range(13)] for t in (0.05, 0.4, 0.75, 1.0)])
            parts.append(put(obj("clam", bm, "dive_shell"), at, (0, 0, a * 5)))
        else:
            q = r.uniform(0.03, 0.08)
            parts.append(put(rock("pebble", q, 40 + k, 0.6, detail=2), (at[0], at[1], q * 0.12)))
    return join(parts, "DiveRubble")


def sponge():
    """Tube sponges: a clump of soft, lumpy pipes, each swelling toward a rolled lip round a deep dark mouth, tall ones in the
    middle and buds at the foot (B1984: seven straight rust-red pipes of one width read as a bundle of sticks)."""
    r = random.Random(92)
    parts = []
    for k in range(11):
        a, big = k * 2.4 + r.uniform(-0.3, 0.3), k < 7
        d = 0.060 * math.sqrt(k) if big else 0.17 + r.uniform(-0.02, 0.03)
        x, y = math.cos(a) * d, math.sin(a) * d
        H = r.uniform(0.34, 0.60) * (1 - 0.05 * k) if big else r.uniform(0.07, 0.16)
        q = r.uniform(0.046, 0.064) if big else r.uniform(0.026, 0.038)
        lean = Vector((math.cos(a), math.sin(a), 0)) * ((0.02 + 0.09 * d / 0.15) if big else 0.02) * r.uniform(0.7, 1.2)
        sway = Vector((-math.sin(a), math.cos(a), 0)) * r.uniform(-0.04, 0.04) * (1.0 if big else 0.2)
        P, UV = [], []
        for h, w in ((-0.05, 0.95), (0.06, 0.72), (0.2, 0.74), (0.34, 0.86), (0.48, 0.90), (0.62, 1.0), (0.76, 1.10), (0.88, 1.17), (0.96, 1.14), (1.0, 1.0), (0.985, 0.84), (0.90, 0.72), (0.6, 0.60)):
            row = []
            for j in range(14):
                b = j / 14 * math.tau
                n_ = noise.noise(Vector((math.cos(b) * 1.1, math.sin(b) * 1.1, h * H * 14 + k * 7)))
                e = q * w * (1 + 0.24 * n_ + 0.10 * noise.noise(Vector((math.cos(b) * 3, math.sin(b) * 3, h * H * 34 + k * 5))))
                lip = 0.010 * noise.noise(Vector((math.cos(b) * 1.3, math.sin(b) * 1.3, k * 3.1))) * (h > 0.8)
                row.append(Vector((x + math.cos(b) * e, y + math.sin(b) * e, h * H + lip)) + lean * h * h + sway * math.sin(h * 2.6))
            P.append(row)
            UV.append([(j / 14, h * H / 0.34) for j in range(14)])
        bm = bmesh.new()
        V = grid(bm, P, UV, wrap=True)
        bm.faces.new(V[-1])
        parts.append(obj("tube", bm, "dive_sponge"))
    return join(parts, "DiveSponge")


def seafan():
    """A sea fan: fine branches in one flat sheet, set across the current."""
    r = random.Random(97)
    bm = bmesh.new()

    def limb(x, z, a, length, rad, left):
        P, UV = [], []
        for i in range(3):
            t = i / 2
            px, pz = x + math.sin(a) * length * t, z + math.cos(a) * length * t
            c = Vector((px, 0.02 * math.sin((px + pz) * 9), pz))      # the same bend for every branch at a fork: each had its own, and the fan came apart at its joints
            q = rad * (1 - 0.35 * t)
            s = Vector((math.cos(a), 0, -math.sin(a)))
            P.append([c + (s * math.cos(j / 3 * math.tau) + Vector((0, 1, 0)) * math.sin(j / 3 * math.tau) * 0.7) * q for j in range(3)])
            UV.append([(j / 3, t) for j in range(3)])
        grid(bm, P, UV, wrap=True)
        if left:
            ex, ez = x + math.sin(a) * length * 0.97, z + math.cos(a) * length * 0.97
            for da in ((-0.42, 0.10, 0.50) if left > 2 else (-0.34, 0.34)):
                limb(ex, ez, a + da + r.uniform(-0.12, 0.12), length * r.uniform(0.74, 0.92), rad * 0.66, left - 1)
    limb(0, -0.04, 0.0, 0.18, 0.020, 5)
    return join([obj("fan", bm, "dive_fan"), rock("foot", 0.11, 12)], "DiveSeaFan")


def export(o):
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=os.path.join(MODELS, o.name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL',
                             bake_space_transform=True, object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP',
                             embed_textures=False, add_leaf_bones=False)
    lo = [min(v.co[k] for v in o.data.vertices) for k in range(3)]
    hi = [max(v.co[k] for v in o.data.vertices) for k in range(3)]
    print("RESULT", o.name, sum(len(p.vertices) - 2 for p in o.data.polygons), "tris", [round(b - a, 2) for a, b in zip(lo, hi)])


def camera_and_lights(res, clear):
    sc = bpy.context.scene
    sc.render.engine = 'CYCLES'
    sc.cycles.device = 'CPU'
    sc.cycles.samples = 24
    sc.cycles.use_denoising = False
    sc.render.film_transparent = clear
    sc.view_settings.view_transform = 'Standard'
    sc.render.resolution_x, sc.render.resolution_y = res
    w = bpy.data.worlds.new("w")
    w.use_nodes = True
    w.node_tree.nodes["Background"].inputs[0].default_value = (0.75, 0.82, 0.88, 1)
    w.node_tree.nodes["Background"].inputs[1].default_value = 0.8
    sc.world = w
    su = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
    su.data.energy, su.data.angle = 2.6, 0.2
    su.rotation_euler = (0.7, 0.25, 0.5)
    sc.collection.objects.link(su)
    c = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
    sc.collection.objects.link(c)
    sc.camera = c
    return c


def look(c, eye, at, lens=50):
    c.location = eye
    c.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat('-Z', 'Y').to_euler()
    c.data.lens = lens


textures()
materials()
ITEMS = [("seaweed", seaweed()), ("pearl", oyster("DivePearl", "dive_shell", "dive_nacre", "dive_pearl", 0.036)),
         ("blackpearl", oyster("DiveBlackPearl", "dive_shell_dark", "dive_nacre_dark", "dive_blackpearl", 0.034)),
         ("aquamarine", aquamarine()), ("seaopal", opal()), ("redcoral", redcoral()), ("sanddollar", sanddollar()),
         ("seaglass", seaglass()), ("oldcoin", coins())]
BUOY = buoy()
for _, o in ITEMS:
    export(o)
export(BUOY)
REEF = [kelp("DiveKelp1", 5), kelp("DiveKelp2", 9), staghorn(), braincoral(), tablecoral(), seagrass(), rubble(), sponge(), seafan()]
for q in REEF:
    export(q)
ROPE = rope()
export(ROPE)
MOORING = mooring()
export(MOORING)
MOORING.hide_render = True
ROPE.hide_render = True
json.dump({"materials": SPECS}, open(os.path.join(ASSETS, "Economy", "Art", "dive_materials.json"), "w"), indent=1)

if ICONS or PREVIEW:
    cam = camera_and_lights((256, 256), True)
    everything = [o for _, o in ITEMS] + [BUOY] + REEF
    if ICONS:
        for name, o in ITEMS:
            for q in everything:
                q.hide_render = q is not o
            vs = [v.co for v in o.data.vertices]
            lo, hi = Vector([min(v[k] for v in vs) for k in range(3)]), Vector([max(v[k] for v in vs) for k in range(3)])
            mid, size = (lo + hi) / 2, (hi - lo).length
            look(cam, mid + Vector((0.55, -1.0, 0.75)).normalized() * size * 2.0, mid, 70)
            bpy.context.scene.render.filepath = os.path.join(ICON_DIR, name + ".png")
            bpy.ops.render.render(write_still=True)
    if PREVIEW:
        for q in everything:
            q.hide_render = False
        for k, (_, o) in enumerate(ITEMS):
            o.location = ((k % 5 - 2) * 0.95, -(k // 5) * 1.0, 0)
        BUOY.location = (2.75, 0.5, 0.3)
        for k, q in enumerate(REEF):
            q.location = ((k - 1.5) * 2.2, 5.0 if k < 2 else 2.4, 0) if k < 5 else ((k - 6.5) * 1.5, 30.0, 0)
        BUOY.scale = (0.7, 0.7, 0.7)
        bm = bmesh.new()
        bmesh.ops.create_grid(bm, x_segments=1, y_segments=1, size=6)
        g = bpy.data.objects.new("sand", bpy.data.meshes.new("sand"))
        bm.to_mesh(g.data)
        m = bpy.data.materials.new("sand")
        m.use_nodes = True
        m.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.55, 0.47, 0.35, 1)
        g.data.materials.append(m)
        bpy.context.scene.collection.objects.link(g)
        bpy.context.scene.render.film_transparent = False
        bpy.context.scene.render.resolution_x, bpy.context.scene.render.resolution_y = 1400, 800
        look(cam, (0.3, -5.0, 3.0), (0.3, -0.3, 0.25), 36)
        bpy.context.scene.render.filepath = PREVIEW
        bpy.ops.render.render(write_still=True)
        g.location = (0, 30, 0)                            # and the small reef life, closer
        REEF[3].location = (1.4, 31.2, 0)
        look(cam, (0.0, 25.6, 1.9), (0.0, 30.2, 0.25), 36)
        bpy.context.scene.render.filepath = PREVIEW[:-4] + "-reef.png"
        bpy.ops.render.render(write_still=True)
