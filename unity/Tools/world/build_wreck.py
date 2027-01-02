"""The Sunken Ship by the sea city (B1524, user: "Add to the sunken ship", "Make it much more interesting"): the Sea Mare,
a wooden sailing ship that broke in two when she went down, and the treasure and salvage that lie in her.

Run (pip bpy 4.2 works):  python3 -I Tools/world/build_wreck.py -- Assets [--icons] [--preview folder]

Writes Assets/World/Art/Models/Town/MerWreck.fbx (the old model's name and place, so the world data stays as it is),
Assets/World/Art/Textures/Town/wreck_*.jpg, the finds in Assets/Economy/Art (Models/Wreck*.fbx, wreck_materials.json) and
Assets/Economy/Art/wreck_finds.json: where each find, lantern light, coral and kelp goes, in the model's own Unity axes.
Economy/Editor/DiveBuild.cs reads that file. Everything is modeled here but the figurehead, which is carved from the ranch's
paint horse (Assets/Ranch/Art/Models/PaintHorse.fbx, credited in THIRD_PARTY_NOTICES.md), and the wood grain (town_wood).
Axes: Blender z up, bow toward +x, port toward -y; z 0 is the sea floor. Unity sees (-x, z, -y).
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
VIEWS = argv[argv.index("--preview") + 2:] if PREVIEW else []            # name some views to render only those
TOWN_TEX = os.path.join(ASSETS, "World", "Art", "Textures", "Town")
ECON = os.path.join(ASSETS, "Economy", "Art")
bpy.ops.wm.read_factory_settings(use_empty=True)
rnd = random.Random(1524)

L, B, DECK, RAIL = 13.5, 3.8, 4.0, 5.1          # half length, half beam, deck and rail height above the keel
HOLD = 1.35                                      # the hold's floor
QUARTER, CABIN_X = 6.55, -7.6                    # the quarterdeck over the captain's cabin, and the cabin's front wall
FORE, FORE_X = 6.35, 8.7                         # the forecastle over the bow store
SINK = 1.22                                      # how deep the keel lies in the sand
TAU = math.tau


# ------------------------------------------------------------------ textures

def pixels(path):
    im = bpy.data.images.load(path)
    n = im.size[0]
    a = np.empty(n * im.size[1] * 4, np.float32)
    im.pixels.foreach_get(a)
    return a.reshape(im.size[1], n, 4)[..., :3]


def field(n, cells, seed, octaves=4):
    """Tiling smooth noise in 0..1."""
    r = np.random.default_rng(seed)
    out, amp = np.zeros((n, n), np.float32), 1.0
    for o in range(octaves):
        c = cells * 2 ** o
        g = r.random((c, c), dtype=np.float32)
        u = np.arange(n) / n * c
        i, f = u.astype(int), (u - u.astype(int)).astype(np.float32)
        f = f * f * (3 - 2 * f)
        k = (i + 1) % c
        a = g[i][:, i] * (1 - f) + g[i][:, k] * f
        b = g[k][:, i] * (1 - f) + g[k][:, k] * f
        out += amp * (a * (1 - f[:, None]) + b * f[:, None])
        amp *= 0.5
    return (out - out.min()) / (out.max() - out.min())


def save(folder, name, rgb, size=None):
    n = rgb.shape[0]
    im = bpy.data.images.new(name, n, n)
    px = np.ones((n, n, 4), np.float32)
    px[..., :3] = np.clip(rgb, 0, 1)
    im.pixels.foreach_set(px.ravel())
    im.filepath_raw = os.path.join(folder, name + ".jpg")
    im.file_format = 'JPEG'
    im.save(quality=88)


def mix(a, b, t):
    return np.asarray(a, np.float32) * (1 - t[..., None]) + np.asarray(b, np.float32) * t[..., None]


def crusted_planks(nor, base, slime, fine):
    """B1984: the hull and decks as the sea leaves them. The planks were clean boards with a green tint: now a brown
    film lies in the grain, gray-pink crust and turf spread in patches with ragged edges, and barnacles and tube worms
    sit in clusters, raised in the normal picture too. wreck_wood_diff stays clean for the loot's planks."""
    n = base.shape[0]
    edge = field(n, 30, 21, 3)
    crust = np.clip((field(n, 5, 22) * 0.72 + edge * 0.28 - 0.53) * 11, 0, 1)
    turf = np.clip((field(n, 6, 23) * 0.68 + edge * 0.32 - 0.57) * 9, 0, 1)
    speck = field(n, 120, 24, 2)
    rgb = mix(base, (0.15, 0.15, 0.10), np.clip(0.10 + (slime - 0.3) * 0.5, 0.04, 0.30))
    rgb = mix(rgb, mix((0.30, 0.25, 0.22), (0.52, 0.45, 0.39), speck), crust * 0.74)
    rgb = mix(rgb, mix((0.10, 0.11, 0.05), (0.29, 0.28, 0.14), np.clip(fine * 0.5 + speck * 0.6, 0, 1)), turf * 0.85)
    high = crust * (0.5 + 0.5 * speck) * 1.5 + turf * speck * 2.4
    r = np.random.default_rng(25)
    near = field(n, 8, 26)
    for _ in range(5200):
        cx, cy = r.random(2) * n
        here = near[int(cy), int(cx)]
        if here < 0.56 + 0.1 * r.random():
            continue
        rad = r.uniform(2.2, 7.0) * (0.45 + 0.8 * here)
        R = int(rad) + 2
        ix, iy = np.arange(int(cx) - R, int(cx) + R + 1), np.arange(int(cy) - R, int(cy) + R + 1)
        d = np.hypot(ix[None, :] - cx, iy[:, None] - cy) / rad
        on = np.clip((1 - d) * rad * 0.8, 0, 1)
        cone = np.where(d < 0.26, 0.30, np.where(d < 0.42, 0.95, 1.18 - 0.55 * d))                # a ring of plates round a dark mouth
        rows, cols = np.ix_(iy % n, ix % n)
        ray = 0.92 + 0.08 * np.cos(np.arctan2(iy[:, None] - cy, ix[None, :] - cx) * 6 + cx)
        tone = np.array((0.70, 0.68, 0.60)) * r.uniform(0.65, 1.0)
        rgb[rows, cols] = mix(rgb[rows, cols], tone * (np.clip(cone, 0.3, 0.95) * ray)[..., None], on * 0.94)
        high[rows, cols] = np.maximum(high[rows, cols], on * cone * rad * 0.7)
    save(TOWN_TEX, "wreck_planks_diff", rgb)
    gx, gy = (np.roll(high, -1, 1) - np.roll(high, 1, 1)) / 2, (np.roll(high, -1, 0) - np.roll(high, 1, 0)) / 2
    v = nor * 2 - 1
    v[..., 0] -= gx * 0.9
    v[..., 1] -= gy * 0.9
    save(TOWN_TEX, "wreck_planks_nor", v / np.linalg.norm(v, axis=-1, keepdims=True) * 0.5 + 0.5)


def textures():
    wood = pixels(os.path.join(TOWN_TEX, "town_wood_diff.jpg"))
    n = wood.shape[0]
    grey = wood.mean(-1, keepdims=True)
    old = (wood * 0.45 + grey * 0.55) * np.array((1.12, 1.07, 0.98), np.float32)       # long under water: the red has gone out of it
    slime, spots, fine = field(n, 4, 1), field(n, 9, 2), field(n, 48, 3, 2)
    base = mix(old, old * 0.66, np.clip((field(n, 4, 4) - 0.35) * 1.3, 0, 1))
    save(TOWN_TEX, "wreck_wood_diff", mix(base, (0.22, 0.25, 0.15), np.clip((slime - 0.50) * 1.4, 0, 0.36)))
    # near the sand: a coat of weed, silt in the grain, and white barnacles
    weed = mix(base * 0.8, mix((0.12, 0.18, 0.07), (0.31, 0.37, 0.15), fine), np.clip((slime - 0.30) * 3.2, 0, 0.88))
    r = np.random.default_rng(6)
    yy, xx = np.mgrid[0:n, 0:n].astype(np.float32)
    shells = np.zeros((n, n), np.float32)
    for _ in range(2600):
        cx, cy = r.random(2) * n
        if spots[int(cy), int(cx)] < 0.50:
            continue
        rad = r.uniform(1.6, 5.0) * (0.7 + 0.6 * spots[int(cy), int(cx)])
        x0, x1, y0, y1 = int(max(0, cx - 14)), int(min(n, cx + 14)), int(max(0, cy - 14)), int(min(n, cy + 14))
        d = np.hypot(xx[y0:y1, x0:x1] - cx, yy[y0:y1, x0:x1] - cy) / rad
        ring = np.clip((1 - d) * 5, 0, 1) * np.where(d < 0.30, 0.30, 0.40 + 0.30 * d) * r.uniform(0.5, 1.0)
        shells[y0:y1, x0:x1] = np.maximum(shells[y0:y1, x0:x1], ring)
    save(TOWN_TEX, "wreck_weed_diff", mix(weed, (0.66, 0.65, 0.56), np.clip(shells, 0, 0.95)))
    crusted_planks(pixels(os.path.join(TOWN_TEX, "town_wood_nor.jpg")), base, slime, fine)
    n = 512
    f, g = field(n, 5, 11), field(n, 60, 12, 2)
    weave = 0.93 + 0.07 * np.sin(np.arange(n) / n * TAU * 96)[None, :] * np.sin(np.arange(n) / n * TAU * 96)[:, None]
    save(TOWN_TEX, "wreck_canvas_diff", mix((0.62, 0.58, 0.47), (0.27, 0.31, 0.19), np.clip((f - 0.35) * 1.7, 0, 0.9)) * (weave * (0.86 + 0.2 * g))[..., None])
    save(TOWN_TEX, "wreck_rust_diff", mix((0.12, 0.10, 0.09), (0.44, 0.23, 0.11), np.clip(f * 0.7 + g * 0.35 - 0.1, 0, 1)))
    # the captain's chart: an old sheet with a coast, rhumb lines and a red cross
    u, v = np.meshgrid(np.arange(n) / n, np.arange(n) / n)
    sheet = mix((0.80, 0.70, 0.48), (0.55, 0.42, 0.24), np.clip(f * 0.8 + np.maximum(abs(u - 0.5), abs(v - 0.5)) ** 4 * 9 - 0.2, 0, 1))
    land = field(n, 3, 15)
    sheet = mix(sheet, (0.33, 0.24, 0.13), np.clip(1 - abs(land - 0.52) * 90, 0, 0.9))
    for a in range(8):
        d = abs((u - 0.62) * math.sin(a * math.pi / 8) - (v - 0.44) * math.cos(a * math.pi / 8))
        sheet = mix(sheet, (0.42, 0.32, 0.20), np.clip(1 - d * n * 0.7, 0, 0.55))
    x, y = u - 0.32, v - 0.62
    cross = (np.minimum(abs(x - y), abs(x + y)) < 0.009) & (np.maximum(abs(x), abs(y)) < 0.045)
    sheet[cross] = (0.60, 0.08, 0.05)
    save(TOWN_TEX, "wreck_chart_diff", sheet * 0.50)                          # a lantern hangs right over it
    # blue and white china, and a bolt of figured silk
    n = 256
    u, v = np.meshgrid((np.arange(n) + 0.5) / n * 2 - 1, (np.arange(n) + 0.5) / n * 2 - 1)
    r, th = np.hypot(u, v), np.arctan2(v, u)
    band = np.clip(1 - abs(r - 0.80) * 34, 0, 1) + np.clip(1 - abs(r - 0.93) * 40, 0, 1)
    petals = np.clip((0.34 * abs(np.cos(3 * th)) ** 0.6 - r) * 14, 0, 1) * (0.5 + 0.5 * np.clip((r - 0.08) * 20, 0, 1))
    scroll = np.clip(1 - abs(r - 0.61 - 0.06 * np.sin(12 * th)) * 30, 0, 1)
    save(os.path.join(ECON, "Textures"), "wreck_china_diff", mix((0.90, 0.91, 0.88), (0.10, 0.20, 0.50), np.clip(band + petals + scroll, 0, 0.92)))
    d = np.clip((np.sin(u * TAU * 2) * np.sin(v * TAU * 2) - 0.35) * 6, 0, 1)
    save(os.path.join(ECON, "Textures"), "wreck_silk_diff", mix((0.45, 0.05, 0.12), (0.80, 0.58, 0.26), d) * (0.86 + 0.14 * np.sin(v * TAU * 6))[..., None])


# ------------------------------------------------------------------ materials

MATS, LOOT_SPECS = {}, []


def material(name, base="", color=(1, 1, 1), smooth=0.1, metal=0.0, emit=0.0):
    """base: a path under Assets. The ship's names are matched by WorldTown.Specs, the finds' by wreck_materials.json."""
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Roughness"].default_value, b.inputs["Metallic"].default_value = 1 - smooth, metal
    b.inputs["Base Color"].default_value = (*color, 1)
    if emit:
        b.inputs["Emission Color"].default_value, b.inputs["Emission Strength"].default_value = (*color, 1), emit
    if base:
        t = m.node_tree.nodes.new("ShaderNodeTexImage")
        t.image = bpy.data.images.load(os.path.join(ASSETS, base))
        x = m.node_tree.nodes.new("ShaderNodeMix")
        x.data_type, x.blend_type = 'RGBA', 'MULTIPLY'
        x.inputs[0].default_value, x.inputs[7].default_value = 1, (*color, 1)
        m.node_tree.links.new(t.outputs[0], x.inputs[6])
        m.node_tree.links.new(x.outputs[2], b.inputs["Base Color"])
    # the back of a face is see-through here as it is in the game, so a face turned the wrong way shows in the preview
    nt = m.node_tree
    out = next(n for n in nt.nodes if n.type == 'OUTPUT_MATERIAL')
    mix_, clear, geo = nt.nodes.new("ShaderNodeMixShader"), nt.nodes.new("ShaderNodeBsdfTransparent"), nt.nodes.new("ShaderNodeNewGeometry")
    nt.links.new(geo.outputs["Backfacing"], mix_.inputs[0])
    nt.links.new(b.outputs[0], mix_.inputs[1])
    nt.links.new(clear.outputs[0], mix_.inputs[2])
    nt.links.new(mix_.outputs[0], out.inputs["Surface"])
    MATS[name] = m


def loot_material(name, base="", normal="", color=(1, 1, 1), smooth=0.2, metal=0.0, emit=0.0, cull="back"):
    material(name, base, color, smooth, metal, emit)
    LOOT_SPECS.append(dict(name=name, base=base, normal=normal, color=list(color), smoothness=smooth, metallic=metal, cull=cull, alphaClip=0.0, emission=emit))


def materials():
    t = "World/Art/Textures/Town/"
    material("w_wood", t + "wreck_wood_diff.jpg")
    material("w_weed", t + "wreck_weed_diff.jpg")
    material("w_dark", t + "wreck_wood_diff.jpg", (0.62, 0.59, 0.57))
    material("w_canvas", t + "wreck_canvas_diff.jpg", smooth=0.03)
    material("w_rust", t + "wreck_rust_diff.jpg", smooth=0.25, metal=0.3)
    material("w_chart", t + "wreck_chart_diff.jpg", smooth=0.05)
    material("w_carved", t + "wreck_wood_diff.jpg", (1.0, 0.88, 0.62), smooth=0.2)
    material("w_gilt", "", (0.62, 0.46, 0.17), 0.45, 0.6)
    material("t_rope", "", (0.62, 0.54, 0.40), 0.05)
    material("m_glow", "", (0.55, 1, 0.92), 0.6, 0, 2.2)
    e = "Economy/Art/Textures/"
    wood, grain = t + "wreck_wood_diff.jpg", t + "town_wood_nor.jpg"
    loot_material("wreck_chest", wood, grain, (0.80, 0.62, 0.48), 0.2)
    loot_material("wreck_plank", wood, grain, smooth=0.1)
    loot_material("wreck_iron", t + "wreck_rust_diff.jpg", "", (0.8, 0.8, 0.8), 0.35, 0.4)
    loot_material("wreck_gold", e + "dive_gold_diff.jpg", e + "dive_gold_nor.jpg", smooth=0.6, metal=0.8)
    loot_material("wreck_brass", "", "", (0.72, 0.52, 0.22), 0.62, 0.8)
    loot_material("wreck_ruby", "", "", (0.42, 0.012, 0.035), 0.95, 0.15, 0.06)
    loot_material("wreck_emerald", "", "", (0.012, 0.27, 0.11), 0.95, 0.15, 0.06)
    loot_material("wreck_sapphire", "", "", (0.02, 0.07, 0.36), 0.95, 0.15, 0.06)
    loot_material("wreck_diamond", "", "", (0.50, 0.58, 0.62), 0.97, 0.25, 0.04)
    loot_material("wreck_china", e + "wreck_china_diff.jpg", "", smooth=0.8)
    loot_material("wreck_silk", e + "wreck_silk_diff.jpg", "", smooth=0.45)
    loot_material("wreck_leather", "", "", (0.26, 0.12, 0.06), 0.3)
    loot_material("wreck_paper", "", "", (0.80, 0.72, 0.54), 0.05)


# ------------------------------------------------------------------ mesh building

# The boards of town_wood_diff, as v ranges: every plank shows one whole board, never a seam across it.
ROWS = [(1 - b / 512 + 0.006, 1 - a / 512 - 0.006) for a, b in ((0, 70), (70, 128), (128, 190), (190, 241), (241, 295), (295, 356), (356, 407), (407, 460), (460, 512))]


class Part:
    """Collects faces with texture places and materials; M moves the whole part when it is finished."""

    def __init__(self, name):
        self.name, self.bm, self.mats = name, bmesh.new(), []
        self.uv = self.bm.loops.layers.uv.new("UVMap")
        self.M = Matrix()
        self.sure = set()                                   # faces whose front side is already right

    def face(self, pts, uvs, mat, smooth=False, out=None, keep=False):
        """out: a point this face looks away from. keep: the corners are already in order. Single faces with corners of
        their own need one of them: recalc_face_normals can only guess at those, and the game draws one side only."""
        if mat not in self.mats:
            self.mats.append(mat)
        try:
            f = self.bm.faces.new([p if isinstance(p, bmesh.types.BMVert) else self.bm.verts.new(p) for p in pts])
        except ValueError:
            return
        f.material_index, f.smooth = self.mats.index(mat), smooth
        for l, t in zip(f.loops, uvs):
            l[self.uv].uv = t
        if out is not None:
            f.normal_update()
            if f.normal.dot(f.calc_center_median() - Vector(out)) < 0:
                f.normal_flip()
        if keep or out is not None:
            self.sure.add(f)

    def slab(self, stations, mat, scale=2.2):
        """A board through stations of four corners (outer low, outer high, inner high, inner low), shut at both ends."""
        row = rnd.choice(ROWS)
        u, last = rnd.random() * 3, None
        S = [[Vector(c) for c in s] for s in stations]
        thin = (row[0], row[0] + 0.012)
        for a, b in zip(S, S[1:]):
            mid = sum(a + b, Vector()) / 8
            w = u + ((b[0] + b[2] - a[0] - a[2]) / 2).length / scale
            for i in range(4):
                j = (i + 1) % 4
                v = row if i in (0, 2) else thin
                self.face((a[i], b[i], b[j], a[j]), ((u, v[0]), (w, v[0]), (w, v[1]), (u, v[1])), mat, out=mid)
            u = w
        for s, flip, mid in ((S[0], False, S[1]), (S[-1], True, S[-2])):
            q = [(0, row[0]), (0, row[0] + 0.03), (0.03, row[0] + 0.03), (0.03, row[0])]
            self.face(s[::-1] if flip else s, q, mat, out=sum(mid, Vector()) / 4)

    def beam(self, a, b, w, t=None, mat="w_wood", up=(0, 0, 1)):
        a, b = Vector(a), Vector(b)
        d = (b - a).normalized()
        s = d.cross(Vector(up))
        if s.length < 1e-3:
            s = d.cross(Vector((1, 0, 0)))
        s = s.normalized() * w / 2
        h = s.cross(d).normalized() * (t or w) / 2
        self.slab([[p - s + h, p + s + h, p + s - h, p - s - h] for p in (a, b)], mat)

    def box(self, c, s, mat="w_wood", yaw=0.0, tilt=(0, 0)):
        R = Matrix.Rotation(yaw, 3, 'Z') @ Matrix.Rotation(tilt[0], 3, 'X') @ Matrix.Rotation(tilt[1], 3, 'Y')
        c = Vector(c)
        x = R @ Vector((s[0] / 2, 0, 0))
        self.beam(c - x, c + x, s[1], s[2], mat, up=R @ Vector((0, 0, 1)))

    def tube(self, pts, radii, mat, sides=10, caps=True, smooth=True, vscale=1.5):
        """A round bar along pts."""
        pts = [Vector(p) for p in pts]
        rings, u, us = [], 0.0, []
        s = None
        for i, p in enumerate(pts):
            d = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
            s = (d.orthogonal() if s is None else s - d * s.dot(d)).normalized()
            t = d.cross(s)
            r = radii[i] if isinstance(radii, (list, tuple)) else radii
            rings.append([self.bm.verts.new(p + (s * math.cos(k * TAU / sides) + t * math.sin(k * TAU / sides)) * r) for k in range(sides)])
            u += (p - pts[i - 1]).length if i else 0
            us.append(u / vscale)
        row = rnd.choice(ROWS)
        for i in range(len(rings) - 1):
            for k in range(sides):
                j = (k + 1) % sides
                v0, v1 = (row[0] + (row[1] - row[0]) * abs(1 - 2 * q / sides) for q in (k, k + 1))
                self.face((rings[i][k], rings[i][j], rings[i + 1][j], rings[i + 1][k]), ((us[i], v0), (us[i], v1), (us[i + 1], v1), (us[i + 1], v0)), mat, smooth)
        if caps:
            for R in (rings[0], rings[-1]):
                self.face(R, [(0.5 + 0.05 * math.cos(k * TAU / sides), row[0] + 0.05 + 0.04 * math.sin(k * TAU / sides)) for k in range(sides)], mat)

    def lathe(self, at, prof, mat, sides=16, axis=(0, 0, 1), face_uv=False, smooth=True, tile=1.0):
        """A turned shape: prof is (height, radius) along axis from at."""
        q = Vector((0, 0, 1)).rotation_difference(Vector(axis).normalized())
        at = Vector(at)
        big = max(r for _, r in prof)
        rings = [[self.bm.verts.new(at + q @ Vector((math.cos(k * TAU / sides) * max(r, 1e-3), math.sin(k * TAU / sides) * max(r, 1e-3), h))) for k in range(sides)] for h, r in prof]

        def uvat(i, k):
            h, r = prof[i]
            if face_uv:
                return 0.5 + 0.49 * r / big * math.cos(k * TAU / sides), 0.5 + 0.49 * r / big * math.sin(k * TAU / sides)
            return h * 0.6 * tile, k / sides * 2 * math.pi * big * 0.5 * tile
        for i in range(len(prof) - 1):
            for k in range(sides):
                j = (k + 1) % sides
                self.face((rings[i][k], rings[i][j], rings[i + 1][j], rings[i + 1][k]), (uvat(i, k), uvat(i, k + 1), uvat(i + 1, k + 1), uvat(i + 1, k)), mat, smooth)

    def finish(self):
        bmesh.ops.recalc_face_normals(self.bm, faces=[f for f in self.bm.faces if f not in self.sure])
        self.bm.transform(self.M)
        me = bpy.data.meshes.new(self.name)
        self.bm.to_mesh(me)
        self.bm.free()
        for m in self.mats:
            me.materials.append(MATS[m])
        o = bpy.data.objects.new(self.name, me)
        bpy.context.scene.collection.objects.link(o)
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


# ------------------------------------------------------------------ the hull's shape

def plan(x):
    u = max(-1.0, min(1.0, x / L))
    return max(0.012, 1 - u ** 3.0) ** 0.72 if u > 0 else 1 - 0.34 * (-u) ** 2.6


def keel(x):
    u = x / L
    return 2.3 * max(0.0, (u - 0.66) / 0.34) ** 2 + 1.7 * max(0.0, (-u - 0.72) / 0.28) ** 1.6


def rail(x):
    u = x / L
    return RAIL + 0.55 * max(0.0, u) ** 2 + 0.25 * max(0.0, -u) ** 2


def width(x, z):
    """Half the hull's width at height z."""
    t = max(0.0, min(1.0, (z - keel(x)) / (RAIL - keel(x))))
    u = max(0.0, x / L)
    s = (1 - (1 - t) ** 2.6) ** (0.52 + 0.75 * u ** 3)
    s *= 1 - 0.07 * max(0.0, (t - 0.72) / 0.28) ** 1.4
    if z > RAIL:
        s *= 1 - 0.035 * (z - RAIL)
    return B * plan(x) * s + 0.03


def skin(x, z, side, out=0.0):
    return Vector((x, side * (width(x, z) + out), z))


weedy = __import__("random").Random(77)                  # its own dice, so the ship itself does not change


def strand(p, top, side, length):
    """A ribbon of weed hanging down the ship's side, seen from both sides."""
    w, sway, u = weedy.uniform(0.025, 0.055), weedy.uniform(-0.10, 0.10), weedy.random()
    rows = []
    for k in range(7):
        t = k / 6
        c = top + Vector((sway * t * t + 0.02 * math.sin(t * 5 + u * 6), side * 0.02 * math.sin(t * 4 + u * 9), -length * t))
        h = w * (0.55 + 0.6 * math.sin(math.pi * min(1, t * 1.1 + 0.08))) * (1 - 0.94 * t ** 3) * (1 + 0.16 * math.sin(t * 17 + u * 30))     # a frond: narrow where it grows, frilled, drawn to a point (flat strips with cut ends looked like tape, B1984)
        q = 0.9 * math.sin(t * 5 + u * 20)                      # and it turns as it hangs
        rows.append((c - Vector((h * math.cos(q), h * 0.5 * math.sin(q), 0)), c + Vector((h * math.cos(q), h * 0.5 * math.sin(q), 0)), t))
    for (a, b, s), (c, d, t) in zip(rows, rows[1:]):
        mid = (a + b + c + d) / 4
        for look in (-1, 1):
            q, uv = [a, b, d, c], [(u, s * 0.4), (u + 0.08, s * 0.4), (u + 0.08, t * 0.4), (u, t * 0.4)]
            p.face(q if look > 0 else q[::-1], uv if look > 0 else uv[::-1], "w_weed", True, out=mid - Vector((0, look * side, 0)))


def hull(p, x0, x1, broken_at, holes):
    """Planks and ribs from x0 to x1. broken_at: the end that was torn off; holes: (side, x, z, half length, half height)."""
    step = 0.75
    n = int(round((x1 - x0) / step))
    xs = [x0 + (x1 - x0) * i / n for i in range(n + 1)]
    strakes = 15

    def lost(x, z, side):
        for s, hx, hz, a, b in holes:
            if s == side and ((x - hx) / a) ** 2 + ((z - hz) / b) ** 2 < 1 + 0.35 * noise.noise(Vector((x * 1.3, z * 1.7, side))):
                return True
        if abs(x - broken_at) < 2.3 and noise.noise(Vector((z * 1.9, side * 7.0, 3.0))) * 1.6 + 1.0 > abs(x - broken_at) / 0.95:
            return True
        return False

    for side in (-1, 1):
        for k in range(strakes):
            t0, t1 = (k / strakes) ** 1.12, ((k + 1) / strakes) ** 1.12
            i = 0
            while i < n:
                m = min(n, i + rnd.randint(4, 7))
                run, off = [], rnd.uniform(-0.012, 0.018)
                gone = rnd.random() < 0.035 and k > 2

                def flush():
                    if len(run) > 1:
                        low = k < 4 + 2 * noise.noise(Vector((xs[i] * 0.4, side, 0)))
                        p.slab(run, "w_weed" if low or rnd.random() < 0.06 else rnd.choice(("w_wood", "w_wood", "w_dark")))
                    run.clear()
                for q in range(i, m + 1):
                    x = xs[q] + (0.006 if q == i else -0.006 if q == m else 0)
                    lo, hi = keel(x), rail(x)
                    z0, z1 = lo + (hi - lo) * t0 + 0.008, lo + (hi - lo) * t1 - 0.008
                    if gone or lost(x, (z0 + z1) / 2, side):
                        flush()
                        continue
                    run.append([skin(x, z0, side, off), skin(x, z1, side, off), skin(x, z1, side, off - 0.075), skin(x, z0, side, off - 0.075)])
                flush()
                i = m
        # the raised sides of the quarterdeck and the forecastle
        for a, b, top in ((-L, CABIN_X, QUARTER + 0.95), (FORE_X, L, FORE + 0.75)):
            if a < x0 - 0.1 or b > x1 + 0.1:
                continue
            m = max(3, int((b - a) / 0.8))
            rows = 7
            for k in range(rows):
                if k and rnd.random() < 0.03:
                    continue
                st = []
                for q in range(m + 1):
                    x = a + (b - a) * q / m
                    z0, z1 = (rail(x) + (top - rail(x)) * (k + e) / rows for e in (0, 1))
                    st.append([skin(x, z0 + 0.007, side), skin(x, z1 - 0.007, side), skin(x, z1 - 0.007, side, -0.07), skin(x, z0 + 0.007, side, -0.07)])
                p.slab(st, rnd.choice(("w_wood", "w_dark")))
            for q in range(m):
                x, y = a + (b - a) * q / m, a + (b - a) * (q + 1) / m
                p.beam(skin(x, top + 0.04, side, -0.03), skin(y, top + 0.04, side, -0.03), 0.24, 0.09, "w_dark")
        # wales (the thick bands along the side) and the cap rail
        for z_of, w, th, mat in ((lambda x: 3.45 + 0.05 * abs(x / L), 0.20, 0.12, "w_dark"), (lambda x: DECK - 0.02, 0.15, 0.09, "w_gilt"), (lambda x: rail(x) + 0.05, 0.28, 0.10, "w_dark")):
            for a, b in zip(xs, xs[1:]):
                if lost(a, z_of(a), side) or lost(b, z_of(b), side):
                    continue
                if mat == "w_gilt":
                    p.beam(skin(a, z_of(a), side, 0.05), skin(b, z_of(b), side, 0.05), 0.06, 0.08, mat)
                else:
                    p.beam(skin(a, z_of(a), side, 0.0), skin(b, z_of(b), side, 0.0), w, th, mat)
        # ribs: they stand past the torn planks like bones
        x = x0 + 0.5
        while x < x1 - 0.2:
            top = rail(x) - 0.1
            if abs(x - broken_at) < 1.6:
                top = rnd.uniform(2.2, 4.6)
            zs = [keel(x) + 0.02 + (top - keel(x) - 0.02) * (i / 7) ** 1.5 for i in range(8)]
            pts = [skin(x, z, side, -0.17) for z in zs]
            for a, b in zip(pts, pts[1:]):
                mid = (a + b) / 2
                if any(s == side and ((x - hx) / a_) ** 2 + ((mid.z - hz) / b_) ** 2 < 0.9 for s, hx, hz, a_, b_ in holes):
                    continue
                p.beam(a, b, 0.17, 0.16, "w_dark", up=(1, 0, 0))
            x += 1.2
        # weed hangs in curtains from the wale and the cap rail
        for z_of, long in ((lambda x: 3.35 + 0.05 * abs(x / L), 0.9), (lambda x: rail(x) + 0.02, 0.6)):
            for i in range(int((x1 - x0) / 0.11)):
                x = x0 + 0.1 + i * 0.11 + weedy.uniform(-0.05, 0.05)
                thick = noise.noise(Vector((x * 0.7, side * 5.0, long * 9)))
                if x > x1 - 0.1 or thick < -0.08 or lost(x, z_of(x), side):
                    continue
                strand(p, skin(x, z_of(x), side, 0.075), side, long * weedy.uniform(0.35, 1.0) * (0.9 + thick))
    for a, b in zip(xs, xs[1:]):                          # the keel
        p.beam((a, 0, keel(a)), (b, 0, keel(b)), 0.34, 0.36, "w_weed")


def deck(p, x0, x1, z, holes=(), torn=None, under=True, inset=0.10, mat=("w_wood", "w_wood", "w_dark")):
    """Planks along the ship, cut to the hull's shape, with beams under them. holes: (x0, x1, y0, y1)."""
    pw = 0.27
    n = int(2 * B / pw) + 1
    for k in range(n):
        y = -B + (k + 0.5) * pw
        end = x1
        start = x0
        if torn == "bow":
            end = x1 - 1.4 * abs(noise.noise(Vector((k * 0.9, z, 1.0)))) - rnd.uniform(0, 0.35)
        if torn == "stern":
            start = x0 + 1.4 * abs(noise.noise(Vector((k * 0.9, z, 2.0)))) + rnd.uniform(0, 0.35)
        cuts = []
        x = start
        while x < end - 0.05:                             # walk along the board and keep what lies inside the hull
            nx = min(end, x + 0.25)
            m = (x + nx) / 2
            ok = abs(y) + pw / 2 < width(m, z) - inset + 0.12
            ok = ok and not any(a < m < b and c < y < d for a, b, c, d in holes)
            if ok and cuts and abs(cuts[-1][1] - x) < 1e-6 and cuts[-1][1] - cuts[-1][0] < cuts[-1][2]:
                cuts[-1][1] = nx
            elif ok:
                cuts.append([x, nx, rnd.uniform(2.4, 4.4)])
            x = nx
        for a, b, _ in cuts:
            dz = rnd.uniform(-0.008, 0.008)
            p.beam((a + 0.004, y, z - 0.03 + dz), (b - 0.004, y, z - 0.03 + dz), pw - 0.014, 0.06, rnd.choice(mat))
    if not under:
        return
    x = x0 + 0.45
    while x < x1 - 0.3:
        w = width(x, z - 0.16) - 0.12
        spans = [(-w, w)]
        for a, b, c, d in holes:
            if a - 0.1 < x < b + 0.1:
                spans = [(-w, c), (d, w)]
        for a, b in spans:
            if b - a > 0.2:
                p.beam((x, a, z - 0.16), (x, b, z - 0.16), 0.17, 0.2, "w_dark")
        x += 1.2


# ------------------------------------------------------------------ fittings

def barrel(p, at, yaw=0.0, lying=False, s=1.0):
    ax = Vector((math.cos(yaw), math.sin(yaw), 0.04)) if lying else Vector((0.03 * math.cos(yaw), 0.03 * math.sin(yaw), 1))
    at = Vector(at) + (Vector((0, 0, 0.33 * s)) - ax.normalized() * 0.45 * s if lying else Vector())
    prof = [(0.03, 0.0), (0.03, 0.24), (0.0, 0.25), (0.0, 0.27), (0.22, 0.32), (0.45, 0.335), (0.68, 0.32), (0.90, 0.27), (0.90, 0.25), (0.87, 0.24), (0.87, 0.0)]
    p.lathe(at, [(h * s, r * s) for h, r in prof], "w_wood", 12, ax)
    for h, r in ((0.07, 0.287), (0.25, 0.328), (0.65, 0.328), (0.83, 0.287)):
        p.lathe(at, [((h - 0.025) * s, r * s), ((h - 0.025) * s, (r + 0.012) * s), ((h + 0.025) * s, (r + 0.012) * s), ((h + 0.025) * s, r * s)], "w_rust", 12, ax)


def crate(p, at, s, yaw=0.0, tilt=(0, 0)):
    x, y, z = s
    R = Matrix.Translation(Vector(at) + Vector((0, 0, z / 2))) @ Matrix.Rotation(yaw, 4, 'Z') @ Matrix.Rotation(tilt[0], 4, 'X') @ Matrix.Rotation(tilt[1], 4, 'Y')

    def b(a, c, w, t, up, mat="w_wood"):
        p.beam(R @ Vector(a), R @ Vector(c), w, t, mat, up=R.to_3x3() @ Vector(up))
    p.beam(R @ Vector((-x / 2 + 0.03, 0, 0)), R @ Vector((x / 2 - 0.03, 0, 0)), y - 0.06, z - 0.06, "w_dark", up=R.to_3x3() @ Vector((0, 0, 1)))
    n = max(2, round(z / 0.17))
    for k in range(n):
        zz = -z / 2 + (k + 0.5) * z / n
        for sy in (-1, 1):
            b((-x / 2, sy * y / 2, zz), (x / 2, sy * y / 2, zz), 0.035, z / n - 0.012, (0, 0, 1))
        for sx in (-1, 1):
            b((sx * x / 2, -y / 2, zz), (sx * x / 2, y / 2, zz), 0.035, z / n - 0.012, (0, 0, 1))
    for sx in (-1, 1):
        for sy in (-1, 1):
            b((sx * (x / 2 + 0.01), sy * (y / 2 + 0.01), -z / 2), (sx * (x / 2 + 0.01), sy * (y / 2 + 0.01), z / 2 + 0.02), 0.07, 0.07, (1, 0, 0), "w_dark")
    n = max(2, round(y / 0.17))
    for k in range(n):
        yy = -y / 2 + (k + 0.5) * y / n
        b((-x / 2, yy, z / 2), (x / 2, yy, z / 2), y / n - 0.012, 0.035, (0, 0, 1))


def cannon(p, at, yaw, tilt=0.0, carriage=True):
    R = Matrix.Translation(Vector(at)) @ Matrix.Rotation(yaw, 4, 'Z') @ Matrix.Rotation(tilt, 4, 'X')
    d = (R.to_3x3() @ Vector((1, 0, 0.03))).normalized()
    prof = [(-0.86, 0.0), (-0.86, 0.045), (-0.80, 0.06), (-0.76, 0.04), (-0.74, 0.13), (-0.70, 0.165), (-0.64, 0.17), (-0.60, 0.155), (-0.2, 0.145), (-0.17, 0.158), (-0.12, 0.158),
            (-0.09, 0.138), (0.35, 0.120), (0.62, 0.108), (0.70, 0.125), (0.76, 0.130), (0.80, 0.115), (0.80, 0.062), (0.45, 0.058), (0.45, 0.0)]
    h = 0.46 if carriage else 0.17
    p.lathe(R @ Vector((0, 0, h)), prof, "w_rust", 16, d)
    p.tube([R @ Vector((0.02, -0.24, h - 0.02)), R @ Vector((0.02, 0.24, h - 0.02))], 0.045, "w_rust", 8)
    if not carriage:
        return
    for s in (-1, 1):
        for x0, x1, z0, z1 in ((-0.62, 0.26, 0.12, 0.30), (-0.35, 0.26, 0.30, 0.42)):
            p.beam(R @ Vector((x0, s * 0.19, (z0 + z1) / 2)), R @ Vector((x1, s * 0.19, (z0 + z1) / 2)), 0.08, z1 - z0, "w_dark")
        for x in (-0.48, 0.12):
            p.lathe(R @ Vector((x, s * 0.24, 0.10)), [(0, 0), (0, 0.10), (0.07, 0.10), (0.07, 0)], "w_dark", 12, R.to_3x3() @ Vector((0, s, 0)))
    for x in (-0.48, 0.12):
        p.beam(R @ Vector((x, -0.24, 0.10)), R @ Vector((x, 0.24, 0.10)), 0.08, 0.08, "w_dark")


def wheel(p, at, yaw):
    """The ship's wheel on its stand."""
    R = Matrix.Translation(Vector(at)) @ Matrix.Rotation(yaw, 4, 'Z')
    hub = Vector((0, 0, 1.12))
    for r, w in ((0.42, 0.045), (0.30, 0.02)):
        pts = [R @ (hub + Vector((0, math.cos(a * TAU / 24) * r, math.sin(a * TAU / 24) * r))) for a in range(25)]
        p.tube(pts, w * 0.75, "w_dark", 8, caps=False)
    p.lathe(R @ (hub + Vector((-0.09, 0, 0))), [(0, 0), (0, 0.07), (0.04, 0.09), (0.14, 0.09), (0.18, 0.07), (0.18, 0)], "w_gilt", 14, R.to_3x3() @ Vector((1, 0, 0)))
    for k in range(8):
        a = k * TAU / 8 + 0.2
        d = Vector((0, math.cos(a), math.sin(a)))
        if k != 5:                                        # one spoke has gone
            p.tube([R @ (hub + d * r) for r in (0.06, 0.2, 0.36, 0.44, 0.50, 0.60, 0.64)], [0.022, 0.030, 0.020, 0.030, 0.017, 0.028, 0.010], "w_wood", 8)
    p.tube([R @ (hub + Vector((-0.55, 0, 0))), R @ (hub + Vector((0.05, 0, 0)))], 0.05, "w_dark", 10)
    p.lathe(R @ (hub + Vector((-0.48, 0, 0))), [(0, 0), (0, 0.13), (0.30, 0.13), (0.30, 0)], "w_wood", 14, R.to_3x3() @ Vector((1, 0, 0)))
    for x in (-0.52, -0.14):
        for s in (-1, 1):
            p.beam(R @ Vector((x, s * 0.26, 0)), R @ (hub + Vector((x, s * 0.03, 0.03))), 0.10, 0.08, "w_dark", up=(1, 0, 0))


LIGHTS = []


def lantern(p, at, hook=True, light=False, s=1.0):
    """A ship's lantern; glowing sea life has moved into the glass."""
    x, y, z = at
    p.lathe((x, y, z), [(0, 0), (0, 0.11 * s), (0.03 * s, 0.12 * s), (0.05 * s, 0.09 * s)], "w_rust", 8)
    p.lathe((x, y, z + 0.05 * s), [(0, 0), (0, 0.07 * s), (0.10 * s, 0.085 * s), (0.20 * s, 0.07 * s), (0.20 * s, 0)], "m_glow", 10)
    p.lathe((x, y, z + 0.25 * s), [(0, 0.12 * s), (0.02 * s, 0.12 * s), (0.10 * s, 0.05 * s), (0.14 * s, 0.03 * s), (0.14 * s, 0)], "w_rust", 8)
    for k in range(4):
        a = k * TAU / 4 + 0.4
        p.tube([(x + math.cos(a) * 0.10 * s, y + math.sin(a) * 0.10 * s, z + 0.03 * s), (x + math.cos(a) * 0.10 * s, y + math.sin(a) * 0.10 * s, z + 0.27 * s)], 0.007 * s, "w_rust", 5)
    if hook:
        p.tube([(x, y, z + 0.38 * s), (x, y, z + 0.38 * s + hook)], 0.008, "w_rust", 5)
    if light:
        LIGHTS.append((p, (x, y, z + 0.1), light))


def rope(p, a, b, sag=0.0, r=0.016):
    a, b = Vector(a), Vector(b)
    n = 8 if sag else 1
    p.tube([a.lerp(b, i / n) - Vector((0, 0, sag * 4 * (i / n) * (1 - i / n))) for i in range(n + 1)], r, "t_rope", 5, caps=False)


def coil(p, at, r=0.26, turns=4):
    x, y, z = at
    n = turns * 14
    p.tube([(x + math.cos(i * TAU / 14) * (r - 0.012 * (i // 14)), y + math.sin(i * TAU / 14) * (r - 0.012 * (i // 14)), z + 0.03 + 0.045 * i / 14) for i in range(n + 1)], 0.026, "t_rope", 6)


def shrouds(p, top, feet):
    """Rope ladders from a mast down to the rail; some rungs have rotted away."""
    for f in feet:
        rope(p, f, top, r=0.02)
    for k in range(1, 15):
        t = 1 - (1 - k / 17) ** 1.0
        row = [Vector(f).lerp(Vector(top), t) for f in feet]
        for a, b in zip(row, row[1:]):
            if rnd.random() < 0.72:
                rope(p, a, b, r=0.010)


def sail(p, a, b, drop, belly, seed, d=(1, 0, 0)):
    """A torn sail under a yard from a to b: d is where the water pushes it. Both sides are modeled."""
    a, b, d = Vector(a), Vector(b), Vector(d)
    nu, nv = 26, 20
    P = {}
    for i in range(nu + 1):
        u = i / nu
        cut = drop * (0.55 + 0.45 * noise.noise(Vector((u * 3.1, seed, 0))) + 0.22 * noise.noise(Vector((u * 11, seed, 4))))
        for j in range(nv + 1):
            v = j / nv
            q = a.lerp(b, u) - Vector((0, 0, max(0.35, cut) * v)) + d * belly * (math.sin(math.pi * min(1, v * 0.8)) * math.sin(math.pi * u) + 0.09 * math.sin(u * 23 + seed) * v)
            P[i, j] = q + (b - a) * 0.05 * (0.5 - u) * v
    for side in (0, 1):
        o = d * 0.006 * (1 if side else -1)
        V = {k: p.bm.verts.new(q + o) for k, q in P.items()}
        for i in range(nu):
            for j in range(nv):
                c = Vector(((i + 0.5) / nu * 5, (j + 0.5) / nv * 4, seed * 3.0))
                if j > 1 and noise.noise(c) > 0.30 - 0.12 * j / nv:              # holes, more toward the foot
                    continue
                k = ((i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1))
                p.face([V[q] for q in (k if side else k[::-1])], [(q[0] / nu * 1.6, q[1] / nv * 1.2) for q in (k if side else k[::-1])], "w_canvas", True, out=V[k[0]].co - o * 100)


def window(p, c, w, h, right, light="m_glow"):
    """A leaded cabin window in a frame, some panes gone. right: the direction of its width."""
    c, right, up = Vector(c), Vector(right).normalized(), Vector((0, 0, 1))
    n = right.cross(up)
    for s in (-1, 1):
        p.beam(c + right * s * w / 2 - up * h / 2, c + right * s * w / 2 + up * h / 2, 0.09, 0.12, "w_gilt", up=n)
        p.beam(c - right * w / 2 + up * s * h / 2, c + right * w / 2 + up * s * h / 2, 0.12, 0.09, "w_gilt")
    for k in range(1, 3):
        p.beam(c + right * (k / 3 - 0.5) * w - up * h / 2, c + right * (k / 3 - 0.5) * w + up * h / 2, 0.03, 0.04, "w_dark", up=n)
    for k in range(1, 4):
        p.beam(c - right * w / 2 + up * (k / 4 - 0.5) * h, c + right * w / 2 + up * (k / 4 - 0.5) * h, 0.04, 0.03, "w_dark")


def ladder(p, a, b, w, steps):
    a, b = Vector(a), Vector(b)
    side = Vector((0, w / 2, 0)) if abs((b - a).x) > abs((b - a).y) else Vector((w / 2, 0, 0))
    for s in (-1, 1):
        p.beam(a + side * s, b + side * s, 0.06, 0.22, "w_dark")
    for k in range(1, steps + 1):
        c = a.lerp(b, (k - 0.3) / steps)
        q = side.normalized().cross(Vector((0, 0, 1))) * 0.13
        p.slab([[c + side * s - q + Vector((0, 0, 0.02)), c + side * s + q + Vector((0, 0, 0.02)), c + side * s + q - Vector((0, 0, 0.02)), c + side * s - q - Vector((0, 0, 0.02))] for s in (-1, 1)], "w_wood")


def rail_posts(p, a, b, n, h=0.85):
    a, b = Vector(a), Vector(b)
    for k in range(n + 1):
        c = a.lerp(b, k / n)
        if 0 < k < n and rnd.random() < 0.18:
            continue
        p.lathe(c, [(0, 0.045), (0.08 * h, 0.05), (0.14 * h, 0.028), (0.34 * h, 0.055), (0.60 * h, 0.026), (0.86 * h, 0.045), (h, 0.045)], "w_wood", 8)
    p.beam(a + Vector((0, 0, h + 0.04)), b + Vector((0, 0, h + 0.04)), 0.16, 0.08, "w_dark")


def chain(p, pts, link=0.13):
    pts = [Vector(q) for q in pts]
    d, k = 0.0, 0
    for a, b in zip(pts, pts[1:]):
        n = max(1, round((b - a).length / (link * 1.45)))
        t = (b - a).normalized()
        s = t.cross(Vector((0, 0, 1))).normalized() if abs(t.z) < 0.95 else Vector((0, 1, 0))
        for i in range(n):
            c = a.lerp(b, (i + 0.5) / n)
            side = s if k % 2 else s.cross(t)
            p.tube([c + t * math.cos(q * TAU / 8) * link + side * math.sin(q * TAU / 8) * link * 0.62 for q in range(9)], link * 0.17, "w_rust", 4, caps=False)
            k += 1


def anchor(p, at, yaw, lean):
    """An old iron anchor with a wooden stock, 2.4 m long, leaning on one arm in the sand."""
    R = Matrix.Translation(Vector(at)) @ Matrix.Rotation(yaw, 4, 'Z') @ Matrix.Rotation(lean, 4, 'Y')
    q = lambda *v: R @ Vector(v)
    p.tube([q(0, 0, 0), q(0, 0, 2.2)], [0.10, 0.07], "w_rust", 10)
    p.tube([q(math.sin(a) * 1.0, 0, 0.95 - math.cos(a) * 0.98) for a in [-1.25 + 2.5 * i / 14 for i in range(15)]], [0.05 + 0.055 * math.sin(math.pi * i / 14) for i in range(15)], "w_rust", 8)
    for s in (-1, 1):
        a = 1.12 * s
        c = Vector((math.sin(a) * 0.93, 0, 0.95 - math.cos(a) * 0.90))
        t = Vector((math.cos(a) * s, 0, math.sin(a) * s))
        v = [c + t * 0.26, c + Vector((0, 0.19, 0)) - t * 0.10, c - t * 0.16, c - Vector((0, 0.19, 0)) - t * 0.10]
        o = Vector((-math.sin(a), 0, math.cos(a))) * 0.03
        p.face([R @ (x + o) for x in v], [(0, 0), (0.3, 0), (0.3, 0.3), (0, 0.3)], "w_rust", out=R @ c)
        p.face([R @ (x - o) for x in v[::-1]], [(0, 0), (0.3, 0), (0.3, 0.3), (0, 0.3)], "w_rust", out=R @ c)
    # The stock: two worn oak halves, thick at the shank and tapering to the ends, clamped by iron bands. In the weed
    # picture (build 3757) its grain smeared across it in bright green stripes.
    spare, was = Part("spare"), rnd.getstate()
    ys = [-0.98, -0.72, -0.40, -0.12, 0.12, 0.40, 0.72, 0.98]
    p.tube([q(0, y, 2.0 + 0.012 * math.sin(5 * y)) for y in ys], [0.055, 0.075, 0.094, 0.108, 0.108, 0.094, 0.073, 0.05], "w_dark", 10)
    for y in (-0.62, -0.2, 0.2, 0.62):
        r = 0.112 - 0.045 * (abs(y) - 0.12)
        p.tube([q(0, y - 0.03, 2.0), q(0, y + 0.03, 2.0)], r + 0.004, "w_rust", 10)
    rnd.setstate(was)                                   # draw what the old one-beam stock drew, so the rest of the wreck stays where it is
    spare.beam(q(0, -0.95, 2.0), q(0, 0.95, 2.0), 0.15, 0.17, "w_weed", up=R.to_3x3() @ Vector((0, 0, 1)))
    p.tube([q(0, math.cos(k * TAU / 14) * 0.13, 2.32 + math.sin(k * TAU / 14) * 0.13) for k in range(15)], 0.024, "w_rust", 6, caps=False)
    return q(0, 0, 2.45)


def figurehead():
    """The carved mare under the bowsprit: the paint horse's head, neck and chest, thickened into carved, gilded wood."""
    before = set(bpy.data.objects)
    bpy.ops.import_scene.fbx(filepath=os.path.join(ASSETS, "Ranch", "Art", "Models", "PaintHorse.fbx"))
    new = [o for o in bpy.data.objects if o not in before]
    body = max((o for o in new if o.type == 'MESH'), key=lambda o: len(o.data.vertices))
    for o in new:
        if o.type == 'ARMATURE':
            o.data.pose_position = 'REST'
    bpy.context.view_layer.update()
    me = bpy.data.meshes.new_from_object(body.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    me.transform(body.matrix_world)
    for o in new:
        bpy.data.objects.remove(o, do_unlink=True)
    bm = bmesh.new()
    bm.from_mesh(me)
    # keep the head and neck (the horse stands with its head low, so the neck runs forward and down)
    for co, no in (((0, -0.70, 0), (0, -1, 0)), ((0, 0, 0.36), (0, 0, 1))):
        bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=co, plane_no=no, clear_inner=True)
    bmesh.ops.holes_fill(bm, edges=[e for e in bm.edges if e.is_boundary], sides=0)
    bm.to_mesh(me)
    bm.free()
    for f in me.polygons:
        f.use_smooth, f.material_index = True, 0
    me.materials.clear()
    me.materials.append(MATS["w_carved"])
    while len(me.uv_layers) > 1:
        me.uv_layers.remove(me.uv_layers[-1])
    me.uv_layers[0].name = "UVMap"
    o = bpy.data.objects.new("figurehead", me)
    bpy.context.scene.collection.objects.link(o)
    # her mane, carved as gilded waves blown back from the crest
    p = Part("mane")
    from mathutils.bvhtree import BVHTree
    tree = BVHTree.FromPolygons([v.co for v in me.vertices], [f.vertices for f in me.polygons])
    for k in range(15):
        y = -1.13 + 0.029 * k
        c = max((v.co for v in me.vertices if abs(v.co.y - y) < 0.035), key=lambda v: v.z).copy()
        c.y = y
        for s in (-1, 1):
            q = []
            for i in range(9):                             # down the side of the neck, lying on it
                t = i / 8
                at, n, _, _ = tree.find_nearest(c + Vector((s * (0.02 + 0.16 * t), 0.10 * t + 0.022 * math.sin(t * 8 + k), 0.05 - 0.27 * t)))
                q.append(at + n * 0.012)
            p.tube(q, [0.024 * (1 - 0.75 * (i / 8) ** 2) for i in range(9)], "w_gilt", 6)
    return join([o, p.finish()], "figurehead")


# ------------------------------------------------------------------ the finds' places

FINDS, DRESS = [], []


def find(p, item, model, at, yaw=0.0, after="", needs="", **pay):
    FINDS.append((p, item, model, Vector(at), yaw, dict(after=after, needs=needs, **pay)))


def dress(p, model, at, scale, yaw=None):
    if model == "Kelp":                                    # the dive sites' kelp and corals (Tools/blender/build_dive.py)
        model, scale = rnd.choice(("DiveKelp1", "DiveKelp2")), scale * 1.5
    elif model == "Coral":
        model = rnd.choice(("DiveStaghorn", "DiveBrainCoral", "DiveTableCoral"))
        for _ in range(2):                                 # sponges, fans and rubble gather round each coral
            a, r = weedy.uniform(0, TAU), scale * weedy.uniform(0.45, 0.75)
            DRESS.append((p, weedy.choice(("DiveSponge", "DiveSeaFan", "DiveRubble")), Vector(at) + Vector((math.cos(a) * r, math.sin(a) * r, 0)), scale * weedy.uniform(0.35, 0.6), weedy.uniform(0, 360)))
    DRESS.append((p, model, Vector(at), scale, rnd.uniform(0, 360) if yaw is None else yaw))


# ------------------------------------------------------------------ the two halves

def stern():
    p = Part("stern")
    p.M = Matrix.Translation((0, 0, -SINK)) @ Matrix.Rotation(math.radians(-7), 4, 'X')
    # torn open to port amidships (the way into the hold), a smaller hole to starboard, and gun ports along the rail
    ports = [(s, x, 4.62, 0.42, 0.36) for s in (-1, 1) for x in (-6.0, -3.6, -1.2)]
    hull(p, -L, 2.2, 2.2, [(-1, -4.3, 2.0, 1.75, 1.75), (1, -9.6, 2.7, 0.95, 0.7), (1, -0.2, 2.2, 1.1, 0.9)] + ports)
    hatch = (-3.4, -1.0, -0.95, 0.95)
    deck(p, -L + 1.2, 2.0, HOLD, torn="bow", under=False, mat=("w_weed", "w_wood", "w_dark"))
    deck(p, -L + 0.1, 2.0, DECK, [hatch, (0.55, 1.25, -0.3, 0.3)], "bow")
    deck(p, -L + 0.05, CABIN_X + 0.35, QUARTER)
    for a, b in (((hatch[0], hatch[2]), (hatch[1], hatch[2])), ((hatch[0], hatch[3]), (hatch[1], hatch[3])), ((hatch[0], hatch[2]), (hatch[0], hatch[3])), ((hatch[1], hatch[2]), (hatch[1], hatch[3]))):
        p.beam((*a, DECK + 0.08), (*b, DECK + 0.08), 0.14, 0.24, "w_dark")
    ladder(p, (-0.2, 0.55, HOLD), (-1.05, 0.55, DECK), 0.6, 8)

    # the transom: planked, with four cabin windows and her name in gilt
    x = -L
    for k in range(18):
        z0 = keel(x) + 0.15 + k * (QUARTER + 0.95 - keel(x) - 0.15) / 18
        z1 = z0 + (QUARTER + 0.95 - keel(x) - 0.15) / 18
        w = width(x, (z0 + z1) / 2)
        wood = "w_weed" if k < 3 else rnd.choice(("w_wood", "w_dark"))
        zc = (z0 + z1) / 2
        if 4.95 < zc < 6.05:                               # around the windows
            edges = [-w, -2.05, -1.35, -0.95, -0.25, 0.25, 0.95, 1.35, 2.05, w]
            edges = [-w, -2.0, -1.25, -0.9, -0.15, 0.15, 0.9, 1.25, 2.0, w]
            for a, b in zip(edges[::2], edges[1::2]):
                p.beam((x, a, zc), (x, b, zc), 0.08, z1 - z0 - 0.012, wood)
        else:
            p.beam((x, -w, zc), (x, w, zc), 0.08, z1 - z0 - 0.012, wood)
    for y in (-1.625, -0.525, 0.525, 1.625):
        window(p, (x, y, 5.5), 0.75, 1.1, (0, 1, 0))
    for z, s in ((4.86, 1.0), (6.16, 0.98)):
        w = width(x, z) * s
        p.beam((x - 0.08, -w, z), (x - 0.08, w, z), 0.12, 0.10, "w_gilt")
    p.beam((x - 0.06, -1.55, 4.45), (x - 0.06, 1.55, 4.45), 0.06, 0.46, "w_dark")
    for s in (-1, 1):
        lantern(p, (x - 0.02, s * 1.9, QUARTER + 1.0), hook=False, s=2.0)
        for k in range(5):                                 # carved scrolls either side of the name
            a = k * 1.25
            p.tube([(x - 0.10, s * (1.75 + 0.13 * k + 0.05 * math.cos(a + q * 0.7)), 4.45 + 0.16 * math.sin(a + q * 0.7)) for q in range(6)], 0.022, "w_gilt", 6)

    # the cabin's front wall, its doorway and two windows
    w = width(CABIN_X, 5.2)
    y = -w + 0.05
    while y < w - 0.1:
        yy = y + 0.13
        if not -0.7 < yy < 0.62:
            if any(abs(yy - c) < 0.46 for c in (-1.75, 1.7)):
                p.beam((CABIN_X, yy, DECK), (CABIN_X, yy, 4.95), 0.25, 0.07, rnd.choice(("w_wood", "w_dark")), up=(1, 0, 0))
                p.beam((CABIN_X, yy, 5.95), (CABIN_X, yy, QUARTER), 0.25, 0.07, "w_wood", up=(1, 0, 0))
            else:
                p.beam((CABIN_X, yy, DECK), (CABIN_X, yy, QUARTER - 0.05), 0.25, 0.07, rnd.choice(("w_wood", "w_dark")), up=(1, 0, 0))
        y += 0.262
    for yy in (-1.75, 1.7):
        window(p, (CABIN_X, yy, 5.45), 0.85, 1.0, (0, 1, 0))
    for yy in (-0.78, 0.70):
        p.beam((CABIN_X + 0.02, yy, DECK), (CABIN_X + 0.02, yy, 6.3), 0.14, 0.14, "w_gilt", up=(1, 0, 0))
    p.beam((CABIN_X + 0.02, -0.85, 6.32), (CABIN_X + 0.02, 0.77, 6.32), 0.16, 0.14, "w_gilt")
    # the door hangs open on one hinge
    for k in range(4):
        a = math.radians(70)
        c = Vector((CABIN_X + 0.08, 0.66, 0)) + Vector((math.sin(a), math.cos(a), 0)) * (0.15 + 0.28 * k)
        p.beam(c + Vector((0, 0, DECK + 0.06)), c + Vector((0, 0, DECK + 2.1 - 0.05 * k)), 0.27, 0.05, "w_wood", up=(math.cos(a), -math.sin(a), 0))
    # stairs to the quarterdeck, its rail, the wheel and the compass box
    ladder(p, (CABIN_X + 1.75, 2.35, DECK), (CABIN_X + 0.28, 2.35, QUARTER), 0.95, 9)
    rail_posts(p, (CABIN_X + 0.2, -2.9, QUARTER), (CABIN_X + 0.2, 1.75, QUARTER), 15)
    wheel(p, (-9.1, 0, QUARTER), 0.0)
    p.box((-8.3, 0, QUARTER + 0.45), (0.42, 0.62, 0.9), "w_dark")
    p.lathe((-8.3, 0, QUARTER + 0.9), [(0, 0.20), (0.03, 0.21), (0.05, 0.17), (0.12, 0.12), (0.15, 0)], "w_gilt", 14)

    # the captain's cabin: a table with a chart, a bunk, a shelf of books, a lantern
    for s in (-1, 1):
        for q in (-1, 1):
            p.lathe((-10.6 + q * 0.75, -1.15 + s * 0.42, DECK), [(0, 0.05), (0.1, 0.06), (0.2, 0.035), (0.5, 0.06), (0.74, 0.045)], "w_dark", 8)
    p.box((-10.6, -1.15, DECK + 0.77), (1.9, 1.1, 0.07), "w_dark")
    q = Matrix.Rotation(0.12, 3, 'Z')
    P = [Vector((-10.6, -1.15, DECK + 0.815)) + q @ Vector((a, b, 0)) for a, b in ((-0.62, -0.42), (0.62, -0.42), (0.62, 0.42), (-0.62, 0.42))]
    p.face(P, ((0, 0), (1, 0), (1, 1), (0, 1)), "w_chart", keep=True)
    p.lathe((-10.0, -0.78, DECK + 0.81), [(0, 0.09), (0.02, 0.09), (0.03, 0.03), (0.16, 0.022), (0.18, 0.045), (0.22, 0.04), (0.22, 0)], "w_gilt", 10)
    y = width(-10.6, DECK + 0.3) - 0.62
    p.box((-10.7, y, DECK + 0.26), (2.1, 0.95, 0.10), "w_wood")
    for s in (-1, 1):
        p.box((-10.7 + s * 1.05, y, DECK + 0.38), (0.08, 0.98, 0.76), "w_dark")
    p.box((-10.7, y - 0.48, DECK + 0.34), (2.1, 0.06, 0.34), "w_dark")
    p.box((-10.7, y, DECK + 0.36), (1.95, 0.86, 0.12), "w_canvas")
    y = -width(-9.0, DECK + 1.2) + 0.32
    for k in range(4):
        p.box((-9.0, y, DECK + 0.10 + k * 0.48), (1.3, 0.34, 0.05), "w_dark")
    for s in (-1, 1):
        p.box((-9.0 + s * 0.65, y, DECK + 0.85), (0.05, 0.36, 1.62), "w_dark")
    for k in range(3):
        xx = -9.55
        while xx < -8.5:
            t = rnd.uniform(0.04, 0.08)
            if rnd.random() < 0.72:
                h = rnd.uniform(0.24, 0.34)
                p.box((xx + t / 2, y + 0.03, DECK + 0.13 + k * 0.48 + h / 2), (t - 0.004, 0.2, h), rnd.choice(("w_dark", "w_weed", "w_rust")), tilt=(0, rnd.uniform(-0.05, 0.05)))
            xx += t
    lantern(p, (-10.7, -0.55, QUARTER - 0.85), hook=0.35, light=5.5)

    # the hold: cargo in rows, lashed and slipped
    for k, (cx, cy, s, yaw) in enumerate(((-8.6, 1.55, (1.0, 0.9, 0.85), 0.05), (-8.6, 0.45, (0.95, 0.9, 0.7), -0.08), (-9.7, 0.9, (0.9, 1.1, 0.9), 0.2), (-6.9, 2.0, (0.9, 0.8, 0.8), 0.12))):
        crate(p, (cx, cy, HOLD), s, yaw)
    crate(p, (-8.6, 1.1, HOLD + 0.86), (0.8, 0.75, 0.6), 0.4)
    for cx, cy, yaw, ly in ((-5.4, 2.25, 0, 0), (-4.7, 2.3, 1, 0), (-4.0, 2.2, 2, 0), (-5.05, 1.62, 0.3, 0), (-9.0, -1.4, 0.7, 1), (-8.1, -1.9, 1.9, 1), (0.6, 1.9, 0.4, 1)):
        barrel(p, (cx, cy, HOLD), yaw, ly)
    barrel(p, (-4.95, 2.1, HOLD + 0.9), 2.0, False, 0.9)
    coil(p, (-6.2, 1.2, HOLD), 0.3, 5)
    lantern(p, (-4.6, 0.35, DECK - 0.95), hook=0.30, light=6.0)
    lantern(p, (-9.2, -0.3, DECK - 0.95), hook=0.30, light=5.0)

    # guns on deck, two still at their ports and two that broke loose
    for s in (-1, 1):
        for xx in (-6.0, -3.6, -1.2):
            loose = (s, xx) in ((1, -3.6), (-1, -1.2))
            y = width(xx, 4.6) - (1.75 if loose else 1.02)
            cannon(p, (xx + (0.5 if loose else 0), s * y, DECK), s * (math.pi / 2 - (0.7 if loose else 0)))
    for k in range(10):                                    # shot rolled into the low side
        p.lathe((-5.2 + 0.17 * k + rnd.uniform(-0.03, 0.03), -width(-4.5, 4.2) + 0.38 + 0.06 * (k % 3), DECK - 0.01), [(0.0, 0.01), (0.02, 0.05), (0.075, 0.075), (0.13, 0.05), (0.15, 0.0)], "w_rust", 8)
    coil(p, (-6.9, -1.6, DECK), 0.28, 4)

    # the main mast broke off at head height; the mizzen still stands with a torn sail
    pts = [(0.9 - 0.01 * k, 0, HOLD - 0.6 + k * 0.6) for k in range(11)]
    p.tube(pts, 0.29, "w_wood", 14)
    for k in range(9):
        a = k * TAU / 9
        p.beam((0.8 + 0.2 * math.cos(a), 0.2 * math.sin(a), 6.6), (0.8 + 0.23 * math.cos(a), 0.23 * math.sin(a), 6.9 + 0.55 * abs(noise.noise(Vector((k * 1.7, 0, 0))))), 0.12, 0.09, "w_wood")
    for z in (4.6, 5.6):
        p.lathe((0.85, 0, z), [(0, 0.295), (0, 0.315), (0.07, 0.315), (0.07, 0.295)], "w_rust", 14)
    top = Vector((-10.35, 0.0, 14.2))
    p.tube([(-9.95, 0, DECK), (-10.0, 0, 7), (-10.15, 0, 10.5), top], [0.21, 0.20, 0.15, 0.09], "w_wood", 12)
    a, b = Vector((-10.0, -2.9, 11.5)), Vector((-10.05, 2.7, 12.0))
    p.tube([a, a.lerp(b, 0.5), b], [0.05, 0.10, 0.05], "w_dark", 8)
    sail(p, a.lerp(b, 0.05) + Vector((0.12, 0, -0.05)), a.lerp(b, 0.95) + Vector((0.12, 0, -0.05)), 3.7, 0.6, 2.0)
    for s in (-1, 1):
        shrouds(p, top - Vector((0, 0, 1.6)), [skin(xx, QUARTER + 0.95, s, 0.02) for xx in (-11.9, -11.3, -10.7, -10.1)])
    rope(p, top, (CABIN_X + 0.3, 0.9, QUARTER + 0.9), 0.4)
    # torn deck boards and beams hang at the break
    for k in range(7):
        y = -2.7 + 0.85 * k + rnd.uniform(-0.2, 0.2)
        p.beam((1.2, y, DECK - 0.1), (2.5 + rnd.uniform(0, 0.7), y + rnd.uniform(-0.3, 0.3), DECK - rnd.uniform(0.5, 1.5)), 0.24, 0.06, rnd.choice(("w_wood", "w_weed")))

    find(p, "captainchest", "WreckChestClosed", (-12.2, -0.15, DECK), 90, after="WreckChestEmpty", needs="shipkey", coins=100, gems=4)
    find(p, "chest", "WreckChestFull", (-10.3, -1.0, HOLD), 160, after="WreckChestEmpty", coins=50, gems=2)
    find(p, "coinpile", "DiveCoins", (-2.3, 1.7, HOLD), 40, coins=15)
    find(p, "coinpile", "DiveCoins", (-7.0, -0.4, HOLD), 250, coins=15)
    find(p, "coinpile", "DiveCoins", (-11.9, 1.0, DECK), 10, coins=15)
    find(p, "gempile", "WreckGems", (-5.6, -1.2, HOLD), 0, gems=1)
    find(p, "gempile", "WreckGems", (-11.2, -0.85, DECK + 0.82), 30, gems=1)
    find(p, "shiplog", "WreckLog", (-10.3, -1.45, DECK + 0.82), 20)
    find(p, "china", "WreckChina", (-7.1, 0.9, HOLD), 70, amount=2)
    find(p, "silk", "WreckSilk", (-3.1, 2.1, HOLD), 10, amount=1)
    find(p, "brass", "WreckBrass", (-11.6, 1.3, QUARTER), 0, amount=2)
    find(p, "salvage", "WreckPlanks", (0.4, -0.9, HOLD), 15, amount=3)
    find(p, "salvage", "WreckPlanks", (-4.6, 0.4, DECK), 100, amount=3)
    for at, s in (((-6.6, 0.9, DECK), 0.9), ((-0.2, -1.8, DECK), 1.1), ((-12.6, 1.6, QUARTER), 0.9), ((-8.4, -2.2, QUARTER), 0.7), ((-2.0, -2.4, HOLD), 0.8)):
        dress(p, "Coral", at, s)
    for at, s in (((-7.3, -2.2, DECK), 0.22), ((1.0, 1.3, DECK), 0.26), ((-12.9, -1.7, QUARTER), 0.20)):
        dress(p, "Kelp", at, s)
    return p


def bow():
    p = Part("bow")
    p.M = (Matrix.Translation((1.9, 0.9, -SINK + 0.05)) @ Matrix.Rotation(math.radians(11), 4, 'Z') @ Matrix.Rotation(math.radians(12), 4, 'X')
           @ Matrix.Translation((4, 0, 0)) @ Matrix.Rotation(math.radians(4), 4, 'Y') @ Matrix.Translation((-4, 0, 0)))
    hull(p, 3.0, L, 3.0, [(1, 6.8, 2.1, 1.15, 0.95), (-1, 6.0, 4.62, 0.42, 0.36), (1, 5.4, 4.62, 0.42, 0.36)])
    deck(p, 3.2, 10.6, HOLD, torn="stern", under=False, mat=("w_weed", "w_wood", "w_dark"))
    deck(p, 3.2, L - 0.6, DECK, [(5.2, 6.6, -0.6, 0.6)], "stern")
    deck(p, FORE_X, L - 0.5, FORE)
    # the stem, and the bow store's front wall with an open doorway
    st = [(L - 1.1, 1.55), (L - 0.3, 2.7), (L + 0.05, 3.9), (L + 0.25, 5.2), (L + 0.35, 6.9)]
    for a, b in zip(st, st[1:]):
        p.beam((a[0], 0, a[1]), (b[0], 0, b[1]), 0.30, 0.34, "w_dark", up=(1, 0, 0))
    w = width(FORE_X, 5.0)
    y = -w + 0.05
    while y < w - 0.1:
        if not -0.75 < y + 0.13 < 0.65:
            p.beam((FORE_X, y + 0.13, DECK), (FORE_X, y + 0.13, FORE - 0.04), 0.25, 0.07, rnd.choice(("w_wood", "w_dark")), up=(1, 0, 0))
        y += 0.262
    for yy in (-0.80, 0.72):
        p.beam((FORE_X - 0.02, yy, DECK), (FORE_X - 0.02, yy, FORE - 0.05), 0.12, 0.12, "w_dark", up=(1, 0, 0))
    rail_posts(p, (FORE_X + 0.05, -2.6, FORE), (FORE_X + 0.05, 1.5, FORE), 13, 0.7)
    ladder(p, (FORE_X - 1.35, 2.15, DECK), (FORE_X - 0.08, 2.15, FORE), 0.8, 8)
    # bowsprit, foremast with its yard and what is left of the sail
    p.tube([(FORE_X + 1.6, 0, FORE + 0.15), (L, 0, FORE + 0.95), (L + 3.9, 0, FORE + 2.15)], [0.20, 0.19, 0.08], "w_wood", 12)
    top = Vector((7.05, 0.0, 13.0))
    p.tube([(7.6, 0, HOLD - 0.3), (7.55, 0, 6), (7.35, 0, 9.5), top], [0.25, 0.24, 0.18, 0.11], "w_wood", 12)
    for z in (4.7, 6.0, 8.4):
        p.lathe((7.55 - 0.04 * max(0, z - 6), 0, z), [(0, 0.24), (0, 0.268), (0.07, 0.268), (0.07, 0.24)], "w_rust", 12)
    # the crow's nest
    p.lathe((7.2, 0, 10.9), [(0, 0.15), (0, 0.62), (0.06, 0.62), (0.06, 0.15)], "w_dark", 14)
    for k in range(12):
        if k in (3, 4):
            continue
        a = k * TAU / 12
        p.beam((7.2 + 0.60 * math.cos(a), 0.60 * math.sin(a), 10.92), (7.2 + 0.70 * math.cos(a), 0.70 * math.sin(a), 11.75), 0.24, 0.035, "w_wood", up=(math.cos(a), math.sin(a), 0))
    a, b = Vector((7.75, -3.4, 9.2)), Vector((7.7, 3.2, 9.9))
    p.tube([a, a.lerp(b, 0.5), b], [0.06, 0.12, 0.06], "w_dark", 8)
    sail(p, a.lerp(b, 0.04) + Vector((0.14, 0, -0.06)), a.lerp(b, 0.96) + Vector((0.14, 0, -0.06)), 4.3, 0.7, 5.0)
    for s in (-1, 1):
        shrouds(p, top - Vector((0, 0, 2.2)), [skin(xx, rail(xx) + 0.05, s, 0.02) for xx in (5.0, 5.6, 6.2, 6.8)])
    rope(p, top - Vector((0, 0, 0.4)), (L + 3.6, 0, FORE + 2.1), 0.5)
    rope(p, top - Vector((0, 0, 2.6)), (L + 1.6, 0, FORE + 1.5), 0.3)
    # the bow store: hooks, rope, a chest
    lantern(p, (11.0, 0.25, FORE - 0.95), hook=0.35, light=4.5)
    coil(p, (9.4, 1.5, DECK), 0.27, 5)
    crate(p, (9.6, -1.6, DECK), (0.8, 0.7, 0.6), 0.2)
    barrel(p, (4.6, 1.8, HOLD), 0.5)
    barrel(p, (5.3, -1.9, HOLD), 1.2, True)
    crate(p, (8.9, 0.9, HOLD), (0.9, 0.8, 0.75), 0.3)
    cannon(p, (6.0, -width(6.0, 4.6) + 1.02, DECK), -math.pi / 2)
    p.beam((10.6, -width(10.6, FORE) - 0.75, FORE + 0.28), (10.6, -0.6, FORE + 0.15), 0.20, 0.20, "w_dark")   # cathead, where the anchor hung

    find(p, "shipkey", "WreckKey", (11.25, 0.45, DECK), 40)
    find(p, "chest", "WreckChestFull", (11.6, -0.35, DECK), 90, after="WreckChestEmpty", coins=50, gems=1)
    find(p, "coinpile", "DiveCoins", (7.0, 1.2, HOLD), 0, coins=15)
    find(p, "gempile", "WreckGems", (10.0, 0.1, FORE), 0, gems=1)
    find(p, "brass", "WreckBrass", (8.4, -0.7, DECK), 60, amount=2)
    find(p, "china", "WreckChina", (8.7, -0.5, HOLD), 200, amount=2)
    for at, s in (((4.7, 1.5, DECK), 1.0), ((11.8, 0.9, FORE), 0.8), ((8.1, 1.6, DECK), 0.7)):
        dress(p, "Coral", at, s)
    dress(p, "Kelp", (5.0, -1.2, DECK), 0.24)
    return p


def sand():
    """What spilled on the sea floor round her; z 0 is the sand."""
    p = Part("sand")
    # the main mast lies across the starboard side to the sand, its top yard and canvas under it
    m0, m1 = Vector((1.3, 2.4, 4.3)), Vector((4.6, 9.6, 0.28))
    p.tube([m0, m0.lerp(m1, 0.5), m1], [0.27, 0.23, 0.16], "w_wood", 14)
    y0, y1 = Vector((0.9, 8.1, 0.9)), Vector((6.3, 6.4, 0.22))
    p.tube([y0, y1], [0.10, 0.06], "w_dark", 8)
    for k in range(5):
        a = m0.lerp(m1, 0.2 + 0.15 * k)
        rope(p, a, (a.x + rnd.uniform(-1.8, 1.8), a.y + rnd.uniform(0.2, 1.6), 0.03), 0.2)
    top = anchor(p, (12.2, -5.6, 0.15), 2.3, 0.62)
    chain(p, [top, (top.x + 0.4, top.y + 0.7, 0.10), (12.6, -3.8, 0.08), (13.3, -3.0, 0.08), (13.4, -2.0, 0.6), (13.5, -1.2, 2.6), (13.45, -0.65, 4.3)])
    for x, y, yaw, ly, s in ((3.4, -2.6, 0.4, 1, 1), (4.4, -3.7, 1.7, 1, 1), (-5.9, -5.3, 0.2, 1, 1), (-3.2, -5.6, 1.1, 0, 0.95), (2.6, 4.6, 2.4, 1, 1)):
        barrel(p, (x, y, -0.17 - 0.05 * math.sin(x * 9) if ly else -0.24), yaw, ly, s)      # years of sand have drifted against everything that fell (B1984)
    crate(p, (-6.9, -4.7, -0.30), (0.95, 0.85, 0.8), 0.5, (0.22, 0.10))
    crate(p, (3.0, 1.0, -0.28), (0.8, 0.8, 0.7), 1.0, (-0.2, 0.15))
    cannon(p, (-1.6, -5.4, -0.09), 0.8, 0.0, False)
    cannon(p, (6.9, 5.2, -0.11), 2.4, 0.0, False)
    for k in range(22):                                    # loose boards and broken ribs
        a, r = rnd.uniform(0, TAU), rnd.uniform(0, 1)
        c = Vector((2.6 + math.cos(a) * r * 3.2, math.sin(a) * 6.4 * r, 0.05)) if k < 13 else Vector((rnd.uniform(-11, 11), rnd.choice((-1, 1)) * rnd.uniform(4.6, 7.0), 0.04))
        d = Vector((math.cos(a * 3), math.sin(a * 3), rnd.uniform(-0.03, 0.10))) * rnd.uniform(0.5, 1.4)
        wide, wood = rnd.uniform(0.2, 0.3), rnd.choice(("w_wood", "w_weed", "w_weed"))
        down = weedy.uniform(0.04, 0.16)                     # one end is under the sand
        p.beam(c - d - Vector((0, 0, down)), c + d + Vector((0, 0, 0.05 - 0.25 * down)), wide * 0.85, 0.06, "w_dark" if wood == "w_weed" and weedy.random() < 0.7 else wood)
    find(p, "salvage", "WreckPlanks", (4.2, -5.6, 0.0), 30, amount=3)
    find(p, "coinpile", "DiveCoins", (2.7, -1.2, 0.0), 300, coins=15)
    find(p, "coinpile", "DiveCoins", (-4.5, -4.6, 0.0), 80, coins=15)
    find(p, "brass", "WreckBrass", (9.5, 5.0, 0.0), 200, amount=2)
    for x, y, s in ((-12.5, -4.9, 2.0), (-8.6, 5.3, 1.7), (-3.0, 5.6, 1.4), (4.9, 3.9, 1.2), (9.8, -5.2, 1.6), (15.6, 2.4, 1.8), (-15.2, 1.3, 1.6), (0.2, -6.4, 1.3)):
        dress(p, "Coral", (x, y, 0), s)
    for x, y, s in ((-13.6, 4.4, 0.75), (-10.6, -6.6, 0.6), (7.8, 6.6, 0.7), (14.6, -4.4, 0.55), (-5.8, 7.2, 0.55), (6.4, -7.0, 0.5), (16.4, 4.4, 0.6), (-16.2, -2.3, 0.7)):
        dress(p, "Kelp", (x, y, 0), s)
    for x, y, s, k in ((-9.8, 4.9, 1.0, 1), (-12.3, 3.6, 0.6, 2), (8.8, -4.6, 0.9, 2), (13.9, 3.4, 1.1, 1), (-1.6, 5.2, 0.55, 2), (5.8, -4.9, 0.5, 1)):
        dress(p, "MerBoulder%d" % k, (x, y, -0.12), s)
    # sea grass and broken shell have settled along her sides and in the lee of what fell (B1984: her goods stood on bare sand)
    spots = [(x, y, 0.9) for x, y in ((3.4, -2.6), (4.4, -3.7), (-5.9, -5.3), (-3.2, -5.6), (2.6, 4.6), (-6.9, -4.7), (-1.6, -5.4), (6.9, 5.2), (12.2, -5.6))] * 2
    spots += [(-13 + 1.45 * k + weedy.uniform(-0.5, 0.5), s * weedy.uniform(4.3, 6.2), 0.6) for k in range(20) for s in (-1, 1)]
    spots += [(weedy.uniform(-17, 18), weedy.choice((-1, 1)) * weedy.uniform(6.5, 11), 1.0) for _ in range(34)]
    grown = []
    for x, y, r in spots:
        a = weedy.uniform(0, TAU)
        q = Vector((x + r * math.cos(a), y + r * math.sin(a), 0))
        if any((q - (f[0].M @ f[3]).xy.to_3d()).length < 1.3 for f in FINDS) or any((q - o).length < 1.15 for o in grown):
            continue
        grown.append(q)
        model, size = weedy.choice((("DiveSeaGrass", 1.0), ("DiveSeaGrass", 1.35), ("SeaMeadow", 0.75), ("SeaMeadow", 0.55), ("SeaLitter", 0.8), ("SeaOutcrop", 0.6)))
        DRESS.append((p, model, q, size * weedy.uniform(0.8, 1.2), weedy.uniform(-30, 30)))
    return p


def name_board(M):
    """THE SEA MARE in gilt letters across the stern."""
    cu = bpy.data.curves.new("name", 'FONT')
    cu.body, cu.size, cu.extrude, cu.align_x, cu.align_y = "THE  SEA  MARE", 0.40, 0.012, 'CENTER', 'CENTER'
    cu.resolution_u = 3
    cu.font = bpy.data.fonts.load(FONT) if FONT else cu.font
    o = bpy.data.objects.new("name", cu)
    bpy.context.scene.collection.objects.link(o)
    bpy.context.view_layer.update()
    me = bpy.data.meshes.new_from_object(o.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    bpy.data.objects.remove(o, do_unlink=True)
    # the text's x runs to -y, its up to z, facing -x (astern)
    R = Matrix(((0, 0, -1, -L - 0.095), (-1, 0, 0, 0), (0, 1, 0, 4.45), (0, 0, 0, 1)))
    me.transform(M @ R)
    me.materials.clear()
    me.materials.append(MATS["w_gilt"])
    if not me.uv_layers:
        me.uv_layers.new(name="UVMap")
    me.uv_layers[0].name = "UVMap"
    q = bpy.data.objects.new("name", me)
    bpy.context.scene.collection.objects.link(q)
    return q


FONT = ""


# ------------------------------------------------------------------ the finds

def gem(p, at, r, mat, yaw, tilt):
    """A cut stone: table, crown, girdle and point."""
    q = Matrix.Rotation(yaw, 3, 'Z') @ Matrix.Rotation(tilt, 3, 'X')
    n = 8
    prof = ((0.0, 0.34 * r), (0.56 * r, 0.34 * r), (r, 0.10 * r), (r, 0.04 * r), (0.02 * r, -0.62 * r))
    rings = [[Vector(at) + q @ Vector((math.cos((k + (0.5 if i == 1 else 0)) * TAU / n) * rr, math.sin((k + (0.5 if i == 1 else 0)) * TAU / n) * rr, h)) for k in range(n)] for i, (rr, h) in enumerate(prof)]
    p.face(rings[1], [(0.5, 0.5)] * n, mat, out=at)
    for a, b in zip(rings[1:], rings[2:]):
        for k in range(n):
            j = (k + 1) % n
            p.face((a[k], a[j], b[j], b[k]), [(0.5, 0.5)] * 4, mat, out=at)


def coin(p, at, q, r=0.036):
    p.lathe(at, [(0.004, 0.0), (0.004, r * 0.93), (0.003, r), (-0.003, r), (-0.004, r * 0.93), (-0.004, 0.0)], "wreck_gold", 10, q, face_uv=True, smooth=False)


GEMS = ("wreck_ruby", "wreck_emerald", "wreck_sapphire", "wreck_diamond")


def chest(kind):
    """The sea chest: 0.86 x 0.52 x 0.62 m, opening toward -y. closed, full (open, heaped) or empty (open)."""
    p = Part("WreckChest" + kind.capitalize())
    W, D, H, t = 0.86, 0.52, 0.36, 0.035
    p.box((0, 0, 0.05), (W, D, 0.05), "wreck_chest")
    for k in range(3):
        z = 0.03 + 0.06 + k * 0.11
        for s in (-1, 1):
            p.box((0, s * (D - t) / 2, z), (W, t, 0.105), "wreck_chest")
            p.beam((s * (W - t) / 2, -D / 2 + t, z), (s * (W - t) / 2, D / 2 - t, z), t, 0.105, "wreck_chest")
    lid = Matrix.Translation((0, D / 2, H)) @ (Matrix() if kind == "closed" else Matrix.Rotation(math.radians(-108), 4, 'X')) @ Matrix.Translation((0, -D / 2, 0))
    n = 7
    arc = [(-math.cos(math.pi * k / n) * D / 2, 0.02 + math.sin(math.pi * k / n) * 0.20) for k in range(n + 1)]
    inn = [(y * 0.88, 0.02 + (z - 0.02) * 0.84) for y, z in arc]
    for k in range(n):
        c = lambda x: [lid @ Vector((x, *q)) for q in (arc[k], arc[k + 1], inn[k + 1], inn[k])]
        p.slab([c(-W / 2), c(W / 2)], "wreck_chest")
    for s in (-1, 1):
        x = s * (W / 2 - 0.02)
        p.face([lid @ Vector((x, *q)) for q in arc], [(q[0] + 0.5, 0.9 + 0.2 * q[1]) for q in arc], "wreck_chest", out=lid @ Vector((0, 0, 0.1)))
        p.face([lid @ Vector((x - s * 0.03, *q)) for q in inn[::-1]], [(q[0] + 0.5, 0.9 + 0.2 * q[1]) for q in inn[::-1]], "wreck_chest", out=lid @ Vector((x * 2, 0, 0.1)))
    for x in (-0.30, 0.30, -W / 2 + 0.03, W / 2 - 0.03):               # iron bands
        out = [(y * 1.03, 0.02 + (z - 0.02) * 1.05) for y, z in arc]
        for a, b in zip(out, out[1:]):
            q = [lid @ Vector((x + e, *c)) for c in (a, b) for e in (-0.025, 0.025)]
            p.face((q[0], q[1], q[3], q[2]), ((0, 0), (0.1, 0), (0.1, 0.1), (0, 0.1)), "wreck_iron", out=lid @ Vector((x, 0, 0)))
        for s in (-1, 1):
            p.box((x, s * (D / 2 + 0.005), H / 2 + 0.02), (0.05, 0.012, H - 0.02), "wreck_iron")
    for s in (-1, 1):                                                   # handles
        p.tube([(s * (W / 2 + 0.01), -0.08, 0.24), (s * (W / 2 + 0.05), -0.07, 0.20), (s * (W / 2 + 0.05), 0.07, 0.20), (s * (W / 2 + 0.01), 0.08, 0.24)], 0.011, "wreck_iron", 6)
    p.box((0, -D / 2 - 0.012, H - 0.07), (0.13, 0.02, 0.13), "wreck_brass")
    if kind == "closed":
        p.box((0, -D / 2 - 0.022, H + 0.02), (0.05, 0.02, 0.12), "wreck_brass")
        p.lathe((0, -D / 2 - 0.02, H - 0.10), [(0, 0), (0, 0.05), (0.035, 0.05), (0.035, 0)], "wreck_iron", 14, (0, -1, 0))
        p.tube([(-0.03, -D / 2 - 0.04, H - 0.06), (-0.03, -D / 2 - 0.04, H - 0.01), (0, -D / 2 - 0.04, H + 0.015), (0.03, -D / 2 - 0.04, H - 0.01), (0.03, -D / 2 - 0.04, H - 0.06)], 0.008, "wreck_iron", 6)
    if kind == "full":
        # a mound of coins: the heap itself, then coins lying on it, then stones
        def heap(x, y):
            return 0.30 + 0.09 * max(0.0, 1 - (x / 0.42) ** 2) * max(0.0, 1 - (y / 0.25) ** 2) + 0.012 * noise.noise(Vector((x * 14, y * 14, 0)))
        n, m = 14, 9
        P = [[p.bm.verts.new((x, y, heap(x, y))) for y in [-0.22 + 0.44 * j / m for j in range(m + 1)]] for x in [-0.39 + 0.78 * i / n for i in range(n + 1)]]
        for i in range(n):
            for j in range(m):
                p.face((P[i][j], P[i + 1][j], P[i + 1][j + 1], P[i][j + 1]), [(a * 0.25, b * 0.25) for a, b in ((i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1))], "wreck_gold", True, out=(0, 0, -9))
        for k in range(64):
            x, y = rnd.uniform(-0.37, 0.37), rnd.uniform(-0.205, 0.205)
            coin(p, (x, y, heap(x, y) + rnd.uniform(0.002, 0.012)), (rnd.uniform(-0.5, 0.5), rnd.uniform(-0.5, 0.5), 1))
        for k in range(11):
            x, y = rnd.uniform(-0.32, 0.32), rnd.uniform(-0.16, 0.16)
            gem(p, (x, y, heap(x, y) + 0.022), rnd.uniform(0.022, 0.034), GEMS[k % 4], rnd.uniform(0, 6), rnd.uniform(-0.6, 0.6))
        for k in range(7):
            coin(p, (rnd.uniform(-0.4, 0.4), -D / 2 - rnd.uniform(0.05, 0.2), 0.006), (rnd.uniform(-0.1, 0.1), rnd.uniform(-0.1, 0.1), 1))
    return p


def gems():
    """Loose cut stones spilled from a rotted leather purse, with a few coins."""
    p = Part("WreckGems")
    for k in range(15):
        a, r = k * 2.4, 0.034 * math.sqrt(k)
        s = rnd.uniform(0.026, 0.042)
        gem(p, (math.cos(a) * r, math.sin(a) * r, s * 0.62 + max(0, 0.05 - r * 0.45)), s, GEMS[k % 4], a, rnd.uniform(-0.8, 0.8))
    p.lathe((-0.17, 0.05, 0.06), [(0.0, 0.0), (0.01, 0.055), (0.06, 0.075), (0.11, 0.058), (0.135, 0.030), (0.16, 0.048), (0.15, 0.040), (0.13, 0.022)], "wreck_leather", 14, (0.94, -0.2, -0.1))
    for k in range(4):
        coin(p, (0.16 * math.cos(k * 1.4 + 0.3), 0.16 * math.sin(k * 1.4 + 0.3), 0.008), (rnd.uniform(-0.2, 0.2), rnd.uniform(-0.2, 0.2), 1))
    return p


def china():
    """A stack of blue and white plates, one leaning, and a covered jar."""
    p = Part("WreckChina")
    plate = [(0.0, 0.0), (0.0, 0.07), (0.012, 0.085), (0.026, 0.135), (0.031, 0.135), (0.018, 0.085), (0.008, 0.07), (0.008, 0.0)]
    for k in range(6):
        p.lathe((0.004 * (k % 3), 0.003 * k, 0.012 * k), plate, "wreck_china", 28, (0.01 * (k % 2), 0.012, 1), face_uv=True)
    p.lathe((-0.130, -0.02, 0.120), plate, "wreck_china", 28, (-0.90, -0.1, 0.42), face_uv=True)
    p.lathe((0.24, 0.05, 0), [(0, 0.0), (0, 0.055), (0.01, 0.06), (0.06, 0.09), (0.13, 0.105), (0.19, 0.085), (0.215, 0.055), (0.235, 0.055), (0.24, 0.066), (0.27, 0.05), (0.29, 0.018), (0.30, 0.022), (0.32, 0.018), (0.325, 0)], "wreck_china", 24, face_uv=True)
    return p


def silk():
    p = Part("WreckSilk")
    for k, (x, y, z, yaw) in enumerate(((0, -0.085, 0.075, 0.05), (0, 0.085, 0.075, -0.06), (0.02, 0.0, 0.215, 0.12))):
        d = Vector((math.cos(yaw), math.sin(yaw), 0))
        c = Vector((x, y, z))
        for r, w, mat in ((0.075, 0.62, "wreck_silk"), (0.022, 0.72, "wreck_plank")):
            p.lathe(c - d * w / 2, [(0, 0), (0, r * 0.9), (0.01, r), (w - 0.01, r), (w, r * 0.9), (w, 0)], mat, 18, d, tile=1 / (math.pi * 0.075) if mat == "wreck_silk" else 1.0)
    n = 12                                                  # the loose end lies over the front and on the floor
    for side in (0, 1):
        V = [[p.bm.verts.new((-0.25 + 0.5 * i / 8, -0.155 - 0.30 * (j / n) ** 1.4 + 0.012 * math.sin(i * 1.7), max(0.006, 0.13 * (1 - j / n * 1.7)) + 0.012 * (1 + math.sin(i * 1.3 + j)) + side * 0.004)) for i in range(9)] for j in range(n + 1)]
        for j in range(n):
            for i in range(8):
                f = (V[j][i], V[j][i + 1], V[j + 1][i + 1], V[j + 1][i])
                u = ((i / 8, j / n), ((i + 1) / 8, j / n), ((i + 1) / 8, (j + 1) / n), (i / 8, (j + 1) / n))
                p.face(f if side else f[::-1], u if side else u[::-1], "wreck_silk", True, out=V[j][i].co + Vector((0, 1, -1)) * (1 if side else -1))
    return p


def brass():
    """The ship's bell on its side, a porthole ring and a belaying pin."""
    p = Part("WreckBrass")
    bell = [(0.0, 0.0), (0.0, 0.035), (0.02, 0.075), (0.10, 0.088), (0.18, 0.105), (0.225, 0.135), (0.24, 0.145), (0.235, 0.13), (0.18, 0.09), (0.03, 0.06), (0.03, 0.0)]
    p.lathe((-0.10, 0.08, 0.105), bell, "wreck_brass", 24, (0.93, -0.32, 0.17))
    p.tube([Vector((-0.115, 0.085, 0.10)) + Vector((-0.045 * math.sin(a), 0.0, 0.045 * math.cos(a))) for a in [math.pi * k / 8 for k in range(9)]], 0.011, "wreck_brass", 7)
    p.tube([(0.10 + math.cos(a) * 0.15, -0.17 + math.sin(a) * 0.15, 0.03 + 0.02 * math.sin(a)) for a in [TAU * k / 28 for k in range(29)]], 0.024, "wreck_brass", 8, caps=False)
    for k in range(8):
        a = k * TAU / 8 + 0.2
        p.lathe((0.10 + math.cos(a) * 0.15, -0.17 + math.sin(a) * 0.15, 0.048 + 0.02 * math.sin(a)), [(0, 0.011), (0.010, 0.010), (0.013, 0)], "wreck_iron", 8)
    p.lathe((-0.26, -0.20, 0.022), [(0, 0.0), (0.0, 0.012), (0.18, 0.017), (0.19, 0.026), (0.20, 0.018), (0.26, 0.024), (0.31, 0.017), (0.32, 0)], "wreck_brass", 12, (0.8, 0.55, 0.0))
    return p


def planks():
    p = Part("WreckPlanks")
    for k in range(7):
        row, i = (0, k) if k < 4 else (1, k - 4)
        yaw = rnd.uniform(-0.06, 0.06)
        p.box((rnd.uniform(-0.06, 0.06), (i - (1.5 if row == 0 else 1.0)) * 0.19, 0.035 + row * 0.056), (rnd.uniform(1.0, 1.25), 0.175, 0.05), "wreck_plank", yaw)
    for x in (-0.33, 0.35):
        for q in range(2):
            p.tube([(x + 0.02 * q, -0.40, 0.012), (x + 0.02 * q, -0.395, 0.07), (x + 0.02 * q, -0.30, 0.13), (x + 0.02 * q, 0.30, 0.13), (x + 0.02 * q, 0.395, 0.07), (x + 0.02 * q, 0.40, 0.012)], 0.010, "wreck_leather", 6)
    return p


def key():
    """The captain's key: brass, 16 cm, on a ring of cord."""
    p = Part("WreckKey")
    z = 0.016
    p.tube([(-0.02, 0, z), (0.11, 0, z)], 0.0085, "wreck_brass", 10)
    for c, r in (((-0.055, 0.0), 0.026), ((-0.035, 0.024), 0.017), ((-0.035, -0.024), 0.017)):
        p.tube([(c[0] + math.cos(k * TAU / 16) * r, c[1] + math.sin(k * TAU / 16) * r, z) for k in range(17)], 0.0065, "wreck_brass", 7, caps=False)
    p.lathe((-0.022, 0, z), [(0, 0.009), (0.004, 0.014), (0.010, 0.014), (0.014, 0.009)], "wreck_brass", 12, (1, 0, 0))
    for x, w in ((0.072, 0.032), (0.086, 0.022), (0.100, 0.034)):
        p.box((x, -0.005 - w / 2, z), (0.009, w, 0.008), "wreck_brass")
    p.tube([(-0.12 + math.cos(k * TAU / 24) * 0.065, math.sin(k * TAU / 24) * 0.05, 0.007) for k in range(25)], 0.005, "wreck_leather", 6, caps=False)
    return p


def log():
    """The ship's log: a leather book, open at the last page."""
    p = Part("WreckLog")
    n = 8
    for s in (-1, 1):
        p.box((s * 0.115, 0, 0.007), (0.225, 0.31, 0.010), "wreck_leather")
        top = [(s * 0.215 * i / n, 0.014 + 0.032 * math.sin(math.pi * min(1, 0.12 + 0.88 * i / n)) ** 0.7 * (1 - 0.4 * i / n)) for i in range(n + 1)]
        for a, b in zip(top, top[1:]):
            p.slab([[(a[0], y, a[1]), (b[0], y, b[1]), (b[0], y, 0.011), (a[0], y, 0.011)] for y in (-0.145, 0.145)], "wreck_paper")
        for k in range(9):                                 # lines of ink
            y = 0.115 - 0.026 * k
            if s > 0 and k > 5:
                break
            w = rnd.uniform(0.10, 0.15)
            for i in range(5):
                x0, x1 = 0.035 + w * i / 5, 0.035 + w * (i + 0.75) / 5
                h = 0.0155 + 0.032 * math.sin(math.pi * min(1, 0.12 + 0.88 * (x0 + x1) / 2 / 0.215)) ** 0.7 * (1 - 0.4 * (x0 + x1) / 2 / 0.215)
                p.face([(s * x, yy, h) for x, yy in ((x0, y), (x1, y), (x1, y + 0.004), (x0, y + 0.004))], [(0, 0)] * 4, "wreck_leather", out=(0, 0, -9))
    p.tube([(0.0, 0.15, 0.03), (0.01, 0.02, 0.034), (0.03, -0.17, 0.02), (0.05, -0.21, 0.004)], 0.005, "wreck_ruby", 5)
    return p


# ------------------------------------------------------------------ writing it all

def export(o, folder, face=True):
    bpy.ops.object.select_all(action='DESELECT')
    o.select_set(True)
    bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=os.path.join(folder, o.name + ".fbx"), use_selection=True, apply_scale_options='FBX_SCALE_ALL', bake_space_transform=True,
                             object_types={'MESH'}, mesh_smooth_type='FACE', path_mode='STRIP', embed_textures=False, add_leaf_bones=False)
    lo = [min(v.co[k] for v in o.data.vertices) for k in range(3)]
    hi = [max(v.co[k] for v in o.data.vertices) for k in range(3)]
    print("RESULT", o.name, sum(len(p.vertices) - 2 for p in o.data.polygons), "tris", [round(v, 2) for v in lo], [round(v, 2) for v in hi])


def unity(v):
    return [round(-v[0], 4), round(v[2], 4), round(-v[1], 4)]


def places():
    out = []
    for p, item, model, at, yaw, pay in FINDS:
        R = p.M.to_3x3() @ Matrix.Rotation(math.radians(yaw), 3, 'Z')
        out.append(dict(item=item, model=model, at=unity(p.M @ at), forward=unity(R @ Vector((0, -1, 0))), up=unity(R @ Vector((0, 0, 1))),
                        amount=pay.get("amount", 1), coins=pay.get("coins", 0), gems=pay.get("gems", 0), after=pay["after"], needs=pay["needs"]))
    dr = [dict(model=m, at=unity(p.M @ at), scale=round(s, 3), yaw=round(y, 1)) for p, m, at, s, y in DRESS]
    li = [dict(at=unity(p.M @ Vector(at)), range=r) for p, at, r in LIGHTS]
    json.dump(dict(finds=out, dress=dr, lights=li), open(os.path.join(ECON, "wreck_finds.json"), "w"), indent=1)
    print("RESULT finds", len(out), "coins", sum(f["coins"] for f in out), "gems", sum(f["gems"] for f in out))


def picture(path, eye, at, lens, res=(1000, 620), clear=False, samples=20):
    sc = bpy.context.scene
    if sc.camera is None:
        sc.render.engine = 'CYCLES'
        sc.cycles.device, sc.cycles.use_denoising = 'CPU', False
        sc.view_settings.view_transform = 'Standard'
        w = bpy.data.worlds.new("w")
        w.use_nodes = True
        w.node_tree.nodes["Background"].inputs[0].default_value = (0.75, 0.82, 0.88, 1)
        w.node_tree.nodes["Background"].inputs[1].default_value = 0.8
        sc.world = w
        su = bpy.data.objects.new("sun", bpy.data.lights.new("sun", 'SUN'))
        su.data.energy, su.data.angle, su.rotation_euler = 2.6, 0.2, (0.7, 0.25, 0.5)
        sc.collection.objects.link(su)
        sc.camera = bpy.data.objects.new("cam", bpy.data.cameras.new("cam"))
        sc.collection.objects.link(sc.camera)
    c = sc.camera
    sc.cycles.samples, sc.render.film_transparent = samples, clear
    sc.render.resolution_x, sc.render.resolution_y = res
    c.location, c.data.lens = eye, lens
    c.rotation_euler = (Vector(at) - Vector(eye)).to_track_quat('-Z', 'Y').to_euler()
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


GROWS = ("DiveSeaGrass", "SeaMeadow", "SeaLitter", "SeaOutcrop")       # these live on the sand only


def settle(ship):
    """Sets every find down on what is under it: the deck, a table, or the sand that has drifted into the hold."""
    from mathutils.bvhtree import BVHTree
    tree = BVHTree.FromPolygons([v.co for v in ship.data.vertices], [p.vertices for p in ship.data.polygons])
    for d in [d for d in DRESS if d[1] in GROWS]:            # none through a plank, a barrel or the hull over it
        q = d[0].M @ d[2]
        if any(tree.ray_cast(q + Vector((dx, dy, 1.6)), Vector((0, 0, -1)), 1.55)[0] for dx, dy in ((0, 0), (0.3, 0), (-0.3, 0), (0, 0.3), (0, -0.3))):
            DRESS.remove(d)
    for many in (FINDS, DRESS):
        for k, f in enumerate(many):
            part, at = f[0], f[3] if many is FINDS else f[2]
            if f[1].startswith("Mer"):
                continue
            c = part.M @ at

            def under(p):
                h = tree.ray_cast(p + Vector((0, 0, 0.35)), Vector((0, 0, -1)), 3.0)[0]
                return max(h.z if h else -9, 0.0)
            best = None                                     # the nearest spot with a whole board under it, not a gap between two
            for r in range(0, 8):
                for a in range(8 if r else 1):
                    q = c + Vector((math.cos(a * TAU / 8), math.sin(a * TAU / 8), 0)) * 0.05 * r
                    zs = [under(q + Vector((dx, dy, 0))) for dx, dy in ((0, 0), (0.05, 0), (-0.05, 0), (0, 0.05), (0, -0.05))]
                    if max(zs) - min(zs) < 0.04:
                        best = q
                        break
                if best:
                    break
            if best and many is FINDS:
                c.x, c.y = best.x, best.y
            elif many is FINDS:
                print("RESULT line: %s has no whole board near it" % f[1])
            hit = tree.ray_cast(c + Vector((0, 0, 0.35)), Vector((0, 0, -1)), 3.0)[0]
            c.z, was = max(hit.z if hit else -9, 0.0), c.z
            at[:] = part.M.inverted() @ c
            if many is FINDS:                               # a diver must be able to see it and swim up to it
                eye = c + Vector((0, 0, 0.35))
                clear = sum(1 for a in range(12) if not tree.ray_cast(eye, Vector((math.cos(a * TAU / 12), math.sin(a * TAU / 12), 0.35)).normalized(), 1.1)[0])
                if clear < 3:
                    print("RESULT line: %s at %s is shut in (%d of 12 sides open)" % (f[1], [round(v, 1) for v in f[3]], clear))
            if abs(c.z - was) > 0.3:
                print("RESULT line: %s moved %.2f m to its floor" % (f[1], c.z - was))


def main():
    textures()
    materials()
    parts = [stern(), bow(), sand()]
    Ms = [p.M.copy() for p in parts]
    objs = [p.finish() for p in parts]
    head = figurehead()
    head.data.transform(Ms[1] @ Matrix.Translation((L + 0.75, 0, 4.75)) @ Matrix.Rotation(math.radians(-72), 4, 'Y') @ Matrix.Rotation(math.pi / 2, 4, 'Z')
                        @ Matrix.Scale(1.7, 4) @ Matrix.Translation((0, 0.80, -1.02)))
    ship = join(objs + [head, name_board(Ms[0])], "MerWreck")
    settle(ship)
    places()
    export(ship, os.path.join(ASSETS, "World", "Art", "Models", "Town"))
    ship.hide_render = True
    finds = [q.finish() for q in (chest("closed"), chest("full"), chest("empty"), gems(), china(), silk(), brass(), planks(), key(), log())]
    for o in finds:
        export(o, os.path.join(ECON, "Models"))
        o.hide_render = True
    json.dump({"materials": LOOT_SPECS}, open(os.path.join(ECON, "wreck_materials.json"), "w"), indent=1)
    if ICONS:
        for name, model in (("china", "WreckChina"), ("silk", "WreckSilk"), ("brass", "WreckBrass"), ("shipkey", "WreckKey"), ("shiplog", "WreckLog")):
            o = bpy.data.objects[model]
            o.hide_render = False
            lo, hi = (Vector([f(v.co[k] for v in o.data.vertices) for k in range(3)]) for f in (min, max))
            mid = (lo + hi) / 2
            picture(os.path.join(ASSETS, "Economy", "Resources", "Icons", name + ".png"), mid + Vector((0.55, -1.0, 0.95)).normalized() * (hi - lo).length * 2.0, mid, 70, (256, 256), True, 24)
            o.hide_render = True
    if PREVIEW:
        bm = bmesh.new()
        bmesh.ops.create_grid(bm, x_segments=1, y_segments=1, size=60)
        g = bpy.data.objects.new("sand", bpy.data.meshes.new("sand"))
        bm.to_mesh(g.data)
        material("sand", color=(0.55, 0.47, 0.35))
        g.data.materials.append(MATS["sand"])
        bpy.context.scene.collection.objects.link(g)
        for k, o in enumerate(finds):                      # a table of the finds
            o.hide_render = False
            o.location = ((k % 5 - 2) * 1.15, -30 - (k // 5) * 1.1, 0)
        picture(os.path.join(PREVIEW, "finds.png"), (0.2, -34.4, 2.6), (0, -30.5, 0.15), 34)
        for o in finds:
            o.hide_render = True
        for part, item, model, at, yaw, pay in FINDS:      # and each in its place
            o = bpy.data.objects.new("f", bpy.data.meshes[model]) if model in bpy.data.meshes else None
            if o:
                o.matrix_world = part.M @ Matrix.Translation(at) @ Matrix.Rotation(math.radians(yaw), 4, 'Z')
                bpy.context.scene.collection.objects.link(o)
        ship.hide_render = False
        for q, at, r in LIGHTS:
            l = bpy.data.objects.new("l", bpy.data.lights.new("l", 'POINT'))
            l.data.energy, l.data.color, l.data.shadow_soft_size = 60, (0.6, 1, 0.9), 0.1
            l.location = q.M @ (Vector(at) - Vector((0, 0, 0.15)))
            bpy.context.scene.collection.objects.link(l)
        at = lambda k, *v: Ms[k] @ Vector(v)
        for name, eye, to, lens in (("port", (4, -27, 7), (1, 0, 4), 26), ("bow", (25, -10, 5), (10, 0, 4.5), 30), ("stern", (-25, -8, 6), (-10, 0, 5), 32), ("starboard", (6, 26, 9), (1, 0, 4), 26),
                                    ("break", (3.4, -9.0, 1.7), (2.0, 0, 2.4), 22), ("hold", at(0, 0.2, -1.3, 3.0), at(0, -9, 0.5, 1.9), 18), ("cabin", at(0, -8.0, -0.3, 5.7), at(0, -12.5, 0.1, 4.7), 18),
                                    ("head", at(1, 16.8, -4.0, 5.2), at(1, 14.2, 0, 5.0), 40), ("deck", at(0, 0.3, -1.6, 6.0), at(0, -8, 0.3, 5.2), 20), ("bowstore", at(1, 8.4, -0.1, 5.6), at(1, 12, 0.1, 4.4), 18)):
            if not VIEWS or name in VIEWS:
                picture(os.path.join(PREVIEW, name + ".png"), eye, to, lens)


main()
