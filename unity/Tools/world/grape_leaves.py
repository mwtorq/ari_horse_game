"""Grapevine pictures for Ridge Vineyard (B2452), drawn from leaves and berries modeled here (our own work, no photos):
  vine_leaf_grape_atlas.png        2 x 2 sprays of five-lobed, toothed grape leaves on their canes (t_vineleaf_grape)
  vine_leaf_fall_grape_atlas.png   the same sprays turned gold and rust (World.VineSeasons swaps it in)
  vine_leaf_fall_ground_atlas.png  2 x 2 scatters of single fallen leaves, lying apart (t_vinefall)
  vine_bunch_atlas.png       2 x 1 hanging bunches of ripe dark grapes with their bloom (t_vinebunch)
The rows used a copy of the trees' sheet, whose leaves are long and pointed like bay. The sheets are brought to the old
sheets' average color, so the tints tuned for the view from the air still hold.
Run from unity/:  python3 Tools/world/grape_leaves.py            (needs bpy; about a minute)
"""
import math
import random
import sys
import tempfile

import bpy
import numpy as np
from mathutils import Matrix, Vector
from PIL import Image

OUT = "Assets/World/Art/Textures/Town/"
TMP = tempfile.mkdtemp() + "/"
GREEN, GOLD = (75, 111, 42), (152, 106, 38)                                # average colors of the finished sheets
LOBES = ((0.0, 1.0, 0.50), (0.98, 0.95, 0.46), (-0.98, 0.95, 0.46), (1.98, 0.74, 0.46), (-1.98, 0.74, 0.46))      # angle from the tip, length, half width


def edge(a, teeth=True):
    """How far the leaf reaches at angle a from its tip; the stalk joins in the notch at the back."""
    r = 0.0
    for q, n, w in LOBES:
        d = abs((a - q + math.pi) % (2 * math.pi) - math.pi)
        r = max(r, n * (0.73 + 0.27 * max(0.0, 1 - d / w) ** 0.85) if d < w * 1.5 else 0.0)
    back = abs(abs((a + math.pi) % (2 * math.pi) - math.pi) - math.pi)     # 0 straight back
    r = max(r, 0.42) * min(1.0, 0.16 + back / 0.55)
    if teeth and back > 0.4:
        r *= 1 + 0.085 * (((a * 7.6) % 1.0) - 0.45)
    return r


def leaf_picture(path, hue, rng, n=512):
    """One leaf from above: paler veins that fork toward each tooth, puckered flesh between them."""
    yy, xx = np.mgrid[0:n, 0:n]
    x, y = (xx / (n - 1) - 0.5) * 2.3, (0.5 - yy / (n - 1)) * 2.3           # the tip points along +y
    vein, near = np.zeros((n, n)), np.full((n, n), 9.0)

    def line(p, q, w0, w1):
        d = np.subtract(q, p)
        t = np.clip(((x - p[0]) * d[0] + (y - p[1]) * d[1]) / (d @ d), 0, 1)
        dist = np.hypot(x - p[0] - t * d[0], y - p[1] - t * d[1])
        np.maximum(vein, np.exp(-(dist / (w0 + (w1 - w0) * t)) ** 2), out=vein)
        np.minimum(near, dist, out=near)

    for a, L, _ in LOBES:
        u = np.array((math.sin(a), math.cos(a)))
        line(np.zeros(2), u * L * 0.97, 0.020, 0.007)
        for k in range(1, 7):
            for s in (-1, 1):
                b, t = a + s * 0.80, k / 7.3 + 0.03 * s
                line(u * L * t, u * L * t + np.array((math.sin(b), math.cos(b))) * (0.44 * (1 - t) + 0.07), 0.010, 0.004)
    nr = np.random.default_rng(rng.randrange(1 << 30))

    def mottle(px):
        im = Image.fromarray(nr.normal(size=(n // px + 2, n // px + 2)).astype(np.float32)).resize((n, n), Image.BICUBIC)
        return np.asarray(im)

    flesh = np.clip(near / 0.075, 0, 1)
    tone = 1.0 - 0.11 * flesh + 0.07 * mottle(64) + 0.045 * mottle(10)
    rim = np.clip((np.hypot(x, y) - 0.45) / 0.5, 0, 1)
    base, pale, tip = (np.array(c, float) for c in hue)
    col = (base * (1 - 0.5 * rim[..., None] * np.clip(0.6 + 0.5 * mottle(90), 0, 1)[..., None]) + tip * (0.5 * rim[..., None] * np.clip(0.6 + 0.5 * mottle(90), 0, 1)[..., None])) * tone[..., None]
    col = col * (1 - 0.42 * vein[..., None]) + pale * 0.42 * vein[..., None]
    spots = np.clip(mottle(22) - 2.1, 0, 1)[..., None]
    col = col * (1 - 0.5 * spots) + np.array((96, 74, 40)) * 0.5 * spots
    Image.fromarray(np.clip(col, 0, 255).astype(np.uint8)).save(path)
    Image.fromarray(np.clip(120 * flesh ** 0.7 + 40 + 10 * mottle(14), 0, 255).astype(np.uint8)).save(path[:-4] + "_h.png")


def material(name, color, height=None, rough=0.55, bump=0.35):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    t = m.node_tree
    b = t.nodes["Principled BSDF"]
    b.inputs["Roughness"].default_value = rough
    b.inputs["Specular IOR Level"].default_value = 0.25
    if isinstance(color, str):
        i = t.nodes.new("ShaderNodeTexImage")
        i.image = bpy.data.images.load(color)
        t.links.new(i.outputs[0], b.inputs["Base Color"])
        h = t.nodes.new("ShaderNodeTexImage")
        h.image = bpy.data.images.load(height)
        h.image.colorspace_settings.name = "Non-Color"
        q = t.nodes.new("ShaderNodeBump")
        q.inputs["Strength"].default_value, q.inputs["Distance"].default_value = bump, 0.02
        t.links.new(h.outputs[0], q.inputs["Height"])
        t.links.new(q.outputs[0], b.inputs["Normal"])
    else:
        b.inputs["Base Color"].default_value = (*color, 1)
    return m


def leaf_mesh(mat, rng):
    """A leaf 1 long from stalk to tip, lying in xy with its tip along +y, cupped and waved."""
    NA, NR = 150, 9
    V, F, UV = [(0, 0, 0)], [], []
    cup, fold, wave, ph = rng.uniform(-0.25, 0.3), rng.uniform(0.05, 0.28), rng.uniform(0.03, 0.08), rng.uniform(0, 6)
    for r in range(1, NR + 1):
        for k in range(NA):
            a = 2 * math.pi * (k + 0.5) / NA - math.pi
            t = r / NR
            d = edge(a, r == NR) * t if r == NR else edge(a, False) * t
            x, y = d * math.sin(a), d * math.cos(a)
            V.append((x, y, -cup * d * d + fold * abs(x) * 0.7 + wave * t * t * math.sin(5 * a + ph)))
    for k in range(NA):
        F.append((0, 1 + k, 1 + (k + 1) % NA))
    for r in range(NR - 1):
        for k in range(NA):
            a, b = 1 + r * NA + k, 1 + r * NA + (k + 1) % NA
            F.append((a, a + NA, b + NA, b))
    me = bpy.data.meshes.new("leaf")
    me.from_pydata(V, [], F)
    uv = me.uv_layers.new().data
    for lp in me.loops:
        x, y, _ = V[lp.vertex_index]
        uv[lp.index].uv = (x / 2.3 + 0.5, y / 2.3 + 0.5)
    for p in me.polygons:
        p.use_smooth = True
    me.materials.append(mat)
    return me


def put(me, M):
    o = bpy.data.objects.new(me.name, me)
    o.matrix_world = M
    bpy.context.scene.collection.objects.link(o)


def cane(pts, r, mat):
    cu = bpy.data.curves.new("cane", "CURVE")
    cu.dimensions, cu.bevel_depth, cu.bevel_resolution = "3D", r, 2
    s = cu.splines.new("NURBS")
    s.points.add(len(pts) - 1)
    for p, c in zip(s.points, pts):
        p.co = (*c, 1)
    s.use_endpoint_u, s.order_u = True, 3
    cu.materials.append(mat)
    o = bpy.data.objects.new("cane", cu)
    bpy.context.scene.collection.objects.link(o)


def stage(wide, high, px, sun=2.6, sky=0.75):
    """Camera straight down on a sheet wide x high with the light from its top, as on a hedge."""
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine, s.cycles.samples, s.cycles.use_denoising = "CYCLES", 48, False
    s.render.film_transparent = True
    s.view_settings.view_transform = "Standard"
    s.render.resolution_x, s.render.resolution_y = int(px * wide), int(px * high)
    s.world = bpy.data.worlds.new("w")
    s.world.use_nodes = True
    s.world.node_tree.nodes["Background"].inputs[0].default_value = (1, 1, 1, 1)
    s.world.node_tree.nodes["Background"].inputs[1].default_value = sky
    c = bpy.data.cameras.new("c")
    c.type, c.ortho_scale = "ORTHO", max(wide, high)
    o = bpy.data.objects.new("c", c)
    o.location = (wide / 2, high / 2, 5)
    s.collection.objects.link(o)
    s.camera = o
    l = bpy.data.lights.new("l", "SUN")
    l.energy, l.angle = sun, 0.9
    o = bpy.data.objects.new("l", l)
    o.rotation_euler = (math.radians(-38), math.radians(14), 0)
    s.collection.objects.link(o)


def shoot(path):
    bpy.context.scene.render.filepath = path
    bpy.ops.render.render(write_still=True)
    return np.asarray(Image.open(path).convert("RGBA"), np.float32)


def blur(a, r):
    f = np.exp(-2 * (math.pi * r) ** 2 * (np.fft.fftfreq(a.shape[0])[:, None] ** 2 + np.fft.rfftfreq(a.shape[1])[None, :] ** 2))
    return np.fft.irfft2(np.fft.rfft2(a) * f, a.shape)


def finish(a, out, mean=None):
    """Bring the picture to its average color and run its colors out under the clear part, so no dark rim shows."""
    al = a[..., 3]
    k = al > 115
    rgb = a[..., :3]
    if mean:
        for _ in range(4):
            rgb = np.clip(rgb * (np.array(mean) / rgb[k].mean(0)), 0, 250)
    w = (al > 200).astype(np.float32)
    acc, tot = rgb * w[..., None], w.copy()
    for r in (2, 6, 18, 60):
        b = np.stack([blur(acc[..., i], r) for i in range(3)], -1)
        bw = blur(tot, r)
        fill = (tot < 0.5) & (bw > 0.02)
        acc[fill] = (b / np.maximum(bw, 1e-4)[..., None])[fill]
        tot[fill] = 1
    acc[tot < 0.5] = rgb[k].mean(0)
    keep = np.where((al > 200)[..., None], rgb, acc)
    Image.fromarray(np.dstack([keep, al]).clip(0, 255).astype(np.uint8)).save(OUT + out, optimize=True)
    print(out, "covers %.2f" % k.mean(), rgb[k].mean(0).round())


SUMMER = [((74, 112, 40), (150, 172, 92), (92, 128, 46)), ((62, 100, 38), (136, 160, 84), (78, 112, 42)),
          ((90, 126, 46), (166, 184, 104), (118, 142, 58)), ((68, 106, 42), (142, 164, 90), (88, 116, 44))]
FALL = [((196, 148, 44), (222, 190, 96), (176, 96, 34)), ((176, 110, 36), (210, 166, 84), (136, 58, 28)),
        ((150, 138, 52), (196, 186, 100), (190, 138, 42)), ((146, 66, 32), (196, 128, 72), (104, 40, 26)), ((204, 162, 58), (226, 198, 110), (186, 124, 44))]


def leaves(hues, seed):
    rng = random.Random(seed)
    got = []
    for i, h in enumerate(hues):
        p = TMP + "leaf%d_%d.png" % (seed, i)
        leaf_picture(p, h, rng)
        m = material("leaf%d" % i, p, p[:-4] + "_h.png")
        got += [leaf_mesh(m, rng) for _ in range(3)]
    return got


def sprays(hues, out, mean):
    stage(2, 2, 512)
    got, rng = leaves(hues, 5), random.Random(77)
    wood = material("cane", (0.20, 0.115, 0.05), rough=0.8)
    stalk = material("stalk", (0.30, 0.20, 0.06) if mean == GREEN else (0.33, 0.13, 0.05), rough=0.7)
    for cx in range(2):
        for cy in range(2):
            def at(x, y, z=0.0):
                return Vector((cx + x, cy + y, z))
            spots = []
            for k in range(4):                                             # four canes out of the card's middle, each bending down at its end
                a = 2 * math.pi * (k + rng.uniform(-0.28, 0.28)) / 4 + 0.6 * cx + 0.35 * cy
                p, pts, h = Vector((0.5 + 0.04 * math.cos(a), 0.52 + 0.04 * math.sin(a))), [], a
                n = rng.randint(6, 8)
                for j in range(n):
                    pts.append(at(p.x, p.y, 0.02 * k))
                    spots.append((p.copy(), h, j / n))
                    p += Vector((math.cos(h), math.sin(h))) * 0.052
                    h += rng.uniform(-0.3, 0.3) - 0.12 * math.cos(h)
                cane(pts, 0.0052, wood)
            rng.shuffle(spots)
            for j, (p, h, t) in enumerate(spots):
                side = 1 if j % 2 else -1
                size = rng.uniform(0.135, 0.19) * (1.08 - 0.45 * t)
                q = h + side * rng.uniform(0.6, 1.3)
                foot = p + Vector((math.cos(q), math.sin(q))) * rng.uniform(0.035, 0.07)
                turn = math.atan2(math.sin(q) * 0.55 - 0.62, math.cos(q) * 0.8) - math.pi / 2 + rng.uniform(-0.45, 0.45)   # tips hang, as on a wall of vines
                reach = foot + Vector((-math.sin(turn), math.cos(turn))) * size
                over = max(0.0, 0.035 - min(reach.x, reach.y, 1 - reach.x, 1 - reach.y, foot.x - size * 0.9 + 0.03, 1.03 - foot.x - size * 0.9))
                foot += (Vector((0.5, 0.5)) - foot).normalized() * over * 1.5
                z = 0.05 + 0.011 * j
                cane([at(p.x, p.y, 0.03), at(*((p + foot) / 2), z * 0.7 + 0.02), at(foot.x, foot.y, z)], 0.0028, stalk)
                M = Matrix.Translation(at(foot.x, foot.y, z)) @ Matrix.Rotation(turn, 4, "Z") @ Matrix.Rotation(rng.uniform(-0.75, 0.25), 4, "X") @ Matrix.Rotation(rng.uniform(-0.55, 0.55), 4, "Y")
                put(rng.choice(got), M @ Matrix.Scale(size, 4))
    finish(shoot(TMP + "s.png"), out, mean)


def ground(out):
    stage(2, 2, 256)
    got, rng = leaves(FALL, 9), random.Random(31)
    for cx in range(2):
        for cy in range(2):
            took = []
            for _ in range(400):
                size = rng.uniform(0.15, 0.2)
                p = Vector((rng.uniform(0.2, 0.8), rng.uniform(0.2, 0.8)))
                if len(took) < 6 and all((p - q).length > 0.22 for q in took):
                    took.append(p)
                    put(rng.choice(got), Matrix.Translation((cx + p.x, cy + p.y, 0.1)) @ Matrix.Rotation(rng.uniform(0, 6.28), 4, "Z") @ Matrix.Rotation(rng.uniform(-0.3, 0.3), 4, "X") @ Matrix.Scale(size, 4))
    finish(shoot(TMP + "g.png"), out, GOLD)


def bunches(out):
    """Two bunches, each in a sheet half as wide as it is high: shoulders at the top, one berry at the tip."""
    stage(1, 1, 512, sun=2.2, sky=0.6)
    rng = random.Random(12)
    skins = []
    for i, c in enumerate(((0.030, 0.014, 0.055), (0.042, 0.014, 0.046), (0.022, 0.016, 0.060), (0.050, 0.014, 0.042))):
        m = material("skin%d" % i, c, rough=0.42)
        t = m.node_tree                                                    # the dusty bloom: paler and bluer in patches, rubbed off in others
        ns, rp, mx = t.nodes.new("ShaderNodeTexNoise"), t.nodes.new("ShaderNodeMapRange"), t.nodes.new("ShaderNodeMix")
        ns.inputs["Scale"].default_value = 1.6
        geo = t.nodes.new("ShaderNodeTexCoord")
        t.links.new(geo.outputs["Object"], ns.inputs["Vector"])
        rp.inputs[1].default_value, rp.inputs[2].default_value, rp.inputs[4].default_value = 0.35, 0.68, 0.62
        mx.data_type = "RGBA"
        mx.inputs[6].default_value, mx.inputs[7].default_value = (*c, 1), (0.16, 0.17, 0.30, 1)
        t.links.new(ns.outputs[0], rp.inputs[0])
        t.links.new(rp.outputs[0], mx.inputs[0])
        t.links.new(mx.outputs[2], t.nodes["Principled BSDF"].inputs["Base Color"])
        skins.append(m)
    balls = []
    for m in skins:
        bpy.ops.mesh.primitive_uv_sphere_add(segments=24, ring_count=16)
        o = bpy.context.object
        bpy.ops.object.shade_smooth()
        o.data.materials.append(m)
        balls.append(o.data)
        bpy.data.objects.remove(o)
    stem = material("stem", (0.16, 0.13, 0.045), rough=0.8)
    for cx in range(2):
        ox, lean = 0.25 + 0.5 * cx, rng.uniform(-0.03, 0.03)
        cane([(ox, 1.0, 0), (ox + 0.006, 0.93, 0.01), (ox, 0.8, 0)], 0.011, stem)
        took = []
        for _ in range(9000):
            t = rng.random()                                               # 0 at the shoulders, 1 at the tip
            wide = 0.185 * (1 - t) ** 0.62 * (1.0 if t > 0.1 else 0.72 + 2.8 * t) + 0.012
            a, r = rng.uniform(0, 2 * math.pi), wide * math.sqrt(rng.random())
            p = Vector((ox + lean * t + r * math.cos(a), 0.88 - 0.80 * t, r * math.sin(a) * 0.9))
            s = rng.uniform(0.036, 0.043)
            if all((p - q).length > (s + w) * 0.86 for q, w in took):
                took.append((p, s))
        for p, s in took:
            put(rng.choice(balls), Matrix.Translation(p) @ Matrix.Rotation(rng.uniform(0, 6), 4, "X") @ Matrix.Diagonal((s, s, s * 1.08, 1)))
        print("berries", len(took))
    finish(shoot(TMP + "b.png"), out)


if __name__ == "__main__":
    sprays(SUMMER, "vine_leaf_grape_atlas.png", GREEN)
    sprays(FALL, "vine_leaf_fall_grape_atlas.png", GOLD)
    ground("vine_leaf_fall_ground_atlas.png")
    bunches("vine_bunch_atlas.png")
